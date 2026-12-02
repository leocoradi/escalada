import 'package:drift/drift.dart';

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
