import 'package:drift/drift.dart';
import 'package:health/health.dart';

import '../dados/banco.dart';
import '../dados/diario.dart';
import '../dados/medidas.dart';
import '../dados/treinos.dart' show dadosDaSerie;
import '../dominio/habitos.dart' show somarDias;
import '../dominio/nutricao.dart';
import '../util/ids.dart';

/// Pacote do próprio app: registros com esta origem não são importados
/// (doc 02, regra 2). Tem de bater com `applicationId` em android/app/build.gradle.kts.
const pacoteDoApp = 'app.escalada.escalada';

enum EstadoHc { indisponivel, precisaInstalar, semPermissao, conectado }

/// Tipos trocados com o Health Connect (doc 02, tabela). A ordem é a da tela.
const tiposHc = <({HealthDataType tipo, HealthDataAccess acesso, String rotulo})>[
  (tipo: HealthDataType.WEIGHT, acesso: HealthDataAccess.READ_WRITE, rotulo: 'Peso'),
  (tipo: HealthDataType.BODY_FAT_PERCENTAGE, acesso: HealthDataAccess.READ_WRITE, rotulo: '% de gordura'),
  (tipo: HealthDataType.NUTRITION, acesso: HealthDataAccess.WRITE, rotulo: 'Refeições'),
  (tipo: HealthDataType.WORKOUT, acesso: HealthDataAccess.WRITE, rotulo: 'Treinos'),
  (tipo: HealthDataType.WATER, acesso: HealthDataAccess.READ_WRITE, rotulo: 'Água'),
  (tipo: HealthDataType.STEPS, acesso: HealthDataAccess.READ, rotulo: 'Passos'),
  (tipo: HealthDataType.SLEEP_SESSION, acesso: HealthDataAccess.READ, rotulo: 'Sono'),
];

/// Quantos registros vieram do Health Connect numa troca.
typedef Importados = ({int medidas, int agua, int sono});

/// Único componente que fala com o Health Connect (doc 02). Toda troca roda
/// em fila, uma de cada vez, mesmo com mais de uma instância.
class ServicoHealthConnect {
  ServicoHealthConnect(this.db);
  final Banco db;
  final _health = Health();
  static bool _configurado = false;
  static Future<void> _fila = Future.value();

  /// app_meta: 'nao' desliga a escrita de refeições (doc 06, "desligável").
  static const chaveRefeicoes = 'hc_refeicoes';

  /// app_meta: último dia de passos lido; a próxima troca relê dele em diante.
  static const chavePassos = 'hc_passos_ate';

  Future<T> _emFila<T>(Future<T> Function() f) {
    final r = _fila.then((_) => f());
    _fila = r.then<void>((_) {}, onError: (_) {});
    return r;
  }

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
    return (await permissoes()).values.any((ok) => ok) ? EstadoHc.conectado : EstadoHc.semPermissao;
  }

  /// Permissão de cada tipo; o usuário pode conceder só parte (doc 02, regra 6).
  Future<Map<HealthDataType, bool>> permissoes() async {
    await _configurar();
    return {
      for (final t in tiposHc)
        t.tipo: await _health.hasPermissions([t.tipo], permissions: [t.acesso]) == true,
    };
  }

  /// Abre a loja para instalar ou atualizar o Health Connect (Android 9 a 13).
  Future<void> instalar() => _health.installHealthConnect();

  Future<bool> pedirPermissao() async {
    await _configurar();
    return _health.requestAuthorization([for (final t in tiposHc) t.tipo],
        permissions: [for (final t in tiposHc) t.acesso]);
  }

  Future<bool> escreveRefeicoes() async => await db.lerMeta(chaveRefeicoes) != 'nao';
  Future<void> definirRefeicoes(bool ligado) => db.gravarMeta(chaveRefeicoes, ligado ? 'sim' : 'nao');

  /// Troca completa, ao abrir e ao voltar ao app (doc 02, regra 4): envia o
  /// pendente e importa peso, água, sono e passos de outros apps. Cada tipo
  /// só roda com a permissão dele.
  Future<Importados> sincronizar() => _emFila(() async {
        if (await _estadoSdk() != HealthConnectSdkStatus.sdkAvailable) return (medidas: 0, agua: 0, sono: 0);
        final p = await permissoes();
        await apagarReimportados();
        await _enviarPendentes(p, comErros: true);
        final r = (
          medidas: (p[HealthDataType.WEIGHT]! ? await _importarMedidas(HealthDataType.WEIGHT, 'peso') : 0) +
              (p[HealthDataType.BODY_FAT_PERCENTAGE]!
                  ? await _importarMedidas(HealthDataType.BODY_FAT_PERCENTAGE, 'gordura_pct')
                  : 0),
          agua: p[HealthDataType.WATER]! ? await _importarHabito(HealthDataType.WATER, 'agua') : 0,
          sono: p[HealthDataType.SLEEP_SESSION]! ? await _importarHabito(HealthDataType.SLEEP_SESSION, 'sono') : 0,
        );
        if (p[HealthDataType.STEPS]!) await _importarPassos();
        return r;
      });

  /// Só o envio do que acabou de mudar, chamado depois de salvar. Registro
  /// com erro só é tentado de novo na troca completa: assim um erro não
  /// dispara outro envio em seguida.
  Future<void> enviarPendentes() => _emFila(() async {
        if (await _estadoSdk() != HealthConnectSdkStatus.sdkAvailable) return;
        await _enviarPendentes(await permissoes(), comErros: false);
      });

  /// Antes de "Apagar tudo": apaga no Health Connect o que o Escalada
  /// gravou (vínculos enviados). O que veio de outros apps fica lá.
  /// Devolve quantos registros foram apagados.
  Future<int> apagarEnviados() => _emFila(() async {
        if (await _estadoSdk() != HealthConnectSdkStatus.sdkAvailable) return 0;
        final p = await permissoes();
        var n = 0;
        for (final v in await (db.select(db.vinculosHc)
              ..where((v) => v.estado.isIn(['enviado', 'pendente', 'erro']) & v.versaoEnviada.isNotNull()))
            .get()) {
          final tipo = v.entidade == 'medida' ? await _tipoDaMedida(v.registroId) : _tipoDaEntidade[v.entidade];
          if (tipo == null || p[tipo] != true) continue;
          try {
            if (await _health.deleteByClientRecordId(dataTypeKey: tipo, clientRecordId: v.registroId)) n++;
          } catch (_) {
            // Um registro que falha não impede os outros nem o apagar tudo.
          }
        }
        return n;
      });

  /// Até o filtro por `sourceName`, o app importava de volta o peso, a % de
  /// gordura e a água que ele mesmo gravou. Exclui essas cópias: medida com a
  /// origem do próprio pacote e água do Health Connect no mesmo instante (±1 s)
  /// e volume de um registro do app. Sem cópia, não muda nada.
  Future<void> apagarReimportados() async {
    final agora = Variable(DateTime.now().toUtc());
    await db.transaction(() async {
      await db.customUpdate(
          'UPDATE medidas SET excluido_em = ?1, atualizado_em = ?1, versao = versao + 1 '
          "WHERE origem = 'health_connect' AND origem_app = ?2 AND excluido_em IS NULL",
          variables: [agora, Variable(pacoteDoApp)],
          updates: {db.medidas});
      await db.customUpdate(
          'UPDATE registros_habito SET excluido_em = ?1, atualizado_em = ?1, versao = versao + 1 '
          "WHERE origem = 'health_connect' AND excluido_em IS NULL AND EXISTS ("
          "SELECT 1 FROM registros_habito u WHERE u.origem = 'usuario' AND u.habito_id = registros_habito.habito_id "
          'AND abs(u.valor - registros_habito.valor) < 0.5 '
          'AND abs(julianday(u.instante) - julianday(registros_habito.instante)) * 86400 < 1)',
          variables: [agora],
          updates: {db.registrosHabito});
    });
  }

  Future<HealthConnectSdkStatus?> _estadoSdk() async {
    await _configurar();
    return _health.getHealthConnectSdkStatus();
  }

  // Envio ----------------------------------------------------------------

  static const _tipoDaEntidade = {
    'refeicao': HealthDataType.NUTRITION,
    'sessao_treino': HealthDataType.WORKOUT,
    'registro_habito': HealthDataType.WATER,
  };

  /// Peso ou % de gordura; a medida excluída continua na tabela (exclusão
  /// lógica), então o tipo serve também para apagar.
  Future<HealthDataType?> _tipoDaMedida(String id) async =>
      switch ((await (db.select(db.medidas)..where((t) => t.id.equals(id))).getSingleOrNull())?.tipo) {
        'peso' => HealthDataType.WEIGHT,
        'gordura_pct' => HealthDataType.BODY_FAT_PERCENTAGE,
        _ => null,
      };

  /// Falha de um registro não para os outros; o erro fica no vínculo.
  Future<void> _enviarPendentes(Map<HealthDataType, bool> p, {required bool comErros}) async {
    final refeicoes = await escreveRefeicoes();
    final pendentes = await (db.select(db.vinculosHc)
          ..where((v) => v.estado.isIn(['pendente', if (comErros) 'erro'])))
        .get();
    for (final v in pendentes) {
      final tipo = v.entidade == 'medida' ? await _tipoDaMedida(v.registroId) : _tipoDaEntidade[v.entidade];
      if (tipo == null || p[tipo] != true || (v.entidade == 'refeicao' && !refeicoes)) continue;
      try {
        final r = await _enviar(v, tipo);
        await _atualizarVinculo(v, r.ok ? 'enviado' : 'erro',
            versao: r.versao, erro: r.ok ? null : 'Health Connect recusou');
      } catch (e) {
        await _atualizarVinculo(v, 'erro', erro: '$e');
      }
    }
  }

  /// Escreve (ou apaga, se o registro sumiu do app) com `clientRecordId` = id
  /// e `clientRecordVersion` = versão: editar substitui em vez de duplicar.
  Future<({bool ok, int? versao})> _enviar(VinculosHcData v, HealthDataType tipo) async {
    Future<({bool ok, int? versao})> apagar() async {
      // Nunca enviado: não há o que apagar.
      if (v.versaoEnviada == null) return (ok: true, versao: null);
      return (ok: await _health.deleteByClientRecordId(dataTypeKey: tipo, clientRecordId: v.registroId), versao: null);
    }

    final id = v.registroId;
    switch (v.entidade) {
      case 'medida':
        final m = await (db.select(db.medidas)..where((t) => t.id.equals(id))).getSingleOrNull();
        if (m == null || m.excluidoEm != null) return apagar();
        return (
          ok: await _health.writeHealthData(
            value: m.valor,
            unit: tipo == HealthDataType.WEIGHT ? HealthDataUnit.KILOGRAM : HealthDataUnit.PERCENT,
            type: tipo,
            startTime: m.instante.toLocal(),
            clientRecordId: id,
            clientRecordVersion: m.versao.toDouble(),
            recordingMethod: RecordingMethod.manual,
          ),
          versao: m.versao,
        );
      case 'refeicao':
        final r = await (db.select(db.refeicoes)..where((t) => t.id.equals(id))).getSingleOrNull();
        final itens = await (db.select(db.registrosAlimento)
              ..where((t) => t.refeicaoId.equals(id) & t.excluidoEm.isNull()))
            .get();
        if (r == null || r.excluidoEm != null || itens.isEmpty) return apagar();
        final total = RefeicaoDoDia(r, itens).total;
        final inicio = r.instante.toLocal();
        return (
          ok: await _health.writeMeal(
            mealType: tipoDeRefeicaoHc(r.tipo),
            startTime: inicio,
            endTime: inicio.add(const Duration(minutes: 1)),
            name: nomeRefeicao(r.tipo),
            caloriesConsumed: total.kcal,
            protein: total.proteinaG,
            carbohydrates: total.carboidratoG,
            fatTotal: total.gorduraG,
            clientRecordId: id,
            clientRecordVersion: r.versao.toDouble(),
            recordingMethod: RecordingMethod.manual,
          ),
          versao: r.versao,
        );
      case 'sessao_treino':
        final s = await (db.select(db.sessoesTreino)..where((t) => t.id.equals(id))).getSingleOrNull();
        if (s == null || s.excluidoEm != null || s.fim == null) return apagar();
        final series = (await (db.select(db.series)
                  ..where((x) => x.sessaoId.equals(id) & x.excluidoEm.isNull()))
                .get())
            .map(dadosDaSerie);
        // Só cardio vai como "outro treino"; com força, treino de força. A distância
        // não vai: o plugin a grava como DistanceRecord no mesmo pedido, e sem a
        // permissão WRITE_DISTANCE o pedido inteiro falharia.
        final soCardio = series.any((x) => x.contaCardio) && !series.any((x) => x.conta);
        return (
          ok: await _health.writeWorkoutData(
            activityType: soCardio ? HealthWorkoutActivityType.OTHER : HealthWorkoutActivityType.STRENGTH_TRAINING,
            start: s.inicio.toLocal(),
            end: s.fim!.toLocal(),
            title: s.nome,
            clientRecordId: id,
            clientRecordVersion: s.versao.toDouble(),
            recordingMethod: RecordingMethod.manual,
          ),
          versao: s.versao,
        );
      default: // registro_habito: água em ml
        final a = await (db.select(db.registrosHabito)..where((t) => t.id.equals(id))).getSingleOrNull();
        if (a == null || a.excluidoEm != null) return apagar();
        return (
          ok: await _health.writeHealthData(
            value: a.valor / 1000,
            unit: HealthDataUnit.LITER,
            type: tipo,
            startTime: a.instante.toLocal(),
            clientRecordId: id,
            clientRecordVersion: a.versao.toDouble(),
            recordingMethod: RecordingMethod.manual,
          ),
          versao: a.versao,
        );
    }
  }

  Future<void> _atualizarVinculo(VinculosHcData v, String estado, {int? versao, String? erro}) =>
      (db.update(db.vinculosHc)
            ..where((t) => t.entidade.equals(v.entidade) & t.registroId.equals(v.registroId)))
          .write(VinculosHcCompanion(
        estado: Value(estado),
        versaoEnviada: versao == null ? const Value.absent() : Value(versao),
        ultimoErro: Value(erro),
        atualizadoEm: Value(DateTime.now().toUtc()),
      ));

  // Leitura --------------------------------------------------------------

  /// O Health Connect limita a leitura a 30 dias antes da permissão (doc 02, regra 5).
  Future<List<LidoHc>> _ler(HealthDataType tipo) async {
    final agora = DateTime.now();
    final pontos = await _health.getHealthDataFromTypes(
      types: [tipo],
      startTime: agora.subtract(const Duration(days: 30)),
      endTime: agora,
    );
    return [for (final p in pontos) lidoDe(p)];
  }

  Future<Set<String>> _conhecidos() async => {
        for (final v in await (db.select(db.vinculosHc)..where((v) => v.hcId.isNotNull())).get()) v.hcId!,
      };

  /// Peso (kg) ou % de gordura de outros apps, uma vez cada, dentro da faixa do tipo.
  Future<int> _importarMedidas(HealthDataType tipoHc, String tipo) async {
    final faixa = tiposMedida[tipo]!;
    final novos = paraImportar(await _ler(tipoHc), await _conhecidos(), min: faixa.min, max: faixa.max);
    await db.transaction(() async {
      for (final p in novos) {
        final id = novoId();
        final t = DateTime.now().toUtc();
        await db.into(db.medidas).insert(MedidasCompanion.insert(
              id: id,
              criadoEm: t,
              atualizadoEm: t,
              tipo: tipo,
              valor: p.valor,
              unidade: faixa.unidade,
              instante: p.inicio.toUtc(),
              dataLocal: dataLocal(p.inicio),
              fuso: fusoAtual(),
              origem: 'health_connect',
              origemApp: Value(p.nomeOrigem),
            ));
        await _vinculoImportado('medida', id, p.hcId, t);
      }
    });
    return novos.length;
  }

  /// Primeiro hábito ativo do [modelo]; sem ele, nada é importado e a
  /// leitura fica para quando o hábito existir.
  Future<Habito?> _habito(String modelo) => (db.select(db.habitos)
        ..where((h) => h.modelo.equals(modelo) & h.excluidoEm.isNull() & h.arquivadoEm.isNull())
        ..orderBy([(h) => OrderingTerm.asc(h.criadoEm)])
        ..limit(1))
      .getSingleOrNull();

  /// Água (ml) e sono (minutos, no dia em que termina; doc 13, regras 3 e 5)
  /// de outros apps viram registros do hábito, uma vez cada.
  Future<int> _importarHabito(HealthDataType tipo, String modelo) async {
    final h = await _habito(modelo);
    if (h == null || (modelo == 'agua' && h.unidade != 'ml')) return 0;
    final novos = paraImportar(await _ler(tipo), await _conhecidos(), min: 0, max: double.infinity);
    await db.transaction(() async {
      for (final l in novos) {
        final id = novoId();
        final t = DateTime.now().toUtc();
        final r = registroDoHc(modelo, l);
        await db.into(db.registrosHabito).insert(RegistrosHabitoCompanion.insert(
              id: id,
              criadoEm: t,
              atualizadoEm: t,
              habitoId: h.id,
              dataLocal: r.dataLocal,
              valor: r.valor,
              metaVigente: Value(h.meta),
              origem: const Value('health_connect'),
              instante: r.instante.toUtc(),
              fuso: fusoAtual(),
            ));
        await _vinculoImportado('registro_habito', id, l.hcId, t);
      }
    });
    return novos.length;
  }

  /// Passos: total do dia, regravado a cada troca no mesmo registro do dia
  /// (id `passos:<hábito>:<dia>`). Relê do último dia lido até hoje.
  Future<void> _importarPassos() async {
    final h = await _habito('passos');
    if (h == null) return;
    final hoje = dataLocal(DateTime.now());
    final dias = diasDePassos(
        inicio: dataLocal(h.criadoEm), hoje: hoje, ultimoLido: await db.lerMeta(chavePassos));
    for (final d in dias) {
      final de = DateTime.parse('${d}T00:00:00');
      final ate = d == hoje ? DateTime.now() : DateTime.parse('${somarDias(d, 1)}T00:00:00');
      final passos = await _health.getTotalStepsInInterval(de, ate);
      if (passos <= 0) continue;
      final t = DateTime.now().toUtc();
      await db.into(db.registrosHabito).insert(
            RegistrosHabitoCompanion.insert(
              id: 'passos:${h.id}:$d',
              criadoEm: t,
              atualizadoEm: t,
              habitoId: h.id,
              dataLocal: d,
              valor: passos.toDouble(),
              metaVigente: Value(h.meta),
              origem: const Value('health_connect'),
              instante: ate.toUtc(),
              fuso: fusoAtual(),
            ),
            onConflict: DoUpdate((_) => RegistrosHabitoCompanion(
                  valor: Value(passos.toDouble()),
                  atualizadoEm: Value(t),
                  instante: Value(ate.toUtc()),
                )),
          );
    }
    await db.gravarMeta(chavePassos, hoje);
  }

  Future<void> _vinculoImportado(String entidade, String id, String hcId, DateTime t) =>
      db.into(db.vinculosHc).insert(VinculosHcCompanion.insert(
            entidade: entidade,
            registroId: id,
            hcId: Value(hcId),
            estado: 'importado',
            atualizadoEm: t,
          ));
}

/// Registro lido do Health Connect, sem dependência do plugin (para teste).
class LidoHc {
  const LidoHc({
    required this.hcId,
    required this.origem,
    required this.nomeOrigem,
    required this.valor,
    required this.inicio,
    DateTime? fim,
  }) : fim = fim ?? inicio;
  final String hcId;
  final String origem;
  final String nomeOrigem;
  final double valor;
  final DateTime inicio, fim;
}

/// No plugin health 14, `sourceId` vem sempre vazio no Android; o pacote do
/// app que gravou vem em `sourceName` (HealthDataConverter.kt, createBaseRecord).
LidoHc lidoDe(HealthDataPoint p) => LidoHc(
      hcId: p.uuid,
      origem: p.sourceName,
      nomeOrigem: p.sourceName,
      valor: p.value is NumericHealthValue ? (p.value as NumericHealthValue).numericValue.toDouble() : double.nan,
      inicio: p.dateFrom,
      fim: p.dateTo,
    );

/// Escolhe o que importar: ignora o que o próprio app gravou, o que já foi
/// importado (mesmo que depois descartado) e valores fora de [min]–[max].
List<LidoHc> paraImportar(List<LidoHc> lidos, Set<String> hcIdsConhecidos,
    {required double min, required double max}) {
  final vistos = <String>{...hcIdsConhecidos};
  return [
    for (final l in lidos)
      if (l.origem != pacoteDoApp && l.valor >= min && l.valor <= max && vistos.add(l.hcId)) l,
  ];
}

/// Dia, valor e instante do registro de hábito: água em ml, no dia em que
/// foi bebida; sono em minutos, no dia em que termina (doc 13, regra 3).
({String dataLocal, double valor, DateTime instante}) registroDoHc(String modelo, LidoHc l) =>
    modelo == 'sono'
        ? (dataLocal: dataLocal(l.fim), valor: l.fim.difference(l.inicio).inMinutes.toDouble(), instante: l.fim)
        : (dataLocal: dataLocal(l.inicio), valor: l.valor * 1000, instante: l.inicio);

/// Dias de passos a ler: do último lido (que pode ter ficado parcial) até
/// hoje, nunca antes da criação do hábito nem mais de 30 dias atrás.
List<String> diasDePassos({required String inicio, required String hoje, String? ultimoLido}) {
  var de = somarDias(hoje, -29);
  for (final d in [inicio, ?ultimoLido]) {
    if (d.compareTo(de) > 0) de = d;
  }
  return [for (var d = de; d.compareTo(hoje) <= 0; d = somarDias(d, 1)) d];
}

MealType tipoDeRefeicaoHc(String tipo) => switch (tipo) {
      'cafe' => MealType.BREAKFAST,
      'almoco' => MealType.LUNCH,
      'jantar' => MealType.DINNER,
      'lanche' || 'ceia' => MealType.SNACK,
      _ => MealType.UNKNOWN,
    };
