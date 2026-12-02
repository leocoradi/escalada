// Gera as capturas de tela do README em docs/capturas/ com dados de exemplo.
// Fica fora de test/ para não rodar no `flutter test` do workflow: a
// rasterização de fontes muda entre versões do Flutter e o PNG não é
// critério de aceite. Rodar de novo quando uma tela mudar:
//
//   flutter test tool/capturas --update-goldens
//
// shortcut: o Health Connect não existe no teste; a aba Progresso aparece
// com ele "indisponível". Para mostrar o estado conectado, só no aparelho.

import 'dart:convert';
import 'dart:io';

import 'package:drift/native.dart';
import 'package:escalada/dados/banco.dart';
import 'package:escalada/dados/catalogo.dart';
import 'package:escalada/dados/diario.dart';
import 'package:escalada/dados/habitos.dart';
import 'package:escalada/dados/metas.dart';
import 'package:escalada/dados/alimentos.dart';
import 'package:escalada/dados/medidas.dart';
import 'package:escalada/dados/treinos.dart';
import 'package:escalada/dominio/calculo_meta.dart';
import 'package:escalada/dominio/nutricao.dart';
import 'package:escalada/telas/diario_tela.dart';
import 'package:escalada/telas/inicio_tela.dart';
import 'package:escalada/telas/meta_tela.dart';
import 'package:escalada/telas/treino_tela.dart';
import 'package:escalada/tema.dart';
import 'package:escalada/util/ids.dart';
import 'package:flutter/services.dart' show FontLoader, rootBundle;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// Tela de 412 × 915 dp, a de um Android médio, gravada com 2 px por dp.
const _tela = Size(412, 915);
const _densidade = 2.0;

Future<void> _carregarFontes() async {
  final manifesto = jsonDecode(await rootBundle.loadString('FontManifest.json')) as List;
  for (final f in manifesto.cast<Map<String, Object?>>()) {
    final loader = FontLoader(f['family'] as String);
    for (final a in (f['fonts'] as List).cast<Map<String, Object?>>()) {
      loader.addFont(rootBundle.load(a['asset'] as String));
    }
    await loader.load();
  }
}

/// Dados de um dia comum: meta calculada, três refeições, pesos de um mês,
/// dois treinos do modelo A e cinco hábitos com registros de hoje.
Future<void> _semear(Banco db, DateTime hoje) async {
  await Catalogo(db).garantir((caminho) => File(caminho).readAsString());

  final pesos = RepositorioMedidas(db);
  for (final (dias, kg) in [(28, 82.4), (21, 81.9), (14, 81.6), (7, 81.0), (1, 80.7)]) {
    await pesos.registrar(kg, hoje.subtract(Duration(days: dias)).add(const Duration(hours: 7)));
  }

  final metas = RepositorioMetas(db);
  final perfil = Perfil(
      sexo: Sexo.masculino,
      nascimento: '1992-05-14',
      alturaCm: 178,
      atividade: Atividade.ativa,
      objetivo: Objetivo.perder);
  await metas.gravarPerfil(perfil);
  final calculo = calcularMeta(perfil, 80.7, hoje);
  await metas.definir(Meta(
      vigenteDesde: dataLocal(hoje.subtract(const Duration(days: 30))),
      kcal: calculo.meta.kcal,
      proteinaG: calculo.meta.proteinaG,
      carboidratoG: calculo.meta.carboidratoG,
      gorduraG: calculo.meta.gorduraG));

  final alimentos = RepositorioAlimentos(db);
  final diario = Diario(db);
  final dia = dataLocal(hoje);
  for (final (tipo, id, g) in [
    ('cafe', 'taco:53', 50.0),
    ('cafe', 'taco:488', 100.0),
    ('cafe', 'taco:471', 150.0),
    ('almoco', 'taco:3', 150.0),
    ('almoco', 'taco:561', 140.0),
    ('almoco', 'taco:410', 120.0),
    ('almoco', 'taco:100', 60.0),
    ('lanche', 'taco:448', 170.0),
    ('lanche', 'taco:182', 80.0),
    ('lanche', 'taco:7', 30.0),
  ]) {
    await diario.registrar(
        dataLocal: dia, tipo: tipo, alimento: (await alimentos.porId(id))!, quantidade: g);
  }
  await alimentos.definirFavorito((await alimentos.porId('taco:410'))!, true);

  final treinos = Treinos(db);
  for (final (id, nome) in [
    ('fed:Barbell_Squat', 'Agachamento livre'),
    ('fed:Barbell_Bench_Press_-_Medium_Grip', 'Supino reto'),
    ('fed:Bent_Over_Barbell_Row', 'Remada curvada'),
    ('fed:Standing_Military_Press', 'Desenvolvimento em pé'),
    ('fed:Barbell_Deadlift', 'Levantamento terra'),
    ('fed:Pullups', 'Barra fixa'),
  ]) {
    await treinos.ajustarExercicio((await treinos.exercicio(id))!, nome: nome);
  }
  final a = await treinos.salvarModelo(nome: 'Treino A', itens: [
    (exercicioId: 'fed:Barbell_Squat', series: 3, reps: 8, carga: null),
    (exercicioId: 'fed:Barbell_Bench_Press_-_Medium_Grip', series: 3, reps: 8, carga: null),
    (exercicioId: 'fed:Bent_Over_Barbell_Row', series: 3, reps: 10, carga: null),
  ]);
  await treinos.salvarModelo(nome: 'Treino B', itens: [
    (exercicioId: 'fed:Barbell_Deadlift', series: 3, reps: 5, carga: null),
    (exercicioId: 'fed:Standing_Military_Press', series: 3, reps: 8, carga: null),
    (exercicioId: 'fed:Pullups', series: 3, reps: 8, carga: null),
  ]);
  final modeloA = (await treinos.observarModelos().first).firstWhere((m) => m.id == a);
  for (final (dias, extra) in [(5, 0.0), (2, 2.5)]) {
    final s = await treinos.iniciar(
        modelo: modeloA, agora: hoje.subtract(Duration(days: dias)).add(const Duration(hours: 18)));
    for (final e in await treinos.observarSessao(s).first) {
      final base = switch (e.exercicio.id) {
        'fed:Barbell_Squat' => 80.0,
        'fed:Barbell_Bench_Press_-_Medium_Grip' => 60.0,
        _ => 50.0,
      };
      for (final serie in e.series) {
        await treinos.atualizarSerie(serie,
            carga: base + extra, reps: serie.repeticoes ?? 8, concluida: true);
      }
    }
    await treinos.finalizar(s);
  }

  final habitos = RepositorioHabitos(db);
  final agua = await habitos.salvar(nome: 'Água', tipo: 'quantidade', unidade: 'ml', meta: 2500, modelo: 'agua', icone: 'agua');
  final leitura = await habitos.salvar(nome: 'Ler 20 páginas', tipo: 'sim_nao', icone: 'livro');
  final alongar = await habitos.salvar(nome: 'Alongamento', tipo: 'duracao', meta: 10, icone: 'yoga');
  await habitos.salvar(
      nome: 'Dieta registrada', tipo: 'sim_nao', fonte: 'automatico', modelo: 'dieta_registrada', icone: 'dieta');
  await habitos.salvar(
      nome: 'Treino', tipo: 'sim_nao', fonte: 'automatico', modelo: 'treino', icone: 'treino',
      frequencia: 'vezes_semana', vezesSemana: 3);
  // Só hoje: o hábito conta a partir do dia em que foi criado.
  Future<Habito> habito(String id) =>
      (db.select(db.habitos)..where((h) => h.id.equals(id))).getSingle();
  await habitos.registrar(await habito(agua), dataLocal: dia, valor: 1500);
  await habitos.marcar(await habito(leitura), dia, true);
  await habitos.registrar(await habito(alongar), dataLocal: dia, valor: 12);
}

void main() {
  late Banco db;
  final hoje = DateUtils.dateOnly(DateTime.now());

  setUpAll(_carregarFontes);

  Future<void> abrir(WidgetTester tester, Widget Function() tela,
      {bool escuro = true, Future<void> Function()? preparar}) async {
    tester.view
      ..physicalSize = _tela * _densidade
      ..devicePixelRatio = _densidade;
    addTearDown(tester.view.reset);
    // O flutter_test troca sombras por contorno preto; a captura quer a
    // sombra real. `fechar` desfaz antes da checagem do fim do teste.
    debugDisableShadows = false;
    db = Banco(NativeDatabase.memory());
    await tester.runAsync(() async {
      await _semear(db, hoje);
      await preparar?.call();
    });
    await tester.pumpWidget(MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: escuro ? temaEscuro() : temaClaro(),
      locale: const Locale('pt', 'BR'),
      supportedLocales: const [Locale('pt', 'BR')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      home: Builder(builder: (_) => tela()),
    ));
    await assentar(tester);
  }

  Future<void> fechar(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
    await tester.runAsync(db.close);
    debugDisableShadows = true;
  }

  // O aviso de erro do Health Connect (ausente no teste) sai da imagem.
  Future<void> gravar(WidgetTester tester, String nome) async {
    tester.state<ScaffoldMessengerState>(find.byType(ScaffoldMessenger)).removeCurrentSnackBar();
    await tester.pumpAndSettle();
    await expectLater(find.byType(MaterialApp), matchesGoldenFile('../../docs/capturas/$nome.png'));
  }

  Future<void> aba(WidgetTester tester, String nome) async {
    await tester.tap(find.descendant(of: find.byType(NavigationBar), matching: find.text(nome)));
    await assentar(tester);
  }

  Widget principal() => PrincipalTela(db: db);

  testWidgets('início', (tester) async {
    await abrir(tester, principal);
    await gravar(tester, 'inicio');
    await fechar(tester);
  });

  // Lista rolada: os cartões passam por baixo das duas barras de vidro.
  testWidgets('início rolado', (tester) async {
    await abrir(tester, principal);
    await tester.drag(find.byType(ListView).first, const Offset(0, -260));
    await gravar(tester, 'vidro');
    await fechar(tester);
  });

  testWidgets('início no tema claro', (tester) async {
    await abrir(tester, principal, escuro: false);
    await gravar(tester, 'inicio-claro');
    await fechar(tester);
  });

  testWidgets('alimentação', (tester) async {
    await abrir(tester, principal);
    await aba(tester, 'Dieta');
    await gravar(tester, 'alimentacao');
    await fechar(tester);
  });

  // Telas abertas por cima das abas são montadas sozinhas: no app, cada aba
  // do IndexedStack tem um botão flutuante, e o teste acusa heróis repetidos
  // ao abrir outra rota a partir delas.
  testWidgets('busca de alimento', (tester) async {
    await abrir(tester, () => DiarioTela(db: db, dia: ValueNotifier(hoje)));
    await tester.tap(find.text('Adicionar'));
    await assentar(tester);
    await tester.enterText(find.widgetWithText(TextField, 'Buscar alimento'), 'frango');
    await assentar(tester);
    await gravar(tester, 'buscar-alimento');
    await fechar(tester);
  });

  testWidgets('meta calculada', (tester) async {
    await abrir(tester, () => MetaTela(db: db));
    await tester.tap(find.text('Calcular pelos meus dados'));
    await assentar(tester);
    await gravar(tester, 'seus-dados');
    await tester.scrollUntilVisible(find.text('Calcular meta'), 300,
        scrollable: find.ancestor(of: find.text('Objetivo'), matching: find.byType(Scrollable)).first);
    await tester.tap(find.text('Calcular meta'));
    await assentar(tester);
    await gravar(tester, 'meta');
    await fechar(tester);
  });

  testWidgets('receitas', (tester) async {
    await abrir(tester, principal);
    await aba(tester, 'Dieta');
    await tester.tap(find.widgetWithText(Tab, 'Receitas'));
    await assentar(tester);
    await gravar(tester, 'receitas');
    await fechar(tester);
  });

  testWidgets('hábitos', (tester) async {
    await abrir(tester, principal);
    await aba(tester, 'Hábitos');
    await gravar(tester, 'habitos');
    await fechar(tester);
  });

  testWidgets('treino', (tester) async {
    await abrir(tester, principal);
    await aba(tester, 'Treino');
    await gravar(tester, 'treino');
    await fechar(tester);
  });

  testWidgets('sessão de treino', (tester) async {
    late String sessao;
    await abrir(tester, () => SessaoTela(db: db, sessaoId: sessao), preparar: () async {
      final treinos = Treinos(db);
      final a = (await treinos.observarModelos().first).firstWhere((m) => m.nome == 'Treino A');
      sessao = await treinos.iniciar(modelo: a);
      final agach = (await treinos.observarSessao(sessao).first).first;
      for (final serie in agach.series.take(2)) {
        await treinos.atualizarSerie(serie, carga: 85, reps: 8, concluida: true);
      }
    });
    await gravar(tester, 'sessao');
    await fechar(tester);
  });

  testWidgets('progresso', (tester) async {
    await abrir(tester, principal);
    await aba(tester, 'Progresso');
    await gravar(tester, 'progresso');
    await fechar(tester);
  });
}

/// O drift entrega os streams fora da zona falsa do teste: alterna tempo real
/// e quadros até a tela parar de mudar.
Future<void> assentar(WidgetTester tester) async {
  for (var i = 0; i < 4; i++) {
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 60)));
    await tester.pumpAndSettle();
  }
}
