import 'package:drift/drift.dart';
import 'package:health/health.dart';

import '../dados/banco.dart';
import '../dados/pesos.dart';
import '../util/ids.dart';

/// Pacote do próprio app: registros com esta origem não são importados
/// (doc 02, regra 2). Tem de bater com `applicationId` em android/app/build.gradle.kts.
const pacoteDoApp = 'app.escalada.escalada';

enum EstadoHc { indisponivel, precisaInstalar, semPermissao, conectado }

/// Único componente que fala com o Health Connect (doc 02). Na fase 0, só peso.
class ServicoHealthConnect {
  ServicoHealthConnect(this.db);
  final Banco db;
  final _health = Health();
  bool _configurado = false;

  static const _tipos = [HealthDataType.WEIGHT];
  static const _acesso = [HealthDataAccess.READ_WRITE];

  Future<void> _configurar() async {
    if (_configurado) return;
    await _health.configure();
    _configurado = true;
  }

  Future<EstadoHc> estado() async {
    await _configurar();
    final sdk = await _health.getHealthConnectSdkStatus();
    if (sdk == HealthConnectSdkStatus.sdkUnavailableProviderUpdateRequired) {
      return EstadoHc.precisaInstalar;
    }
    if (sdk != HealthConnectSdkStatus.sdkAvailable) return EstadoHc.indisponivel;
    final ok = await _health.hasPermissions(_tipos, permissions: _acesso);
    return ok == true ? EstadoHc.conectado : EstadoHc.semPermissao;
  }

  /// Abre a loja para instalar ou atualizar o Health Connect (Android 9 a 13).
  Future<void> instalar() => _health.installHealthConnect();

  Future<bool> pedirPermissao() async {
    await _configurar();
    return _health.requestAuthorization(_tipos, permissions: _acesso);
  }

  /// Envia o que está pendente e importa pesos novos de outros apps.
  /// Falha de um registro não para os outros; o erro fica no vínculo.
  /// Devolve quantos pesos foram importados.
  Future<int> sincronizar() async {
    if (await estado() != EstadoHc.conectado) return 0;
    await _enviarPendentes();
    return _importarPesos();
  }

  Future<void> _enviarPendentes() async {
    final pendentes = await (db.select(db.vinculosHc)
          ..where((v) =>
              v.entidade.equals('medida') & v.estado.isIn(['pendente', 'erro'])))
        .get();
    for (final v in pendentes) {
      final m = await (db.select(db.medidas)
            ..where((t) => t.id.equals(v.registroId)))
          .getSingleOrNull();
      if (m == null) continue;
      try {
        final ok = m.excluidoEm != null
            ? await _health.deleteByClientRecordId(
                dataTypeKey: HealthDataType.WEIGHT, clientRecordId: m.id)
            : await _health.writeHealthData(
                value: m.valor,
                unit: HealthDataUnit.KILOGRAM,
                type: HealthDataType.WEIGHT,
                startTime: m.instante.toLocal(),
                clientRecordId: m.id,
                // Versão maior substitui o registro em vez de duplicar.
                clientRecordVersion: m.versao.toDouble(),
                recordingMethod: RecordingMethod.manual,
              );
        await _atualizarVinculo(v, ok ? 'enviado' : 'erro',
            versao: m.versao, erro: ok ? null : 'Health Connect recusou');
      } catch (e) {
        await _atualizarVinculo(v, 'erro', erro: '$e');
      }
    }
  }

  Future<void> _atualizarVinculo(VinculosHcData v, String estado,
          {int? versao, String? erro}) =>
      (db.update(db.vinculosHc)
            ..where((t) =>
                t.entidade.equals(v.entidade) & t.registroId.equals(v.registroId)))
          .write(VinculosHcCompanion(
        estado: Value(estado),
        versaoEnviada: versao == null ? const Value.absent() : Value(versao),
        ultimoErro: Value(erro),
        atualizadoEm: Value(DateTime.now().toUtc()),
      ));

  Future<int> _importarPesos() async {
    final agora = DateTime.now();
    // O Health Connect limita a leitura a 30 dias antes da permissão (doc 02, regra 5).
    final pontos = await _health.getHealthDataFromTypes(
      types: _tipos,
      startTime: agora.subtract(const Duration(days: 30)),
      endTime: agora,
    );
    final conhecidos = (await (db.select(db.vinculosHc)
              ..where((v) => v.hcId.isNotNull()))
            .get())
        .map((v) => v.hcId!)
        .toSet();
    final novos = pesosParaImportar(
      pontos
          .map((p) => PesoLido(
                hcId: p.uuid,
                origem: p.sourceId,
                nomeOrigem: p.sourceName,
                kg: p.value is NumericHealthValue
                    ? (p.value as NumericHealthValue).numericValue.toDouble()
                    : double.nan,
                instante: p.dateFrom,
              ))
          .toList(),
      conhecidos,
    );
    await db.transaction(() async {
      for (final p in novos) {
        final id = novoId();
        final t = DateTime.now().toUtc();
        await db.into(db.medidas).insert(MedidasCompanion.insert(
              id: id,
              criadoEm: t,
              atualizadoEm: t,
              tipo: 'peso',
              valor: p.kg,
              unidade: 'kg',
              instante: p.instante.toUtc(),
              dataLocal: dataLocal(p.instante),
              fuso: fusoAtual(),
              origem: 'health_connect',
              origemApp: Value(p.nomeOrigem),
            ));
        await db.into(db.vinculosHc).insert(VinculosHcCompanion.insert(
              entidade: 'medida',
              registroId: id,
              hcId: Value(p.hcId),
              estado: 'importado',
              atualizadoEm: t,
            ));
      }
    });
    return novos.length;
  }
}

/// Peso lido do Health Connect, sem dependência do plugin (para teste).
class PesoLido {
  const PesoLido({
    required this.hcId,
    required this.origem,
    required this.nomeOrigem,
    required this.kg,
    required this.instante,
  });
  final String hcId;
  final String origem;
  final String nomeOrigem;
  final double kg;
  final DateTime instante;
}

/// Escolhe o que importar: ignora o que o próprio app gravou, o que já foi
/// importado (mesmo que depois descartado) e valores fora da faixa válida.
List<PesoLido> pesosParaImportar(List<PesoLido> lidos, Set<String> hcIdsConhecidos) {
  final vistos = <String>{...hcIdsConhecidos};
  return [
    for (final p in lidos)
      if (p.origem != pacoteDoApp &&
          p.kg >= Pesos.faixaKg.min &&
          p.kg <= Pesos.faixaKg.max &&
          vistos.add(p.hcId))
        p,
  ];
}
