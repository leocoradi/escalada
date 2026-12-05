import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart' hide isNull;
import 'package:drift/native.dart';
import 'package:escalada/backup/backup.dart';
import 'package:escalada/dados/banco.dart';
import 'package:escalada/dados/catalogo.dart';
import 'package:escalada/dados/treinos.dart';
import 'package:escalada/dominio/treino.dart' show atividadesPadrao;
import 'package:flutter_test/flutter_test.dart';

/// Trecho no formato de dados/exercicios.json.
String catalogo({String equipamento = 'barra'}) => jsonEncode({
      'versao_catalogo': 'teste',
      'exercicios': [
        {
          'origem_id': 'Barbell_Squat', 'nome_original': 'Barbell Squat', 'tipo': 'forca',
          'equipamento': equipamento, 'musculos_primarios': ['quadríceps'],
          'musculos_secundarios': ['glúteos'], 'instrucoes': ['Desça.', 'Suba.'],
        },
        {
          'origem_id': 'Pushups', 'nome_original': 'Pushups', 'tipo': 'forca',
          'equipamento': 'peso corporal', 'musculos_primarios': ['peitoral'],
          'musculos_secundarios': [], 'instrucoes': [],
        },
      ],
    });

void main() {
  late Banco db;
  late Treinos t;

  setUp(() async {
    db = Banco(NativeDatabase.memory());
    t = Treinos(db);
    await Catalogo(db).importarExercicios(catalogo());
  });
  tearDown(() => db.close());

  test('busca por nome, músculo e equipamento; renomear e ocultar sobrevivem à reimportação',
      () async {
    expect((await t.buscar('squat')).single.id, 'fed:Barbell_Squat');
    expect((await t.buscar('quadriceps')).single.id, 'fed:Barbell_Squat');
    expect((await t.buscar('', musculo: 'peitoral')).single.id, 'fed:Pushups');
    expect((await t.buscar('', equipamento: 'barra')).single.id, 'fed:Barbell_Squat');

    final agach = (await t.exercicio('fed:Barbell_Squat'))!;
    await t.ajustarExercicio(agach, nome: 'Agachamento livre', descansoS: 180);
    expect((await t.buscar('agachamento')).single.nome, 'Agachamento livre');
    expect((await t.buscar('squat')).single.nome, 'Agachamento livre'); // nome original continua
    await t.ajustarExercicio((await t.exercicio('fed:Pushups'))!, oculto: true);
    expect(await t.buscar('pushups'), isEmpty);

    await Catalogo(db).importarExercicios(catalogo(equipamento: 'barra W'));
    final depois = (await t.exercicio('fed:Barbell_Squat'))!;
    expect(depois.nome, 'Agachamento livre');
    expect(depois.descansoS, 180);
    expect(depois.equipamento, 'barra W');
    expect((await t.exercicio('fed:Pushups'))!.oculto, isTrue);
  });

  test('nome em português: mostra, busca por sinônimo e inglês, renomeado sobrevive', () async {
    // setUp importou sem tradução: os nomes estão em inglês, como num banco antigo.
    await t.ajustarExercicio((await t.exercicio('fed:Pushups'))!, nome: 'Apoio do quartel');
    const pt = '{"nomes": {"Barbell_Squat": ["Agachamento livre com barra", "agachamento"],'
        ' "Pushups": ["Flexão de braço", "apoio"]}}';
    await Catalogo(db).importarExercicios(catalogo(), pt);
    final agach = (await t.exercicio('fed:Barbell_Squat'))!;
    expect((agach.nome, agach.nomeOriginal), ('Agachamento livre com barra', 'Agachamento livre com barra'));
    expect((await t.buscar('agachamento')).single.id, agach.id);
    expect((await t.buscar('squat')).single.id, agach.id);
    expect((await t.exercicio('fed:Pushups'))!.nome, 'Apoio do quartel');

    // Reimportar de novo não troca o nome já em português nem o do usuário.
    await Catalogo(db).importarExercicios(catalogo(equipamento: 'barra W'), pt);
    expect((await t.exercicio('fed:Barbell_Squat'))!.nome, 'Agachamento livre com barra');
    expect((await t.exercicio('fed:Pushups'))!.nome, 'Apoio do quartel');
  });

  test('dados/exercicios_pt.json: ids existem, nomes únicos e "supino" acha o supino', () async {
    final fed = jsonDecode(File('dados/exercicios.json').readAsStringSync()) as Map<String, Object?>;
    final ptJson = File('dados/exercicios_pt.json').readAsStringSync();
    final nomes = (jsonDecode(ptJson) as Map<String, Object?>)['nomes'] as Map<String, Object?>;
    final ids = {for (final e in (fed['exercicios'] as List).cast<Map<String, Object?>>()) e['origem_id']};
    expect(nomes.keys.where((k) => !ids.contains(k)), isEmpty);
    final primeiros = [for (final v in nomes.values) (v as List).first as String];
    expect(primeiros.toSet(), hasLength(primeiros.length));

    final real = Banco(NativeDatabase.memory());
    addTearDown(real.close);
    await Catalogo(real).importarExercicios(File('dados/exercicios.json').readAsStringSync(), ptJson);
    final supino = (await Treinos(real).buscar('supino')).map((e) => e.nome);
    expect(supino, contains('Supino reto com barra'));
    expect(supino.every((n) => n.startsWith('Supino')), isTrue);
    expect((await Treinos(real).buscar('puxada')).first.nome, startsWith('Puxada'));
  });

  test('modelo gera as séries planejadas com a carga da última execução', () async {
    final id = await t.salvarModelo(nome: 'Treino A', itens: [
      (exercicioId: 'fed:Barbell_Squat', series: 3, reps: 8, carga: null),
      (exercicioId: 'fed:Pushups', series: 2, reps: 15, carga: null),
    ]);
    final modelo = (await t.observarModelos().first).single;
    expect(modelo.id, id);

    // Primeira sessão: sem histórico, carga vazia.
    var sessao = await t.iniciar(modelo: modelo, agora: DateTime(2026, 12, 1, 18));
    var ex = await t.observarSessao(sessao).first;
    expect(ex.map((e) => e.series.length), [3, 2]);
    expect(ex.first.series.first.cargaKg, isNull);
    for (final s in ex.first.series) {
      await t.atualizarSerie(s, carga: 60, concluida: true);
    }
    expect(() => t.iniciar(), throwsStateError); // só uma em andamento
    var resumo = await t.finalizar(sessao);
    expect(resumo.volume, 1440);
    expect(resumo.recordes, isEmpty);

    // Segunda: carga vem da última vez; aumentar bate recorde.
    sessao = await t.iniciar(modelo: modelo, agora: DateTime(2026, 12, 3, 18));
    ex = await t.observarSessao(sessao).first;
    expect(ex.first.series.map((s) => s.cargaKg), [60, 60, 60]);
    expect(ex.first.series.first.concluida, isFalse);
    expect((await t.ultimaExecucao('fed:Barbell_Squat')).length, 3);
    await t.atualizarSerie(ex.first.series.first, carga: 62.5, concluida: true);
    resumo = await t.finalizar(sessao);
    expect(resumo.recordes['Barbell Squat'], contains('1RM estimado'));
    expect((await t.observarHistorico().first).map((h) => h.sessao.dataLocal),
        ['2026-12-03', '2026-12-01']);
  });

  test('nova série copia a anterior do exercício e fica junto do grupo', () async {
    final sessao = await t.iniciar();
    await t.adicionarSerie(sessao, 'fed:Barbell_Squat');
    await t.adicionarSerie(sessao, 'fed:Pushups');
    var ex = await t.observarSessao(sessao).first;
    await t.atualizarSerie(ex.first.series.single, carga: 80, reps: 5);
    await t.adicionarSerie(sessao, 'fed:Barbell_Squat');
    ex = await t.observarSessao(sessao).first;
    expect(ex.map((e) => e.exercicio.id), ['fed:Barbell_Squat', 'fed:Pushups']);
    expect(ex.first.series.map((s) => (s.cargaKg, s.repeticoes)), [(80, 5), (80, 5)]);

    final id = ex.first.series.last.id;
    await t.excluirSeries([id]);
    expect((await t.observarSessao(sessao).first).first.series, hasLength(1));
    await t.restaurarSeries([id]);
    expect(() => t.atualizarSerie(ex.first.series.first, reps: 101), throwsArgumentError);

    await t.descartar(sessao);
    expect(await t.observarAberta().first, isNull);
    expect(await t.observarHistorico().first, isEmpty);
  });

  test('cardio: duração e distância, cópia para a série nova, resumo e validação', () async {
    final esteira = await t.criarExercicio(nome: 'Esteira', tipo: 'cardio');
    final sessao = await t.iniciar();
    await t.adicionarSerie(sessao, esteira.id);
    var serie = (await t.observarSessao(sessao).first).single.series.single;
    await t.atualizarSerie(serie, duracaoS: 1800, distanciaM: 4200);
    serie = (await t.observarSessao(sessao).first).single.series.single;
    await t.atualizarSerie(serie, concluida: true);
    await t.adicionarSerie(sessao, esteira.id);
    final series = (await t.observarSessao(sessao).first).single.series;
    expect(series.map((s) => (s.duracaoS, s.distanciaM, s.cargaKg)), [(1800, 4200, null), (1800, 4200, null)]);

    // 0 apaga só o campo pedido.
    await t.atualizarSerie(series.last, distanciaM: 0);
    expect((await t.observarSessao(sessao).first).single.series.last.distanciaM, isNull);
    expect(() => t.atualizarSerie(series.last, duracaoS: 25 * 3600), throwsArgumentError);

    final r = await t.finalizar(sessao);
    expect((r.volume, r.cardio), (0, '30 min · 4,2 km'));
    final h = (await t.observarHistorico().first).single;
    expect((h.seriesFeitas, h.cardio), (1, '30 min · 4,2 km'));

    // A primeira série da próxima sessão vem da última execução.
    final outra = await t.iniciar();
    await t.adicionarSerie(outra, esteira.id);
    expect((await t.observarSessao(outra).first).single.series.single.duracaoS, 1800);
  });

  test('atividades do app: busca por tipo, renomear e ocultar sobrevivem à reimportação', () async {
    await Catalogo(db).importarAtividades();
    final todas = await t.buscar('', tipo: 'atividade');
    expect(todas.length, atividadesPadrao.length);
    expect((await t.buscar('judo', tipo: 'atividade')).single.id, 'atividade:judo');
    expect(await t.buscar('squat', tipo: 'atividade'), isEmpty);
    // A busca geral do treino também acha a atividade.
    expect((await t.buscar('natacao')).single.id, 'atividade:natacao');

    await t.ajustarExercicio((await t.exercicio('atividade:judo'))!, nome: 'Judô Kodokan');
    await t.ajustarExercicio((await t.exercicio('atividade:surfe'))!, oculto: true);
    final propria = await t.criarExercicio(nome: 'Beach tennis', tipo: 'atividade');
    await Catalogo(db).importarAtividades();
    expect((await t.exercicio('atividade:judo'))!.nome, 'Judô Kodokan');
    expect(await t.buscar('surfe', tipo: 'atividade'), isEmpty);
    expect((await t.buscar('beach', tipo: 'atividade')).single.id, propria.id);
  });

  test('registrar atividade por tempo: sessão finalizada, Health Connect e limites', () async {
    await Catalogo(db).importarAtividades();
    final judo = (await t.exercicio('atividade:judo'))!;
    final agora = DateTime.utc(2026, 12, 5, 12);
    final id = await t.registrarAtividade(
        atividade: judo, inicio: DateTime.utc(2026, 12, 5, 9), duracaoS: 3600, agora: agora);
    final h = (await t.observarHistorico().first).single;
    expect((h.sessao.id, h.sessao.nome, h.sessao.fim), (id, 'Judô', DateTime.utc(2026, 12, 5, 10)));
    expect((h.temForca, h.cardio), (false, '1 h'));
    expect(h.series.single.concluida, isTrue);
    expect((await db.select(db.vinculosHc).getSingle()).estado, 'pendente');
    // Não abre treino em andamento: dá para iniciar um agora.
    expect(await t.observarAberta().first, isNull);

    Future<String> registrar(DateTime inicio, int s, {double? m}) =>
        t.registrarAtividade(atividade: judo, inicio: inicio, duracaoS: s, distanciaM: m, agora: agora);
    expect(() => registrar(DateTime.utc(2026, 12, 5, 11, 30), 3600), throwsArgumentError); // termina no futuro
    expect(() => registrar(DateTime.utc(2026, 12, 5, 9), 0), throwsArgumentError);
    expect(() => registrar(DateTime.utc(2026, 12, 3), 25 * 3600), throwsArgumentError);
    expect(() => registrar(DateTime.utc(2026, 12, 5, 9), 600, m: -1), throwsArgumentError);
    // Distância 0 vira nula; termina exatamente agora é aceito.
    await registrar(DateTime.utc(2026, 12, 5, 11), 3600, m: 0);
    expect((await t.observarHistorico().first).first.series.single.distanciaM, isNull);
  });

  test('excluir e restaurar sessão do histórico avisa o Health Connect', () async {
    await Catalogo(db).importarAtividades();
    await t.registrarAtividade(
        atividade: (await t.exercicio('atividade:tenis'))!,
        inicio: DateTime.now().subtract(const Duration(hours: 2)),
        duracaoS: 3600);
    final s = (await t.observarHistorico().first).single.sessao;
    await (db.update(db.vinculosHc)).write(const VinculosHcCompanion(estado: Value('enviado')));

    await t.excluirSessao(s);
    expect(await t.observarHistorico().first, isEmpty);
    expect((await db.select(db.vinculosHc).getSingle()).estado, 'pendente');

    await (db.update(db.vinculosHc)).write(const VinculosHcCompanion(estado: Value('enviado')));
    await t.excluirSessao(s, restaurar: true);
    final volta = (await t.observarHistorico().first).single.sessao;
    expect(volta.versao, s.versao + 2);
    expect((await db.select(db.vinculosHc).getSingle()).estado, 'pendente');
  });

  test('exercício próprio e modelo inválido', () async {
    final e = await t.criarExercicio(nome: 'Remada no banco', tipo: 'forca', musculos: ['dorsais']);
    expect((await t.buscar('remada')).first.id, e.id);
    expect(() => t.salvarModelo(nome: 'Vazio', itens: const []), throwsArgumentError);
    expect(() => t.criarExercicio(nome: ' ', tipo: 'forca'), throwsArgumentError);
  });

  test('backup leva treino, exercícios próprios e ajustes do catálogo', () async {
    final proprio = await t.criarExercicio(nome: 'Remada no banco', tipo: 'forca');
    await t.ajustarExercicio((await t.exercicio('fed:Barbell_Squat'))!, nome: 'Agachamento');
    await t.salvarModelo(nome: 'A', itens: [(exercicioId: proprio.id, series: 2, reps: 10, carga: 30)]);
    final modelo = (await t.observarModelos().first).single;
    final sessao = await t.iniciar(modelo: modelo);
    await t.finalizar(sessao);

    final backup = Backup(db);
    const senha = 'senha-de-teste-longa';
    final resumo = await backup.abrir(await backup.exportar(senha), senha);
    expect(resumo.treinos, 1);

    await t.ajustarExercicio((await t.exercicio('fed:Pushups'))!, oculto: true); // some
    await t.descartar(sessao);
    await backup.restaurar(resumo, senha, Directory.systemTemp.createTempSync());

    expect((await t.exercicio('fed:Barbell_Squat'))!.nome, 'Agachamento');
    expect((await t.exercicio('fed:Pushups'))!.oculto, isFalse);
    final h = await t.observarHistorico().first;
    expect(h.single.series.map((s) => s.cargaKg), [30, 30]);
    expect((await t.itensDo(modelo.id)).single.$2.nome, 'Remada no banco');
  }, timeout: const Timeout(Duration(minutes: 2)));
}
