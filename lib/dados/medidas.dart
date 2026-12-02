import 'package:drift/drift.dart';

import '../util/ids.dart';
import 'banco.dart';

typedef TipoMedida = ({String rotulo, String unidade, double min, double max});

/// Tipos de medida do doc 04, na ordem da tela, com a faixa aceita. Peso e
/// % de gordura vão para o Health Connect; as circunferências ficam só no app.
// Faixas de circunferência: suposição larga, só para barrar erro de digitação.
const tiposMedida = <String, TipoMedida>{
  'peso': (rotulo: 'Peso', unidade: 'kg', min: 20, max: 400),
  'gordura_pct': (rotulo: '% de gordura', unidade: '%', min: 2, max: 75),
  'cintura': (rotulo: 'Cintura', unidade: 'cm', min: 30, max: 250),
  'quadril': (rotulo: 'Quadril', unidade: 'cm', min: 30, max: 250),
  'peito': (rotulo: 'Peito', unidade: 'cm', min: 30, max: 250),
  'braco_d': (rotulo: 'Braço direito', unidade: 'cm', min: 10, max: 100),
  'braco_e': (rotulo: 'Braço esquerdo', unidade: 'cm', min: 10, max: 100),
  'coxa_d': (rotulo: 'Coxa direita', unidade: 'cm', min: 20, max: 150),
  'coxa_e': (rotulo: 'Coxa esquerda', unidade: 'cm', min: 20, max: 150),
};

/// Tipos trocados com o Health Connect (doc 06, módulo Health Connect).
const tiposMedidaHc = {'peso', 'gordura_pct'};

/// Única porta de escrita das medidas (doc 02, requisito 2). Mudança em peso
/// ou % de gordura marca o vínculo com o Health Connect como `pendente`; a
/// sincronização envia depois.
class RepositorioMedidas {
  RepositorioMedidas(this.db);
  final Banco db;

  static final faixaKg = (min: tiposMedida['peso']!.min, max: tiposMedida['peso']!.max);

  Stream<List<Medida>> observar([String tipo = 'peso']) => db.observarMedidas(tipo);

  /// Todas as medidas não excluídas, de todos os tipos, mais recentes primeiro.
  Stream<List<Medida>> observarTodas() => (db.select(db.medidas)
        ..where((m) => m.excluidoEm.isNull())
        ..orderBy([(m) => OrderingTerm.desc(m.instante)]))
      .watch();

  Future<void> registrar(double valor, DateTime instante, {String tipo = 'peso'}) {
    final t = validar(tipo, valor);
    final agora = DateTime.now().toUtc();
    final id = novoId();
    return db.transaction(() async {
      await db.into(db.medidas).insert(MedidasCompanion.insert(
            id: id,
            criadoEm: agora,
            atualizadoEm: agora,
            tipo: tipo,
            valor: valor,
            unidade: t.unidade,
            instante: instante.toUtc(),
            dataLocal: dataLocal(instante),
            fuso: fusoAtual(),
            origem: 'usuario',
          ));
      await _marcarPendente(tipo, id);
    });
  }

  /// Só medidas registradas no app são editáveis; as importadas do Health
  /// Connect pertencem ao app de origem e só podem ser descartadas.
  Future<void> editar(Medida m, double valor, DateTime instante) {
    validar(m.tipo, valor);
    if (m.origem != 'usuario') {
      throw StateError('Medida importada não é editável.');
    }
    return db.transaction(() async {
      await (db.update(db.medidas)..where((t) => t.id.equals(m.id))).write(
        MedidasCompanion(
          valor: Value(valor),
          instante: Value(instante.toUtc()),
          dataLocal: Value(dataLocal(instante)),
          fuso: Value(fusoAtual()),
          atualizadoEm: Value(DateTime.now().toUtc()),
          versao: Value(m.versao + 1),
        ),
      );
      await _marcarPendente(m.tipo, m.id);
    });
  }

  /// Exclusão lógica. Medida do app: a sincronização apaga no Health Connect.
  /// Importada: some só do app; o vínculo fica para não importar de novo.
  Future<void> excluir(Medida m) => db.transaction(() async {
        await (db.update(db.medidas)..where((t) => t.id.equals(m.id))).write(
          MedidasCompanion(
            excluidoEm: Value(DateTime.now().toUtc()),
            atualizadoEm: Value(DateTime.now().toUtc()),
            versao: Value(m.versao + 1),
          ),
        );
        if (m.origem == 'usuario') await _marcarPendente(m.tipo, m.id);
      });

  Future<void> _marcarPendente(String tipo, String id) async {
    if (tiposMedidaHc.contains(tipo)) await db.marcarPendenteHc('medida', id);
  }

  /// Tipo conhecido e valor na faixa; devolve o tipo.
  static TipoMedida validar(String tipo, double valor) {
    final t = tiposMedida[tipo];
    if (t == null) throw ArgumentError('Tipo de medida desconhecido: $tipo.');
    if (valor.isNaN || valor < t.min || valor > t.max) {
      throw ArgumentError('${t.rotulo} fora da faixa de ${t.min.toStringAsFixed(0)} a ${t.max.toStringAsFixed(0)} ${t.unidade}.');
    }
    return t;
  }
}
