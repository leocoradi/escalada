import 'dart:convert';

import 'package:drift/drift.dart';

import '../dominio/nutricao.dart' show normalizar;
import '../dominio/treino.dart' show atividadesPadrao;
import 'banco.dart';

/// Importa a TACO e as medidas caseiras que vêm no APK (dados/README.md).
/// Ids estáveis (`taco:N`) fazem a reimportação atualizar valores sem
/// quebrar registros nem favoritos (doc 04, "Catálogos").
class Catalogo {
  Catalogo(this.db);
  final Banco db;

  static const chaveVersao = 'catalogo_taco';

  // shortcut: versão escrita à mão; aumente ao mudar alimentos_taco.json,
  // medidas_caseiras.json ou alimentos_nomes_curtos.json. Evoluir para hash
  // dos arquivos se mudarem com frequência.
  static const versao = 'taco4-2011+medidas-2026-12-02+curtos-2026-12-05';

  static const chaveExercicios = 'catalogo_exercicios';

  // shortcut: `versao_catalogo` de dados/exercicios.json + `versao` de
  // dados/exercicios_pt.json, copiadas à mão para não ler 1 MB a cada
  // abertura; aumente junto com qualquer um dos dois arquivos.
  static const versaoExercicios = 'fed-5bb747e3fc65+pt-2026-12-05';

  static const chaveAtividades = 'catalogo_atividades';

  /// Muda sozinha quando a lista de atividades muda no código.
  static String get versaoAtividades =>
      [for (final MapEntry(:key, :value) in atividadesPadrao.entries) '$key=${value.nome}'].join(',');

  static const chaveReceitas = 'catalogo_receitas';

  // shortcut: versão escrita à mão; aumente ao mudar pratos_app.json ou
  // receitas_afrodite_calculadas.json.
  static const versaoReceitas = 'pratos98+afrodite585-preparo-2026-12-02';

  /// Importa cada catálogo só se a versão gravada no banco for outra.
  Future<bool> garantir(Future<String> Function(String caminho) ler) async {
    var mudou = false;
    if (await db.lerMeta(chaveVersao) != versao) {
      await importar(
        await ler('dados/alimentos_taco.json'),
        await ler('dados/medidas_caseiras.json'),
        await ler('dados/alimentos_nomes_curtos.json'),
      );
      mudou = true;
    }
    if (await db.lerMeta(chaveExercicios) != versaoExercicios) {
      await importarExercicios(await ler('dados/exercicios.json'), await ler('dados/exercicios_pt.json'));
      mudou = true;
    }
    if (await db.lerMeta(chaveAtividades) != versaoAtividades) {
      await importarAtividades();
      mudou = true;
    }
    if (await db.lerMeta(chaveReceitas) != versaoReceitas) {
      await importarReceitas(
        await ler('dados/pratos_app.json'),
        await ler('dados/receitas_afrodite_calculadas.json'),
      );
      mudou = true;
    }
    return mudou;
  }

  /// free-exercise-db (doc 09), com o nome em português de
  /// dados/exercicios_pt.json quando houver. `nomeOriginal` guarda o nome do
  /// catálogo (português ou, sem tradução, inglês); o inglês fica na busca.
  /// Reimportar atualiza o catálogo e mantém o que é do usuário: nome dado
  /// por ele, "oculto" e descanso.
  Future<void> importarExercicios(String json, [String? nomesPtJson]) async {
    final agora = DateTime.now().toUtc();
    final d = jsonDecode(json) as Map<String, Object?>;
    final versaoArquivo = d['versao_catalogo'] as String?;
    final pt = nomesPtJson == null
        ? const <String, Object?>{}
        : (jsonDecode(nomesPtJson) as Map<String, Object?>)['nomes'] as Map<String, Object?>;
    ExerciciosCompanion linha(Map<String, Object?> e) {
      final nomes = ((pt[e['origem_id']] as List?) ?? [e['nome_original']]).cast<String>();
      return ExerciciosCompanion.insert(
        id: 'fed:${e['origem_id']}',
        criadoEm: agora,
        atualizadoEm: agora,
        origem: 'free-exercise-db',
        origemId: Value(e['origem_id'] as String),
        nome: nomes.first,
        nomeOriginal: Value(nomes.first),
        tipo: e['tipo'] as String,
        equipamento: Value(e['equipamento'] as String?),
        musculosPrimarios: Value((e['musculos_primarios'] as List).join(',')),
        musculosSecundarios: Value((e['musculos_secundarios'] as List).join(',')),
        instrucoes: Value((e['instrucoes'] as List?)?.join('\n')),
        termosBusca: Value(normalizar('${nomes.join(' ')} ${e['nome_original']} '
            '${(e['musculos_primarios'] as List).join(' ')} ${e['equipamento'] ?? ''}')),
        versaoCatalogo: Value(versaoArquivo),
      );
    }

    final linhas = [for (final e in (d['exercicios'] as List).cast<Map<String, Object?>>()) linha(e)];
    await db.transaction(() async {
      await db.batch((b) {
        for (final l in linhas) {
          // Nome que o usuário não mudou (igual ao do catálogo) acompanha o
          // catálogo; antes do upsert, `nome_original` ainda é o antigo.
          // shortcut: um nome em português trocado no JSON depois de gravado
          // conta como renomeado pelo usuário; guardar o nome anterior se
          // isso acontecer.
          b.update(
              db.exercicios, ExerciciosCompanion(nome: l.nome, termosBusca: l.termosBusca),
              where: ($ExerciciosTable e) =>
                  e.id.equals(l.id.value) &
                  (e.nome.equalsExp(e.nomeOriginal) | e.nome.equals(l.nome.value)));
          b.insert(db.exercicios, l,
              onConflict: DoUpdate((_) => l.copyWith(
                    nome: const Value.absent(),
                    criadoEm: const Value.absent(),
                    termosBusca: const Value.absent(),
                  )));
        }
      });
      await db.gravarMeta(chaveExercicios, versaoExercicios);
    });
  }

  /// Esportes e atividades por tempo (doc 09, regra 12), com id
  /// `atividade:<chave>`. Como no free-exercise-db, reimportar mantém o nome
  /// dado pelo usuário e o "oculto".
  Future<void> importarAtividades() async {
    final agora = DateTime.now().toUtc();
    await db.transaction(() async {
      await db.batch((b) {
        for (final MapEntry(:key, :value) in atividadesPadrao.entries) {
          final l = ExerciciosCompanion.insert(
            id: 'atividade:$key',
            criadoEm: agora,
            atualizadoEm: agora,
            origem: 'escalada',
            origemId: Value(key),
            nome: value.nome,
            nomeOriginal: Value(value.nome),
            tipo: 'atividade',
            termosBusca: Value(normalizar(value.nome)),
          );
          b.insert(db.exercicios, l,
              onConflict: DoUpdate((_) => l.copyWith(
                    nome: const Value.absent(),
                    criadoEm: const Value.absent(),
                    termosBusca: const Value.absent(),
                  )));
        }
      });
      await db.gravarMeta(chaveAtividades, versaoAtividades);
    });
  }

  /// Pratos do app e receitas do afrodite com macros (doc 08, "Fontes das
  /// cartas"). Reimportar atualiza valores e ingredientes e mantém o
  /// "Nunca mostrar" do usuário.
  Future<void> importarReceitas(String pratosJson, String afroditeJson) async {
    final agora = DateTime.now().toUtc();
    final receitas = <ReceitasCompanion>[];
    final ingredientes = <IngredientesReceitaCompanion>[];
    void add(Map<String, Object?> r, String origem, Map<String, Object?> total,
        {required String Function(Map<String, Object?>) descricao, bool estimado = false, bool completa = true}) {
      final id = r['id'] as String;
      double? n(String k) => (total[k] as num?)?.toDouble();
      final porcoes = (r['porcoes'] as num?)?.toDouble() ?? 1;
      receitas.add(ReceitasCompanion.insert(
        id: id,
        criadoEm: agora,
        atualizadoEm: agora,
        origem: origem,
        nome: (r['nome'] as String).trim(),
        tiposRefeicao: Value((r['tipos_refeicao'] as List).join(',')),
        porcoes: Value(porcoes),
        pesoG: (r['peso_ingredientes_g'] as num).toDouble(),
        kcal: Value(n('energia_kcal')),
        proteinaG: Value(n('proteina_g')),
        carboidratoG: Value(n('carboidrato_g')),
        gorduraG: Value(n('gordura_g')),
        modoPreparo: Value((r['modo_preparo'] as List?)?.join('\n')),
        alergenos: Value((r['alergenos'] as List).join(',')),
        estimado: Value(estimado),
        completa: Value(completa),
        versaoCatalogo: const Value(versaoReceitas),
      ));
      final itens = (r['ingredientes'] as List).cast<Map<String, Object?>>();
      for (var i = 0; i < itens.length; i++) {
        ingredientes.add(IngredientesReceitaCompanion.insert(
          id: '$id#$i',
          criadoEm: agora,
          atualizadoEm: agora,
          receitaId: id,
          alimentoId: Value(itens[i]['alimento_id'] as String?),
          descricao: descricao(itens[i]),
          gramas: (itens[i]['gramas'] as num).toDouble(),
          ordem: i,
        ));
      }
    }

    for (final r in ((jsonDecode(pratosJson) as Map)['pratos'] as List).cast<Map<String, Object?>>()) {
      // por_porcao × porções = receita inteira.
      final porcoes = (r['porcoes'] as num).toDouble();
      final pp = r['por_porcao'] as Map<String, Object?>;
      add(r, 'prato_app', {for (final e in pp.entries) e.key: e.value == null ? null : (e.value as num) * porcoes},
          descricao: (i) => i['descricao'] as String);
    }
    for (final r in ((jsonDecode(afroditeJson) as Map)['receitas'] as List).cast<Map<String, Object?>>()) {
      add(r, 'afrodite', r['total'] as Map<String, Object?>,
          descricao: (i) => i['linha'] as String, estimado: true, completa: r['completa'] as bool);
    }

    await db.transaction(() async {
      await db.customStatement(
          "DELETE FROM ingredientes_receita WHERE receita_id IN (SELECT id FROM receitas WHERE origem <> 'usuario')");
      await db.batch((b) {
        for (final r in receitas) {
          b.insert(db.receitas, r,
              onConflict: DoUpdate((_) => r.copyWith(
                    criadoEm: const Value.absent(),
                    nuncaMostrar: const Value.absent(),
                  )));
        }
        b.insertAll(db.ingredientesReceita, ingredientes);
      });
      await db.gravarMeta(chaveReceitas, versaoReceitas);
    });
  }

  Future<void> importar(String tacoJson, String medidasJson, [String? nomesCurtosJson]) async {
    final agora = DateTime.now().toUtc();
    final curtos = nomesCurtosJson == null
        ? const <String, Object?>{}
        : (jsonDecode(nomesCurtosJson) as Map<String, Object?>)['nomes'] as Map<String, Object?>;
    final alimentos = [
      for (final a in (jsonDecode(tacoJson) as Map)['alimentos'] as List)
        _alimento(a as Map<String, Object?>, agora, curtos[(a as Map)['id']] as String?),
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

  static AlimentosCompanion _alimento(Map<String, Object?> a, DateTime agora, String? curto) {
    double? n(String k) => (a[k] as num?)?.toDouble();
    final nome = a['descricao'] as String;
    return AlimentosCompanion.insert(
      id: a['id'] as String,
      criadoEm: agora,
      atualizadoEm: agora,
      origem: 'taco',
      origemId: Value('${a['origem_id']}'),
      nome: nome,
      nomeCurto: Value(curto),
      grupo: Value(a['grupo'] as String?),
      base: a['unidade_base'] == 'ml' ? '100ml' : '100g',
      kcal: Value(n('energia_kcal')),
      proteinaG: Value(n('proteina_g')),
      carboidratoG: Value(n('carboidrato_g')),
      gorduraG: Value(n('gordura_g')),
      fibraG: Value(n('fibra_g')),
      sodioMg: Value(n('sodio_mg')),
      versaoCatalogo: Value(a['versao_catalogo'] as String?),
      // O curto entra na busca: "mandioquinha" acha "Batata, baroa".
      termosBusca: Value(termosDeBusca(curto == null ? nome : '$nome $curto', null)),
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
