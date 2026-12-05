// Gera as capturas de tela do README em docs/capturas/ com dados de exemplo.
// Fica fora de test/ para não rodar no `flutter test` do workflow: a
// rasterização de fontes muda entre versões do Flutter e o PNG não é
// critério de aceite. Rodar de novo quando uma tela mudar:
//
//   flutter test tool/capturas --update-goldens
//
// shortcut: o Health Connect não existe no teste; a aba Progresso aparece
// com ele "indisponível". Para mostrar o estado conectado, só no aparelho.

import 'package:drift/native.dart';
import 'package:escalada/dados/banco.dart';
import 'package:escalada/dados/treinos.dart';
import 'package:escalada/telas/diario_tela.dart';
import 'package:escalada/telas/inicio_tela.dart';
import 'package:escalada/telas/meta_tela.dart';
import 'package:escalada/telas/treino_tela.dart';
import 'package:escalada/tema.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../test/apoio/exemplo.dart';

/// Tela de 412 × 915 dp, a de um Android médio, gravada com 2 px por dp.
const _tela = Size(412, 915);
const _densidade = 2.0;

void main() {
  late Banco db;
  final hoje = DateUtils.dateOnly(DateTime.now());

  setUpAll(() async {
    await carregarFontes();
    await marmoreDoFundo(); // o fundo já sai com o mármore na primeira imagem
  });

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
      await semear(db, hoje);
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

