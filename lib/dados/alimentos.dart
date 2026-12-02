import 'package:drift/drift.dart';

import '../dominio/nutricao.dart' show normalizar;
import '../externo/open_food_facts.dart';
import '../util/ids.dart';
import 'banco.dart';

/// Única porta de escrita de alimentos e porções (doc 02, requisito 2).
class RepositorioAlimentos {
  RepositorioAlimentos(this.db);
  final Banco db;

  /// Produto já salvo com esse código de barras: a segunda leitura funciona
  /// sem rede (doc 06, "Ler código de barras").
  Future<Alimento?> porCodigo(String codigo) => (db.select(db.alimentos)
        ..where((a) => a.codigoBarras.equals(codigo) & a.excluidoEm.isNull())
        ..limit(1))
      .getSingleOrNull();

  /// Salva o produto do Open Food Facts como "não conferido" (doc 07, regra 5)
  /// e a porção do rótulo como porção cadastrada (doc 07, regra 6).
  Future<Alimento> salvarDoOff(ProdutoOff p) async {
    final agora = DateTime.now().toUtc();
    final id = novoId();
    await db.transaction(() async {
      await db.into(db.alimentos).insert(AlimentosCompanion.insert(
            id: id,
            criadoEm: agora,
            atualizadoEm: agora,
            origem: 'off',
            origemId: Value(p.codigo),
            nome: p.nome,
            marca: Value(p.marca),
            base: p.base,
            kcal: Value(p.kcal),
            proteinaG: Value(p.proteinaG),
            carboidratoG: Value(p.carboidratoG),
            gorduraG: Value(p.gorduraG),
            fibraG: Value(p.fibraG),
            sodioMg: Value(p.sodioMg),
            codigoBarras: Value(p.codigo),
            conferido: const Value(false),
            termosBusca: Value(termosDeBusca(p.nome, p.marca)),
          ));
      if (p.porcaoG != null) {
        await db.into(db.porcoes).insert(PorcoesCompanion.insert(
              id: novoId(),
              criadoEm: agora,
              atualizadoEm: agora,
              alimentoId: id,
              nome: p.porcaoNome ?? 'porção',
              gramas: p.porcaoG!,
            ));
      }
    });
    return (await porCodigo(p.codigo))!;
  }

  /// Busca sem acento e sem caixa; cada palavra digitada precisa aparecer no
  /// nome ou na marca. Favoritos primeiro, depois nomes mais curtos (o
  /// alimento básico antes das variações).
  Future<List<Alimento>> buscar(String texto, {int limite = 50}) {
    final palavras = normalizar(texto).split(RegExp(r'\s+')).where((p) => p.isNotEmpty);
    final q = db.select(db.alimentos)..where((a) => a.excluidoEm.isNull());
    for (final p in palavras) {
      final escapada = p.replaceAll(r'\', r'\\').replaceAll('%', r'\%').replaceAll('_', r'\_');
      q.where((a) => a.termosBusca.like('%$escapada%', escapeChar: r'\'));
    }
    q
      ..orderBy([
        (a) => OrderingTerm.desc(a.favorito),
        (a) => OrderingTerm.asc(a.nome.length),
        (a) => OrderingTerm.asc(a.nome),
      ])
      ..limit(limite);
    return q.get();
  }

  Stream<List<Alimento>> observarFavoritos() => (db.select(db.alimentos)
        ..where((a) => a.favorito & a.excluidoEm.isNull())
        ..orderBy([(a) => OrderingTerm.asc(a.nome)]))
      .watch();

  /// Alimentos dos registros mais recentes, sem repetir.
  Stream<List<Alimento>> observarRecentes({int limite = 30}) {
    final ultimo = db.registrosAlimento.criadoEm.max();
    final q = db.select(db.alimentos).join([
      innerJoin(db.registrosAlimento,
          db.registrosAlimento.alimentoId.equalsExp(db.alimentos.id),
          useColumns: false),
    ])
      ..where(db.alimentos.excluidoEm.isNull())
      ..addColumns([ultimo])
      ..groupBy([db.alimentos.id])
      ..orderBy([OrderingTerm.desc(ultimo)])
      ..limit(limite);
    return q.watch().map((l) => [for (final r in l) r.readTable(db.alimentos)]);
  }

  Future<Alimento?> porId(String id) =>
      (db.select(db.alimentos)..where((a) => a.id.equals(id))).getSingleOrNull();

  Future<List<Porcao>> porcoesDe(String alimentoId) => (db.select(db.porcoes)
        ..where((p) => p.alimentoId.equals(alimentoId) & p.excluidoEm.isNull())
        ..orderBy([(p) => OrderingTerm.asc(p.gramas)]))
      .get();

  Future<void> definirFavorito(Alimento a, bool favorito) =>
      (db.update(db.alimentos)..where((t) => t.id.equals(a.id))).write(AlimentosCompanion(
        favorito: Value(favorito),
        atualizadoEm: Value(DateTime.now().toUtc()),
      ));

  /// Alimento próprio ou cadastrado pelo rótulo (doc 06). kcal e macros podem
  /// faltar; a tela avisa.
  Future<Alimento> criarProprio({
    required String nome,
    required String base,
    double? kcal,
    double? proteinaG,
    double? carboidratoG,
    double? gorduraG,
    String? codigoBarras,
  }) async {
    nome = nome.trim();
    if (nome.isEmpty) throw ArgumentError('Informe o nome.');
    if (base != '100g' && base != '100ml') throw ArgumentError('Base inválida.');
    for (final v in [kcal, proteinaG, carboidratoG, gorduraG]) {
      if (v != null && (v.isNaN || v < 0 || v > 1000)) {
        throw ArgumentError('Valores entre 0 e 1.000 por 100.');
      }
    }
    final agora = DateTime.now().toUtc();
    final id = novoId();
    await db.into(db.alimentos).insert(AlimentosCompanion.insert(
          id: id,
          criadoEm: agora,
          atualizadoEm: agora,
          origem: 'usuario',
          nome: nome,
          base: base,
          kcal: Value(kcal),
          proteinaG: Value(proteinaG),
          carboidratoG: Value(carboidratoG),
          gorduraG: Value(gorduraG),
          codigoBarras: Value(codigoBarras),
          termosBusca: Value(termosDeBusca(nome, null)),
        ));
    return (await porId(id))!;
  }

  /// Porção cadastrada pelo usuário (doc 06, "Cadastrar porção").
  Future<Porcao> criarPorcao(String alimentoId, String nome, double gramas) async {
    nome = nome.trim();
    if (nome.isEmpty) throw ArgumentError('Informe o nome da porção.');
    if (gramas.isNaN || gramas <= 0 || gramas > 5000) {
      throw ArgumentError('Gramas entre 0 e 5.000.');
    }
    final agora = DateTime.now().toUtc();
    final id = novoId();
    await db.into(db.porcoes).insert(PorcoesCompanion.insert(
        id: id, criadoEm: agora, atualizadoEm: agora, alimentoId: alimentoId, nome: nome, gramas: gramas));
    return (db.select(db.porcoes)..where((p) => p.id.equals(id))).getSingle();
  }

  /// Teste da fase 0: produtos lidos e quantos vieram com kcal e macros.
  Stream<({int total, int completos})> observarContagemOff() =>
      (db.select(db.alimentos)
            ..where((a) => a.origem.equals('off') & a.excluidoEm.isNull()))
          .watch()
          .map((l) => (
                total: l.length,
                completos: l.where(alimentoCompleto).length,
              ));
}

bool alimentoCompleto(Alimento a) =>
    a.kcal != null && a.proteinaG != null && a.carboidratoG != null && a.gorduraG != null;
