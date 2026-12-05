import 'package:drift/drift.dart';

import '../dominio/nutricao.dart';
import '../dominio/receitas.dart';
import '../util/ids.dart';
import 'banco.dart';
import 'diario.dart';

Pref prefDe(Preferencia p) => Pref(p.alvoTipo, p.alvo, p.tipo);

/// Alimento como as preferências o comparam: id, grupo, nome e marca.
Casavel casavelDe(Alimento a) =>
    Casavel(alimentoId: a.id, grupo: a.grupo, texto: normalizar('${a.nome} ${a.marca ?? ''} ${a.grupo ?? ''}'));

List<String> listaDe(String texto) => texto.isEmpty ? const [] : texto.split(',');

/// Receita com os ingredientes, para o detalhe da carta.
class ReceitaCompleta {
  const ReceitaCompleta(this.receita, this.ingredientes);
  final Receita receita;
  final List<(IngredienteReceita, Alimento?)> ingredientes;

  ReceitaDados get dados => ReceitaDados(
        id: receita.id,
        nome: receita.nome,
        total: Macros(
            kcal: receita.kcal,
            proteinaG: receita.proteinaG,
            carboidratoG: receita.carboidratoG,
            gorduraG: receita.gorduraG),
        pesoG: receita.pesoG,
        porcoes: receita.porcoes,
        porGramas: receita.origem == 'afrodite',
        nuncaMostrar: receita.nuncaMostrar,
        itens: [
          for (final (i, a) in ingredientes)
            Casavel(alimentoId: i.alimentoId, grupo: a?.grupo, texto: normalizar('${i.descricao} ${a?.nome ?? ''}')),
          Casavel(texto: normalizar(receita.nome)),
          if (receita.alergenos.isNotEmpty) Casavel(texto: receita.alergenos.replaceAll(',', ' ')),
        ],
      );
}

/// Única porta de escrita de receitas, preferências e avaliações (doc 02).
class RepositorioReceitas {
  RepositorioReceitas(this.db);
  final Banco db;

  // ---------------------------------------------------------------- preferências

  Stream<List<Preferencia>> observarPreferencias() => (db.select(db.preferencias)
        ..where((p) => p.excluidoEm.isNull())
        ..orderBy([(p) => OrderingTerm.asc(p.tipo), (p) => OrderingTerm.asc(p.rotulo)]))
      .watch();

  Future<List<Pref>> _prefs() async =>
      [for (final p in await (db.select(db.preferencias)..where((p) => p.excluidoEm.isNull())).get()) prefDe(p)];

  /// Devolve o id, para o "Desfazer".
  Future<String> adicionarPreferencia({
    required String alvoTipo,
    required String alvo,
    required String rotulo,
    required String tipo,
  }) async {
    alvo = alvo.trim();
    rotulo = rotulo.trim();
    if (alvo.isEmpty || rotulo.isEmpty) throw ArgumentError('Informe o alimento ou o termo.');
    if (!tiposPreferencia.contains(tipo) || !const ['alimento', 'grupo', 'termo'].contains(alvoTipo)) {
      throw ArgumentError('Preferência inválida.');
    }
    // Alergia não pode valer só para um id: "Amendoim, grão, cru" tem de pegar
    // também o torrado, a paçoca e o ingrediente sem vínculo. Vira o termo do
    // nome até a primeira vírgula, que casa com ingredientes, nomes e alérgenos.
    if (tipo == 'alergia' && alvoTipo == 'alimento') {
      final a = await (db.select(db.alimentos)..where((a) => a.id.equals(alvo))).getSingleOrNull();
      if (a != null) {
        alvoTipo = 'termo';
        alvo = rotulo = a.nome.split(',').first.trim();
      }
    }
    final agora = DateTime.now().toUtc();
    final id = novoId();
    await db.into(db.preferencias).insert(PreferenciasCompanion.insert(
        id: id, criadoEm: agora, atualizadoEm: agora, alvoTipo: alvoTipo, alvo: alvo, rotulo: rotulo, tipo: tipo));
    return id;
  }

  Future<void> removerPreferencia(String id) => _marcar(db.preferencias, id, DateTime.now().toUtc());
  Future<void> restaurarPreferencia(String id) => _marcar(db.preferencias, id, null);

  Future<void> _marcar(TableInfo<Table, dynamic> t, String id, DateTime? quando) => db.customUpdate(
        'UPDATE ${t.actualTableName} SET excluido_em = ?, atualizado_em = ? WHERE id = ?',
        variables: [
          Variable(quando),
          Variable(DateTime.now().toUtc()),
          Variable(id),
        ],
        updates: {t},
      );

  /// Preferência de exclusão ou alergia que casa com o alimento (e, se ele
  /// for uma receita registrada, com os ingredientes dela). Alergia primeiro.
  Future<Preferencia?> bloqueioDe(Alimento a) async {
    final prefs = await (db.select(db.preferencias)
          ..where((p) => p.excluidoEm.isNull() & p.tipo.isIn(const ['excluir', 'alergia'])))
        .get();
    if (prefs.isEmpty) return null;
    final itens = [casavelDe(a)];
    if (a.origem == 'receita' && a.origemId != null) {
      final r = await completa(a.origemId!);
      if (r != null) itens.addAll(r.dados.itens);
    }
    Preferencia? achada;
    for (final p in prefs) {
      if (!itens.any((i) => casa(prefDe(p), i))) continue;
      if (p.tipo == 'alergia') return p;
      achada ??= p;
    }
    return achada;
  }

  /// Quantas receitas e alimentos cada preferência alcança (doc 03, fluxo 6).
  Future<Map<String, ({int receitas, int alimentos})>> alcances(List<Preferencia> prefs) async {
    if (prefs.isEmpty) return const {};
    final receitas = [for (final r in await _completas(null)) r.dados.itens];
    final alimentos = [
      for (final a in await (db.select(db.alimentos)..where((a) => a.excluidoEm.isNull())).get()) casavelDe(a)
    ];
    return {
      for (final p in prefs)
        p.id: (
          receitas: receitas.where((itens) => itens.any((i) => casa(prefDe(p), i))).length,
          alimentos: alimentos.where((a) => casa(prefDe(p), a)).length,
        ),
    };
  }

  // -------------------------------------------------------------------- receitas

  Future<ReceitaCompleta?> completa(String id) async => (await _completas(null, ids: [id])).firstOrNull;

  /// Receitas visíveis (de um tipo de refeição, se [tipo]) com ingredientes.
  // shortcut: carrega tudo na memória (~700 receitas, ~5 mil ingredientes) e
  // filtra em Dart; mover o filtro para SQL se ficar lento no aparelho.
  Future<List<ReceitaCompleta>> _completas(String? tipo, {List<String>? ids}) async {
    final q = db.select(db.receitas)..where((r) => r.excluidoEm.isNull());
    if (tipo != null) q.where((r) => r.tiposRefeicao.like('%$tipo%'));
    if (ids != null) q.where((r) => r.id.isIn(ids));
    final receitas = await q.get();
    final porId = {for (final r in receitas) r.id: <(IngredienteReceita, Alimento?)>[]};
    final ing = db.select(db.ingredientesReceita).join([
      leftOuterJoin(db.alimentos, db.alimentos.id.equalsExp(db.ingredientesReceita.alimentoId)),
    ])
      ..where(db.ingredientesReceita.excluidoEm.isNull())
      ..orderBy([OrderingTerm.asc(db.ingredientesReceita.ordem)]);
    if (ids != null || tipo != null) ing.where(db.ingredientesReceita.receitaId.isIn(porId.keys));
    for (final l in await ing.get()) {
      final i = l.readTable(db.ingredientesReceita);
      porId[i.receitaId]?.add((i, l.readTableOrNull(db.alimentos)));
    }
    return [for (final r in receitas) ReceitaCompleta(r, porId[r.id]!)];
  }

  /// Cartas do tipo de refeição na ordem do doc 08.
  Future<(ResultadoCartas, Map<String, ReceitaCompleta>)> cartas({
    required String tipo,
    required String hoje,
    required Macros alvo,
  }) async {
    final receitas = (await _completas(tipo))
        .where((r) => listaDe(r.receita.tiposRefeicao).contains(tipo))
        .toList();
    final avaliacoes = await (db.select(db.avaliacoesReceita)..where((a) => a.excluidoEm.isNull())).get();
    final historico = <String, HistoricoReceita>{};
    final aceitas60 = <String>{};
    for (final r in receitas) {
      final minhas = avaliacoes.where((a) => a.receitaId == r.receita.id);
      historico[r.receita.id] = HistoricoReceita(
        recusas: [for (final a in minhas) if (a.acao == 'agora_nao' && a.tipoRefeicao == tipo) a.dataLocal],
        aceites: [for (final a in minhas) if (a.acao == 'quero') a.dataLocal],
        ultimaAcao: minhas.map((a) => a.instante).fold<DateTime?>(null, (m, i) => m == null || i.isAfter(m) ? i : m),
      );
    }
    for (final a in avaliacoes) {
      if (a.acao == 'quero' && diasEntre(a.dataLocal, hoje) < 60) aceitas60.add(a.receitaId);
    }
    final implicitos = <String>{
      for (final i in await (db.select(db.ingredientesReceita)
            ..where((i) => i.receitaId.isIn(aceitas60) & i.alimentoId.isNotNull()))
          .get())
        i.alimentoId!,
    };
    final r = montarCartas(
      receitas: [for (final c in receitas) c.dados],
      prefs: await _prefs(),
      historico: historico,
      alvo: alvo,
      hoje: hoje,
      gostosImplicitos: implicitos,
    );
    return (r, {for (final c in receitas) c.receita.id: c});
  }

  /// Grava "quero", "agora_nao" ou "registrada". Devolve o id, para o "Desfazer".
  Future<String> avaliar(String receitaId, String tipo, String acao, {DateTime? agora}) async {
    if (!const ['quero', 'agora_nao', 'registrada'].contains(acao)) throw ArgumentError('Ação inválida.');
    final quando = (agora ?? DateTime.now()).toUtc();
    final id = novoId();
    await db.into(db.avaliacoesReceita).insert(AvaliacoesReceitaCompanion.insert(
          id: id,
          criadoEm: quando,
          atualizadoEm: quando,
          receitaId: receitaId,
          tipoRefeicao: tipo,
          acao: acao,
          instante: quando,
          dataLocal: dataLocal(agora ?? DateTime.now()),
        ));
    return id;
  }

  Future<void> desfazerAvaliacao(String id) => _marcar(db.avaliacoesReceita, id, DateTime.now().toUtc());

  Future<void> definirNuncaMostrar(String receitaId, bool valor) =>
      (db.update(db.receitas)..where((r) => r.id.equals(receitaId))).write(ReceitasCompanion(
        nuncaMostrar: Value(valor),
        atualizadoEm: Value(DateTime.now().toUtc()),
      ));

  Stream<List<Receita>> observarNuncaMostrar() => (db.select(db.receitas)
        ..where((r) => r.nuncaMostrar & r.excluidoEm.isNull())
        ..orderBy([(r) => OrderingTerm.asc(r.nome)]))
      .watch();

  /// "Escolhidas de hoje": aceitas hoje para o tipo e ainda não registradas.
  Stream<List<Receita>> observarEscolhidas(String tipo, String hoje) {
    final q = db.select(db.avaliacoesReceita).join([
      innerJoin(db.receitas, db.receitas.id.equalsExp(db.avaliacoesReceita.receitaId)),
    ])
      ..where(db.avaliacoesReceita.excluidoEm.isNull() &
          db.avaliacoesReceita.tipoRefeicao.equals(tipo) &
          db.avaliacoesReceita.dataLocal.equals(hoje))
      ..orderBy([OrderingTerm.asc(db.avaliacoesReceita.instante)]);
    return q.watch().map((linhas) {
      final quero = <String, Receita>{};
      for (final l in linhas) {
        final a = l.readTable(db.avaliacoesReceita);
        if (a.acao == 'quero') quero[a.receitaId] = l.readTable(db.receitas);
        if (a.acao == 'registrada') quero.remove(a.receitaId);
      }
      return quero.values.toList();
    });
  }

  /// Lança a receita no diário com [quantidade] porções (ou gramas, receita
  /// do afrodite), pela mesma regra de qualquer alimento (doc 07). A receita
  /// vira um alimento `receita:<id>` com valores por 100 g e a porção dela,
  /// para o registro poder ser editado no Diário. Devolve os ids do registro
  /// e da avaliação, para o "Desfazer".
  Future<(String, String)> registrar(Receita r,
      {required double quantidade, required String tipo, required String dataLocal}) async {
    if (r.kcal == null) throw StateError('Receita sem kcal.');
    return db.transaction(() async {
      final agora = DateTime.now().toUtc();
      final id = 'receita:${r.id}';
      double? por100(double? v) => v == null ? null : v / r.pesoG * 100;
      final alimento = AlimentosCompanion.insert(
        id: id,
        criadoEm: agora,
        atualizadoEm: agora,
        origem: 'receita',
        origemId: Value(r.id),
        nome: r.nome,
        base: '100g',
        kcal: Value(por100(r.kcal)),
        proteinaG: Value(por100(r.proteinaG)),
        carboidratoG: Value(por100(r.carboidratoG)),
        gorduraG: Value(por100(r.gorduraG)),
        termosBusca: Value(termosDeBusca(r.nome, null)),
      );
      await db.into(db.alimentos).insert(alimento,
          onConflict: DoUpdate((_) => alimento.copyWith(criadoEm: const Value.absent(), favorito: const Value.absent())));
      final porcao = PorcoesCompanion.insert(
          id: '$id:porcao', criadoEm: agora, atualizadoEm: agora, alimentoId: id, nome: 'porção', gramas: r.pesoG / r.porcoes);
      await db.into(db.porcoes).insert(porcao, onConflict: DoUpdate((_) => porcao.copyWith(criadoEm: const Value.absent())));

      final a = await (db.select(db.alimentos)..where((a) => a.id.equals(id))).getSingle();
      final p = await (db.select(db.porcoes)..where((p) => p.id.equals('$id:porcao'))).getSingle();
      final registro = await Diario(db).registrar(
        dataLocal: dataLocal,
        tipo: tipo,
        alimento: a,
        quantidade: quantidade,
        porcao: r.origem == 'afrodite' ? null : p,
      );
      return (registro, await avaliar(r.id, tipo, 'registrada'));
    });
  }

  // ------------------------------------------------------- receitas do usuário

  Stream<List<Receita>> observarMinhas() => (db.select(db.receitas)
        ..where((r) => r.origem.equals('usuario') & r.excluidoEm.isNull())
        ..orderBy([(r) => OrderingTerm.asc(r.nome)]))
      .watch();

  /// Cria ou substitui a receita do usuário. Totais pela fórmula do doc 07:
  /// `Σ valor_por_100 × gramas ÷ 100`; ingrediente sem kcal deixa a receita
  /// sem kcal (fica fora das cartas). Peso: o final informado ou a soma.
  Future<String> salvarReceita({
    String? id,
    required String nome,
    required List<String> tipos,
    required double porcoes,
    double? pesoFinalG,
    String? modoPreparo,
    required List<(Alimento, double)> ingredientes,
  }) async {
    nome = nome.trim();
    if (nome.isEmpty) throw ArgumentError('Informe o nome.');
    if (ingredientes.isEmpty) throw ArgumentError('Inclua ao menos um ingrediente.');
    if (porcoes.isNaN || porcoes <= 0 || porcoes > 100) throw ArgumentError('Porções de 0 a 100.');
    if (ingredientes.any((i) => i.$2.isNaN || i.$2 <= 0 || i.$2 > Diario.limiteGramas)) {
      throw ArgumentError('Gramas de cada ingrediente entre 0 e 10 kg.');
    }
    if (pesoFinalG != null && (pesoFinalG.isNaN || pesoFinalG <= 0 || pesoFinalG > 50000)) {
      throw ArgumentError('Peso final entre 0 e 50 kg.');
    }
    final soma = ingredientes.fold(0.0, (s, i) => s + i.$2);
    double? total(double? Function(Alimento) v) {
      var t = 0.0;
      for (final (a, g) in ingredientes) {
        final x = v(a);
        if (x == null) return null;
        t += x * g / 100;
      }
      return t;
    }

    final agora = DateTime.now().toUtc();
    final rid = id ?? novoId();
    await db.transaction(() async {
      final linha = ReceitasCompanion.insert(
        id: rid,
        criadoEm: agora,
        atualizadoEm: agora,
        origem: 'usuario',
        nome: nome,
        tiposRefeicao: Value(tipos.where(tiposRefeicao.contains).join(',')),
        porcoes: Value(porcoes),
        pesoG: pesoFinalG ?? soma,
        kcal: Value(total((a) => a.kcal)),
        proteinaG: Value(total((a) => a.proteinaG)),
        carboidratoG: Value(total((a) => a.carboidratoG)),
        gorduraG: Value(total((a) => a.gorduraG)),
        modoPreparo: Value(modoPreparo?.trim()),
      );
      await db.into(db.receitas).insert(linha,
          onConflict: DoUpdate((_) => linha.copyWith(criadoEm: const Value.absent(), nuncaMostrar: const Value.absent())));
      await (db.delete(db.ingredientesReceita)..where((i) => i.receitaId.equals(rid))).go();
      await db.batch((b) => b.insertAll(db.ingredientesReceita, [
            for (var n = 0; n < ingredientes.length; n++)
              IngredientesReceitaCompanion.insert(
                id: novoId(),
                criadoEm: agora,
                atualizadoEm: agora,
                receitaId: rid,
                alimentoId: Value(ingredientes[n].$1.id),
                descricao: ingredientes[n].$1.nome,
                gramas: ingredientes[n].$2,
                ordem: n,
              ),
          ]));
    });
    return rid;
  }

  Future<void> excluirReceita(String id) => _marcar(db.receitas, id, DateTime.now().toUtc());
  Future<void> restaurarReceita(String id) => _marcar(db.receitas, id, null);

  // ------------------------------------------------- sugestões para fechar o dia

  /// Candidatos do doc 08: favoritos, alimentos marcados como gosto e
  /// registrados nos últimos 30 dias; com menos de 10, completa com os grupos
  /// marcados como gosto.
  Future<List<SugestaoAlimento>> sugestoesParaFecharODia({
    required Meta meta,
    required Macros consumido,
    required String hoje,
  }) async {
    final prefs = await _prefs();
    final inicio = DateTime.parse('${hoje}T00:00:00Z').subtract(const Duration(days: 29));
    final desde = inicio.toIso8601String().substring(0, 10);
    final dias = <String, Set<String>>{};
    final regs = db.select(db.registrosAlimento).join([
      innerJoin(db.refeicoes, db.refeicoes.id.equalsExp(db.registrosAlimento.refeicaoId)),
    ])
      ..where(db.registrosAlimento.excluidoEm.isNull() &
          db.refeicoes.excluidoEm.isNull() &
          db.registrosAlimento.alimentoId.isNotNull() &
          db.refeicoes.dataLocal.isBiggerOrEqualValue(desde) &
          db.refeicoes.dataLocal.isSmallerOrEqualValue(hoje));
    for (final l in await regs.get()) {
      dias.putIfAbsent(l.readTable(db.registrosAlimento).alimentoId!, () => {}).add(l.readTable(db.refeicoes).dataLocal);
    }
    final gostoIds = [for (final p in prefs) if (p.tipo == 'gosto' && p.alvoTipo == 'alimento') p.alvo];
    final alimentos = await (db.select(db.alimentos)
          ..where((a) => a.excluidoEm.isNull() & (a.favorito | a.id.isIn([...dias.keys, ...gostoIds]))))
        .get();
    final gruposGosto = [for (final p in prefs) if (p.tipo == 'gosto' && p.alvoTipo == 'grupo') p.alvo];
    if (alimentos.length < 10 && gruposGosto.isNotEmpty) {
      final ja = alimentos.map((a) => a.id).toSet();
      alimentos.addAll((await (db.select(db.alimentos)
                ..where((a) => a.excluidoEm.isNull() & a.grupo.isIn(gruposGosto))
                ..limit(50))
              .get())
          .where((a) => !ja.contains(a.id)));
    }
    final porcoes = <String, List<PorcaoDados>>{};
    for (final p in await (db.select(db.porcoes)
          ..where((p) => p.excluidoEm.isNull() & p.alimentoId.isIn([for (final a in alimentos) a.id])))
        .get()) {
      porcoes.putIfAbsent(p.alimentoId, () => []).add((id: p.id, nome: p.nome, gramas: p.gramas));
    }
    return sugerirAlimentos(
      meta: meta,
      consumido: consumido,
      prefs: prefs,
      candidatos: [
        for (final a in alimentos)
          AlimentoDados(
            id: a.id,
            nome: a.nome,
            nomeCurto: a.nomeCurto,
            porcoes: porcoes[a.id] ?? const [],
            grupo: a.grupo,
            favorito: a.favorito,
            diasComRegistro: dias[a.id]?.length ?? 0,
            por100: snapshotPor100(Macros(
                    kcal: a.kcal, proteinaG: a.proteinaG, carboidratoG: a.carboidratoG, gorduraG: a.gorduraG))
                .por100,
          ),
      ],
    );
  }
}
