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
  /// nome ou na marca. Ordem em [ordenarBusca]: o que eu mais registrei nos
  /// últimos 90 dias vem antes dos pratos que nunca comi (doc 03, fluxo 1).
  Future<List<Alimento>> buscar(String texto, {int limite = 50, DateTime? agora}) async {
    final palavras = normalizar(texto).split(RegExp(r'\s+')).where((p) => p.isNotEmpty).toList();
    if (palavras.isEmpty) return const [];
    final q = db.select(db.alimentos)..where((a) => a.excluidoEm.isNull());
    for (final p in palavras) {
      final escapada = p.replaceAll(r'\', r'\\').replaceAll('%', r'\%').replaceAll('_', r'\_');
      q.where((a) => a.termosBusca.like('%$escapada%', escapeChar: r'\'));
    }
    // shortcut: ordena em Dart os primeiros 500 que casam; a TACO inteira tem
    // ~700 itens com os pratos. Evoluir para ORDER BY em SQL se o catálogo passar de milhares.
    final candidatos = await (q..limit(500)).get();
    final usos = await _usos(candidatos.map((a) => a.id), agora ?? DateTime.now());
    return ordenarBusca(candidatos, usos, palavras.first).take(limite).toList();
  }

  /// Quantas vezes cada alimento foi registrado nos últimos 90 dias.
  Future<Map<String, int>> _usos(Iterable<String> ids, DateTime agora) async {
    final r = db.registrosAlimento;
    final n = r.id.count();
    final q = db.selectOnly(r)
      ..addColumns([r.alimentoId, n])
      ..where(r.alimentoId.isIn(ids) &
          r.excluidoEm.isNull() &
          r.criadoEm.isBiggerOrEqualValue(agora.toUtc().subtract(const Duration(days: 90))))
      ..groupBy([r.alimentoId]);
    return {for (final l in await q.get()) l.read(r.alimentoId)!: l.read(n)!};
  }

  /// Último registro (não excluído) de cada alimento usado, do mais novo para
  /// o mais velho: a lista "Recentes" mostra e repete a porção de sempre.
  Stream<List<Recente>> observarRecentes({int limite = 30}) {
    final r = db.registrosAlimento;
    final q = db.select(r).join([innerJoin(db.alimentos, db.alimentos.id.equalsExp(r.alimentoId))])
      ..where(r.excluidoEm.isNull() & db.alimentos.excluidoEm.isNull())
      ..orderBy([OrderingTerm.desc(r.criadoEm)])
      // shortcut: lê os 400 últimos registros para achar 30 alimentos distintos;
      // quem registra sempre as mesmas poucas coisas pode ver menos de 30.
      ..limit(400);
    return q.watch().map((linhas) {
      final vistos = <String>{};
      final l = <Recente>[];
      for (final x in linhas) {
        final a = x.readTable(db.alimentos);
        if (vistos.add(a.id)) l.add(Recente(a, x.readTable(r)));
        if (l.length == limite) break;
      }
      return l;
    });
  }

  /// Último registro do alimento, para a folha abrir com a porção de sempre.
  Future<RegistroAlimento?> ultimoRegistro(String alimentoId) => (db.select(db.registrosAlimento)
        ..where((r) => r.alimentoId.equals(alimentoId) & r.excluidoEm.isNull())
        ..orderBy([(r) => OrderingTerm.desc(r.criadoEm)])
        ..limit(1))
      .getSingleOrNull();

  Stream<List<Alimento>> observarFavoritos() => (db.select(db.alimentos)
        ..where((a) => a.favorito & a.excluidoEm.isNull())
        ..orderBy([(a) => OrderingTerm.asc(a.nome)]))
      .watch();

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

/// Alimento da lista "Recentes" com o último registro dele.
class Recente {
  const Recente(this.alimento, this.ultimo);
  final Alimento alimento;
  final RegistroAlimento ultimo;
}

/// Ordem da busca: favoritos; mais registrados nos últimos 90 dias; nome cuja
/// primeira parte (até a vírgula) é a palavra buscada, como "Arroz, tipo 1"
/// para "arroz"; nome que começa com ela; nome mais curto; ordem alfabética.
List<Alimento> ordenarBusca(List<Alimento> l, Map<String, int> usos, String primeira) {
  int nivel(Alimento a) {
    final n = normalizar(a.nome);
    if (n.split(',').first.trim() == primeira) return 0;
    return n.startsWith(primeira) ? 1 : 2;
  }

  final chaves = {for (final a in l) a.id: (a.favorito ? 0 : 1, -(usos[a.id] ?? 0), nivel(a))};
  return [...l]..sort((x, y) {
      final (fx, ux, nx) = chaves[x.id]!;
      final (fy, uy, ny) = chaves[y.id]!;
      for (final c in [fx.compareTo(fy), ux.compareTo(uy), nx.compareTo(ny), x.exibicao.length.compareTo(y.exibicao.length)]) {
        if (c != 0) return c;
      }
      return x.exibicao.compareTo(y.exibicao);
    });
}
