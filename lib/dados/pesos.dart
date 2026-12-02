import 'package:drift/drift.dart';

import '../util/ids.dart';
import 'banco.dart';

/// Única porta de escrita do peso (doc 02, requisito 2). Toda mudança marca o
/// vínculo com o Health Connect como `pendente`; a sincronização envia depois.
class Pesos {
  Pesos(this.db);
  final Banco db;

  static const faixaKg = (min: 20.0, max: 400.0);

  Stream<List<Medida>> observar() => db.observarMedidas('peso');

  Future<void> registrar(double kg, DateTime instante) {
    _validar(kg);
    final agora = DateTime.now().toUtc();
    final id = novoId();
    return db.transaction(() async {
      await db.into(db.medidas).insert(MedidasCompanion.insert(
            id: id,
            criadoEm: agora,
            atualizadoEm: agora,
            tipo: 'peso',
            valor: kg,
            unidade: 'kg',
            instante: instante.toUtc(),
            dataLocal: dataLocal(instante),
            fuso: fusoAtual(),
            origem: 'usuario',
          ));
      await _marcarPendente(id);
    });
  }

  /// Só pesos registrados no app são editáveis; os importados do Health
  /// Connect pertencem ao app de origem e só podem ser descartados.
  Future<void> editar(Medida m, double kg, DateTime instante) {
    _validar(kg);
    if (m.origem != 'usuario') {
      throw StateError('Peso importado não é editável.');
    }
    return db.transaction(() async {
      await (db.update(db.medidas)..where((t) => t.id.equals(m.id))).write(
        MedidasCompanion(
          valor: Value(kg),
          instante: Value(instante.toUtc()),
          dataLocal: Value(dataLocal(instante)),
          fuso: Value(fusoAtual()),
          atualizadoEm: Value(DateTime.now().toUtc()),
          versao: Value(m.versao + 1),
        ),
      );
      await _marcarPendente(m.id);
    });
  }

  /// Exclusão lógica. Peso do app: a sincronização apaga no Health Connect.
  /// Peso importado: some só do app; o vínculo fica para não importar de novo.
  Future<void> excluir(Medida m) => db.transaction(() async {
        await (db.update(db.medidas)..where((t) => t.id.equals(m.id))).write(
          MedidasCompanion(
            excluidoEm: Value(DateTime.now().toUtc()),
            atualizadoEm: Value(DateTime.now().toUtc()),
            versao: Value(m.versao + 1),
          ),
        );
        if (m.origem == 'usuario') await _marcarPendente(m.id);
      });

  Future<void> _marcarPendente(String id) =>
      db.into(db.vinculosHc).insertOnConflictUpdate(VinculosHcCompanion.insert(
            entidade: 'medida',
            registroId: id,
            estado: 'pendente',
            atualizadoEm: DateTime.now().toUtc(),
          ));

  static void _validar(double kg) {
    if (kg.isNaN || kg < faixaKg.min || kg > faixaKg.max) {
      throw ArgumentError('Peso fora da faixa de ${faixaKg.min} a ${faixaKg.max} kg.');
    }
  }
}
