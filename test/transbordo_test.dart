import 'package:drift/native.dart';
import 'package:escalada/dados/banco.dart';
import 'package:escalada/dados/treinos.dart';
import 'package:escalada/telas/boas_vindas_tela.dart';
import 'package:escalada/telas/diario_tela.dart';
import 'package:escalada/telas/inicio_tela.dart';
import 'package:escalada/telas/treino_tela.dart';
import 'package:escalada/tema.dart';
import 'package:flutter/rendering.dart' show RenderParagraph;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'apoio/exemplo.dart';

/// Nada transborda nem quebra no meio da palavra na tela estreita comum
/// (360 dp) com a fonte do sistema em 100%, 130%, 150% e 200%, e em 320 dp (tamanho
/// da exibição no máximo), com dados de exemplo e as fontes de verdade (doc 03,
/// acessibilidade 3). Um transbordo do Flutter falha o teste sozinho.
void main() {
  late Banco db;
  final hoje = DateUtils.dateOnly(DateTime.now());
  setUpAll(carregarFontes);

  // Palavra sozinha que ocupa mais de uma linha foi quebrada no meio.
  void semQuebra(WidgetTester tester, Finder onde, String palavra) {
    for (final e in find.descendant(of: onde, matching: find.text(palavra)).evaluate()) {
      final p = e.renderObject! as RenderParagraph;
      expect(p.getMaxIntrinsicWidth(double.infinity), lessThanOrEqualTo(p.size.width + .5), reason: palavra);
    }
  }

  for (final (largura, escala) in [(360.0, 1.0), (360.0, 1.3), (360.0, 1.5), (360.0, 2.0), (320.0, 1.0)]) {
    Future<void> abrir(WidgetTester tester, Widget Function() tela, {Future<void> Function()? preparar}) async {
      tester.view
        ..physicalSize = Size(largura, 800)
        ..devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      db = Banco(NativeDatabase.memory());
      await tester.runAsync(() async {
        await semear(db, hoje);
        await preparar?.call();
      });
      await tester.pumpWidget(MaterialApp(
        theme: temaEscuro(),
        locale: const Locale('pt', 'BR'),
        supportedLocales: const [Locale('pt', 'BR')],
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        builder: (c, filho) =>
            MediaQuery(data: MediaQuery.of(c).copyWith(textScaler: TextScaler.linear(escala)), child: filho!),
        home: Builder(builder: (_) => tela()),
      ));
      await assentar(tester);
    }

    Future<void> fechar(WidgetTester tester) async {
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 1));
      await tester.runAsync(db.close);
    }

    testWidgets('abas, ${largura.toInt()} dp, fonte ${escala * 100}%', (tester) async {
      await abrir(tester, () => PrincipalTela(db: db));
      // Em 360 dp com fonte 100% (o caso comum) os rótulos aparecem.
      if (largura == 360 && escala == 1) {
        expect(tester.widget<NavigationBar>(find.byType(NavigationBar)).labelBehavior,
            NavigationDestinationLabelBehavior.alwaysShow);
      }
      for (final m in ['Calorias', 'Proteína', 'Carboidrato', 'Gordura']) {
        semQuebra(tester, find.byType(InicioTela), m);
      }
      for (final aba in ['Dieta', 'Treino', 'Hábitos', 'Progresso']) {
        await tester.tap(find.descendant(of: find.byType(NavigationBar), matching: find.text(aba)));
        await assentar(tester);
        // Sem espaço, a barra esconde os rótulos (ficam só na dica e no TalkBack).
        if (tester.widget<NavigationBar>(find.byType(NavigationBar)).labelBehavior !=
            NavigationDestinationLabelBehavior.alwaysHide) {
          for (final r in ['Início', 'Dieta', 'Treino', 'Hábitos', 'Progresso']) {
            semQuebra(tester, find.byType(NavigationBar), r);
          }
        }
      }
      await tester.tap(find.descendant(of: find.byType(NavigationBar), matching: find.text('Dieta')));
      await assentar(tester);
      await tester.tap(find.widgetWithText(Tab, 'Receitas'));
      await assentar(tester);
      await fechar(tester);
    });

    testWidgets('boas-vindas, ${largura.toInt()} dp, fonte ${escala * 100}%', (tester) async {
      await abrir(tester, () => BoasVindasTela(db: db, depois: (_) => const SizedBox()));
      await tester.scrollUntilVisible(find.text('Definir a meta'), 200, scrollable: find.byType(Scrollable).last);
      await tester.tap(find.text('Definir a meta'));
      await assentar(tester);
      await tester.tap(find.byTooltip('Voltar'));
      await assentar(tester);
      expect(find.text('Restrições e alergias'), findsOneWidget);
      await fechar(tester);
    });

    testWidgets('ajustes, ${largura.toInt()} dp, fonte ${escala * 100}%', (tester) async {
      await abrir(tester, () => InicioTela(db: db, dia: ValueNotifier(hoje), abrirAba: (_) {}));
      await tester.tap(find.byTooltip('Ajustes'));
      await assentar(tester);
      expect(find.text('Dados e privacidade'), findsOneWidget);
      await fechar(tester);
    });

    testWidgets('busca de alimento, ${largura.toInt()} dp, fonte ${escala * 100}%', (tester) async {
      await abrir(tester, () => DiarioTela(db: db, dia: ValueNotifier(hoje)));
      await tester.tap(find.text('Adicionar'));
      await assentar(tester);
      await tester.enterText(find.widgetWithText(TextField, 'Buscar alimento'), 'frango');
      await assentar(tester);
      await fechar(tester);
    });

    testWidgets('folha de quantidade, ${largura.toInt()} dp, fonte ${escala * 100}%', (tester) async {
      await abrir(tester, () => DiarioTela(db: db, dia: ValueNotifier(hoje)));
      // Edição: a folha tem os três botões (Excluir, Cancelar, Salvar).
      await tester.tap(find.textContaining('Pão').first);
      await assentar(tester);
      expect(find.text('Salvar'), findsOneWidget);
      await fechar(tester);
    });

    testWidgets('sessão de treino, ${largura.toInt()} dp, fonte ${escala * 100}%', (tester) async {
      late String sessao;
      await abrir(tester, () => SessaoTela(db: db, sessaoId: sessao), preparar: () async {
        final treinos = Treinos(db);
        final a = (await treinos.observarModelos().first).firstWhere((m) => m.nome == 'Treino A');
        sessao = await treinos.iniciar(modelo: a);
      });
      await fechar(tester);
    });

    testWidgets('registrar atividade, ${largura.toInt()} dp, fonte ${escala * 100}%', (tester) async {
      await abrir(tester, () => TreinoTela(db: db), preparar: () async {
        final t = Treinos(db);
        await t.registrarAtividade(
            atividade: (await t.exercicio('atividade:natacao'))!,
            inicio: DateTime.now().subtract(const Duration(hours: 3)),
            duracaoS: 2700,
            distanciaM: 1500);
      });
      await tester.tap(find.text('Registrar esporte ou atividade'));
      await assentar(tester);
      // Com fonte 200% a lista fica mais longa que a tela.
      await tester.scrollUntilVisible(find.text('Judô'), 200, scrollable: find.byType(Scrollable).last);
      await tester.tap(find.text('Judô'));
      await assentar(tester);
      expect(find.text('Registrar Judô'), findsOneWidget);
      await fechar(tester);
    });
  }
}
