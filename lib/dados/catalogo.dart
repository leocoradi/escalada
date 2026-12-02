import 'dart:convert';

import 'package:drift/drift.dart';

import 'banco.dart';

/// Importa a TACO e as medidas caseiras que vêm no APK (dados/README.md).
/// Ids estáveis (`taco:N`) fazem a reimportação atualizar valores sem
/// quebrar registros nem favoritos (doc 04, "Catálogos").
class Catalogo {
  Catalogo(this.db);
  final Banco db;

  static const chaveVersao = 'catalogo_taco';

  // shortcut: versão escrita à mão; aumente ao mudar alimentos_taco.json ou
  // medidas_caseiras.json. Evoluir para hash do arquivo se mudar com frequência.
  static const versao = 'taco4-2011+medidas-2026-12-02';

  /// Importa só se a versão gravada no banco for outra.
  Future<bool> garantir(Future<String> Function(String caminho) ler) async {
    if (await db.lerMeta(chaveVersao) == versao) return false;
    await importar(
      await ler('dados/alimentos_taco.json'),
      await ler('dados/medidas_caseiras.json'),
    );
    return true;
  }

  Future<void> importar(String tacoJson, String medidasJson) async {
    final agora = DateTime.now().toUtc();
    final alimentos = [
      for (final a in (jsonDecode(tacoJson) as Map)['alimentos'] as List)
        _alimento(a as Map<String, Object?>, agora),
    ];
    final ids = {for (final a in alimentos) a.id.value};
    final porcoes = _porcoes(jsonDecode(medidasJson) as Map<String, Object?>, ids, agora);

    await db.transaction(() async {
      await db.batch((b) {
        for (final a in alimentos) {
          // Atualiza os valores e mantém o que é do usuário (favorito).
          b.insert(db.alimentos, a,
              onConflict: DoUpdate((_) => a.copyWith(favorito: const Value.absent(),
                  criadoEm: const Value.absent())));
        }
        for (final p in porcoes) {
          b.insert(db.porcoes, p, onConflict: DoUpdate((_) => p));
        }
      });
      await db.gravarMeta(chaveVersao, versao);
    });
  }

  static AlimentosCompanion _alimento(Map<String, Object?> a, DateTime agora) {
    double? n(String k) => (a[k] as num?)?.toDouble();
    final nome = a['descricao'] as String;
    return AlimentosCompanion.insert(
      id: a['id'] as String,
      criadoEm: agora,
      atualizadoEm: agora,
      origem: 'taco',
      origemId: Value('${a['origem_id']}'),
      nome: nome,
      grupo: Value(a['grupo'] as String?),
      base: a['unidade_base'] == 'ml' ? '100ml' : '100g',
      kcal: Value(n('energia_kcal')),
      proteinaG: Value(n('proteina_g')),
      carboidratoG: Value(n('carboidrato_g')),
      gorduraG: Value(n('gordura_g')),
      fibraG: Value(n('fibra_g')),
      sodioMg: Value(n('sodio_mg')),
      versaoCatalogo: Value(a['versao_catalogo'] as String?),
      termosBusca: Value(termosDeBusca(nome, null)),
    );
  }

  static const _medidasPorVolume = {'colher de sopa': 15.0, 'xícara': 240.0};
  static const _nomesUnidade = {
    'unidade': 'unidade',
    'maco': 'maço',
    'file': 'filé',
    'pedaco': 'pedaço',
  };

  /// Porções das medidas caseiras ligadas a um alimento da TACO: unidades
  /// (fatia, lata...) e, com densidade conhecida, colher de sopa e xícara.
  static List<PorcoesCompanion> _porcoes(
      Map<String, Object?> medidas, Set<String> alimentos, DateTime agora) {
    final porId = <String, PorcoesCompanion>{};
    void add(String alimento, String nome, double gramas) {
      final id = 'medida:$alimento:$nome';
      // Mesmo alimento em mais de uma chave: vale a primeira.
      porId.putIfAbsent(
          id,
          () => PorcoesCompanion.insert(
                id: id,
                criadoEm: agora,
                atualizadoEm: agora,
                alimentoId: alimento,
                nome: nome,
                gramas: double.parse(gramas.toStringAsFixed(1)),
              ));
    }

    for (final i in medidas['ingredientes'] as List) {
      final m = i as Map<String, Object?>;
      final alimento = m['alimento_id'];
      if (alimento is! String || !alimentos.contains(alimento)) continue;
      final unidades = (m['unidades'] as Map?) ?? const {};
      for (final MapEntry(:key, :value) in unidades.entries) {
        final g = ((value as List).first as num).toDouble();
        if (g > 0) add(alimento, _nomesUnidade[key] ?? key as String, g);
      }
      final gPorMl = (m['g_por_ml'] as num?)?.toDouble();
      if (gPorMl != null && gPorMl > 0) {
        for (final MapEntry(:key, :value) in _medidasPorVolume.entries) {
          add(alimento, key, value * gPorMl);
        }
      }
    }
    return porId.values.toList();
  }
}
