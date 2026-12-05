import 'package:drift/drift.dart';

import '../dominio/nutricao.dart';
import '../util/ids.dart';
import 'banco.dart';

/// Refeição de um dia com os itens visíveis e o total.
class RefeicaoDoDia {
  RefeicaoDoDia(this.refeicao, this.itens)
      : total = itens.fold(Macros.zero, (s, r) => s + valoresDoRegistro(r));
  final Refeicao refeicao;
  final List<RegistroAlimento> itens;
  final Macros total;
}

/// kcal e macros do item: snapshot por 100 × gramas / 100 (doc 07).
Macros valoresDoRegistro(RegistroAlimento r) => Macros(
      kcal: r.snapKcal,
      proteinaG: r.snapProteinaG,
      carboidratoG: r.snapCarboidratoG,
      gorduraG: r.snapGorduraG,
    ).paraQuantidade(r.gramas);

/// Única porta de escrita do diário alimentar (doc 02, requisito 2).
class Diario {
  Diario(this.db);
  final Banco db;

  static const limiteGramas = 10000.0;

  /// Refeições do dia na ordem de [tiposRefeicao], só as que têm itens.
  Stream<List<RefeicaoDoDia>> observarDia(String dataLocal) {
    final q = db.select(db.registrosAlimento).join([
      innerJoin(db.refeicoes, db.refeicoes.id.equalsExp(db.registrosAlimento.refeicaoId)),
    ])
      ..where(db.refeicoes.dataLocal.equals(dataLocal) &
          db.refeicoes.excluidoEm.isNull() &
          db.registrosAlimento.excluidoEm.isNull())
      ..orderBy([OrderingTerm.asc(db.registrosAlimento.criadoEm)]);
    return q.watch().map((linhas) {
      final porRefeicao = <String, (Refeicao, List<RegistroAlimento>)>{};
      for (final l in linhas) {
        final ref = l.readTable(db.refeicoes);
        porRefeicao.putIfAbsent(ref.id, () => (ref, [])).$2.add(l.readTable(db.registrosAlimento));
      }
      int ordem(String tipo) {
        final i = tiposRefeicao.indexOf(tipo);
        return i < 0 ? tiposRefeicao.length : i;
      }

      return [for (final (r, itens) in porRefeicao.values) RefeicaoDoDia(r, itens)]
        ..sort((a, b) => ordem(a.refeicao.tipo).compareTo(ordem(b.refeicao.tipo)));
    });
  }

  /// kcal de cada dia com registro (doc 07: valor por 100 × gramas ÷ 100).
  /// Dia sem registro não aparece; é o "dia registrado" da aderência.
  Future<Map<String, double>> kcalPorDia() async => {
        for (final x in await db.customSelect(
                'SELECT f.data_local AS d, SUM(COALESCE(a.snap_kcal, 0) * a.gramas / 100.0) AS kcal '
                'FROM registros_alimento a JOIN refeicoes f ON f.id = a.refeicao_id '
                'WHERE a.excluido_em IS NULL AND f.excluido_em IS NULL GROUP BY f.data_local')
            .get())
          x.read<String>('d'): x.read<double>('kcal')
      };

  /// Registra [quantidade] de [alimento] em g/ml ou em porções, com cópia dos
  /// valores por 100 do momento (doc 04). Devolve o id do registro.
  Future<String> registrar({
    required String dataLocal,
    required String tipo,
    required Alimento alimento,
    required double quantidade,
    Porcao? porcao,
  }) {
    final gramas = _gramas(quantidade, porcao);
    final snap = snapshotPor100(Macros(
      kcal: alimento.kcal,
      proteinaG: alimento.proteinaG,
      carboidratoG: alimento.carboidratoG,
      gorduraG: alimento.gorduraG,
    ));
    return _inserir(dataLocal, tipo, RegistrosAlimentoCompanion(
      alimentoId: Value(alimento.id),
      nome: Value(alimento.exibicao),
      quantidade: Value(quantidade),
      unidade: Value(porcao != null ? 'porcao' : (alimento.base == '100ml' ? 'ml' : 'g')),
      porcaoId: Value(porcao?.id),
      gramas: Value(gramas),
      snapKcal: Value(snap.por100.kcal),
      snapProteinaG: Value(snap.por100.proteinaG),
      snapCarboidratoG: Value(snap.por100.carboidratoG),
      snapGorduraG: Value(snap.por100.gorduraG),
      energiaEstimada: Value(snap.energiaEstimada),
    ));
  }

  /// Registro rápido (doc 06): sem alimento; gramas = 100 e o snapshot guarda
  /// os totais digitados, então [valoresDoRegistro] vale igual.
  Future<String> registrarRapido({
    required String dataLocal,
    required String tipo,
    required double kcal,
    String? nome,
    double? proteinaG,
    double? carboidratoG,
    double? gorduraG,
  }) {
    for (final v in [kcal, proteinaG, carboidratoG, gorduraG]) {
      if (v != null && (v.isNaN || v < 0 || v > 10000)) {
        throw ArgumentError('Valores entre 0 e 10.000.');
      }
    }
    final n = nome?.trim();
    return _inserir(dataLocal, tipo, RegistrosAlimentoCompanion(
      nome: Value(n == null || n.isEmpty ? 'Registro rápido' : n),
      quantidade: const Value(1),
      unidade: const Value('rapido'),
      gramas: const Value(100),
      snapKcal: Value(kcal),
      snapProteinaG: Value(proteinaG),
      snapCarboidratoG: Value(carboidratoG),
      snapGorduraG: Value(gorduraG),
    ));
  }

  /// Muda a quantidade e mantém o snapshot original.
  Future<void> editarQuantidade(RegistroAlimento r, double quantidade, {Porcao? porcao}) {
    if (r.unidade == 'rapido') throw StateError('Registro rápido não tem quantidade.');
    final gramas = _gramas(quantidade, porcao);
    return db.transaction(() async {
      await (db.update(db.registrosAlimento)..where((t) => t.id.equals(r.id))).write(
        RegistrosAlimentoCompanion(
          quantidade: Value(quantidade),
          unidade: Value(porcao != null ? 'porcao' : (r.unidade == 'ml' ? 'ml' : 'g')),
          porcaoId: Value(porcao?.id),
          gramas: Value(gramas),
          atualizadoEm: Value(DateTime.now().toUtc()),
          versao: Value(r.versao + 1),
        ),
      );
      await _refeicaoMudou([r.refeicaoId]);
    });
  }

  /// Exclusão lógica; [restaurar] é o "Desfazer" (doc 06).
  Future<void> excluir(List<String> ids) => _marcarExcluido(ids, DateTime.now().toUtc());
  Future<void> restaurar(List<String> ids) => _marcarExcluido(ids, null);

  Future<void> _marcarExcluido(List<String> ids, DateTime? quando) => db.transaction(() async {
        await (db.update(db.registrosAlimento)..where((t) => t.id.isIn(ids))).write(
          RegistrosAlimentoCompanion(
            excluidoEm: Value(quando),
            atualizadoEm: Value(DateTime.now().toUtc()),
          ),
        );
        final q = db.selectOnly(db.registrosAlimento, distinct: true)
          ..addColumns([db.registrosAlimento.refeicaoId])
          ..where(db.registrosAlimento.id.isIn(ids));
        await _refeicaoMudou([for (final r in await q.get()) r.read(db.registrosAlimento.refeicaoId)!]);
      });

  /// A refeição é um registro de nutrição no Health Connect: cada mudança
  /// nos itens sobe a versão dela e a marca para envio (doc 02, regra 1).
  Future<void> _refeicaoMudou(List<String> refeicaoIds) async {
    for (final id in refeicaoIds.toSet()) {
      await db.customUpdate('UPDATE refeicoes SET versao = versao + 1, atualizado_em = ? WHERE id = ?',
          variables: [Variable(DateTime.now().toUtc()), Variable(id)], updates: {db.refeicoes});
      await db.marcarPendenteHc('refeicao', id);
    }
  }

  /// Copia os itens da refeição para a refeição do mesmo tipo em
  /// [dataDestino]. Devolve os ids novos, para o "Desfazer".
  Future<List<String>> copiarRefeicao(RefeicaoDoDia origem, String dataDestino) =>
      db.transaction(() async {
        final ids = <String>[];
        for (final r in origem.itens) {
          ids.add(await _inserir(dataDestino, origem.refeicao.tipo, r.toCompanion(false).copyWith(
                id: const Value.absent(),
                criadoEm: const Value.absent(),
                atualizadoEm: const Value.absent(),
                versao: const Value(1),
                excluidoEm: const Value(null),
              )));
        }
        return ids;
      });

  Future<String> _inserir(String data, String tipo, RegistrosAlimentoCompanion item) =>
      db.transaction(() async {
        final agora = DateTime.now().toUtc();
        final refeicao = await _refeicao(data, tipo, agora);
        final id = novoId();
        await db.into(db.registrosAlimento).insert(item.copyWith(
              id: Value(id),
              criadoEm: Value(agora),
              atualizadoEm: Value(agora),
              refeicaoId: Value(refeicao),
            ));
        await _refeicaoMudou([refeicao]);
        return id;
      });

  /// Uma refeição por tipo e dia; cria na primeira vez.
  Future<String> _refeicao(String data, String tipo, DateTime agora) async {
    final existente = await (db.select(db.refeicoes)
          ..where((r) => r.dataLocal.equals(data) & r.tipo.equals(tipo) & r.excluidoEm.isNull())
          ..limit(1))
        .getSingleOrNull();
    if (existente != null) return existente.id;
    final id = novoId();
    // Dia passado ou futuro: meio-dia local, para a data não mudar com o fuso.
    final instante = data == dataLocal(agora)
        ? agora
        : DateTime.parse('${data}T12:00:00').toUtc();
    await db.into(db.refeicoes).insert(RefeicoesCompanion.insert(
          id: id,
          criadoEm: agora,
          atualizadoEm: agora,
          tipo: tipo,
          instante: instante,
          dataLocal: data,
          fuso: fusoAtual(),
        ));
    return id;
  }

  static double _gramas(double quantidade, Porcao? porcao) {
    final g = porcao == null ? quantidade : quantidade * porcao.gramas;
    if (quantidade.isNaN || quantidade <= 0 || g > limiteGramas) {
      throw ArgumentError('Quantidade entre 0 e ${limiteGramas ~/ 1000} kg.');
    }
    return g;
  }
}
