import 'package:drift/native.dart';
import 'package:escalada/dados/banco.dart';
import 'package:escalada/dados/treinos.dart';
import 'package:escalada/telas/adicionar_alimento_tela.dart';
import 'package:escalada/telas/comum.dart';
import 'package:escalada/telas/dados_tela.dart';
import 'package:escalada/telas/diario_tela.dart';
import 'package:escalada/telas/habitos_tela.dart';
import 'package:escalada/telas/health_connect_tela.dart';
import 'package:escalada/telas/inicio_tela.dart';
import 'package:escalada/telas/medidas_tela.dart';
import 'package:escalada/telas/meta_tela.dart';
import 'package:escalada/telas/perfil_tela.dart';
import 'package:escalada/telas/preferencias_tela.dart';
import 'package:escalada/telas/privacidade_tela.dart';
import 'package:escalada/telas/receita_tela.dart';
import 'package:escalada/telas/treino_tela.dart';
import 'package:escalada/tema.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'apoio/exemplo.dart';

/// Onde o texto pode ficar (doc 14, seção 6): o fundo marmorizado é vivo
/// demais para texto pequeno, que só passa de 4,5:1 sobre vidro, campo,
/// botão cheio ou barra. Direto no fundo só ficam títulos grandes (3:1).
/// Este teste abre as telas com dados de exemplo e acusa todo texto pequeno
/// que não tem uma dessas superfícies por baixo.
bool _superficie(Widget w) =>
    w is CartaoVidro || w is LaminaDeVidro || w is Vidro || w is Card || w is AppBar || w is NavigationBar || //
    w is FloatingActionButton || w is ButtonStyleButton && w is! TextButton || w is SegmentedButton || //
    w is InputDecorator || w is Dialog || w is AlertDialog || w is BottomSheet || w is SnackBar || w is Tooltip || //
    w is PopupMenuItem || w is MenuItemButton || w is RawChip || w is Chip || w is FilterChip || w is ChoiceChip || //
    w is DatePickerDialog || w is TimePickerDialog || w is DropdownMenuItem;

/// Texto grande pela regra do WCAG: 24 px, ou 18,66 px em negrito (aqui w600).
bool _grande(TextStyle? s) {
  final tamanho = s?.fontSize ?? 14;
  return tamanho >= 24 || (tamanho >= 18.66 && (s?.fontWeight?.value ?? 400) >= 600);
}

List<String> _textosSoltos(WidgetTester tester) {
  final soltos = <String>[];
  for (final e in find.byType(RichText).evaluate()) {
    final r = e.widget as RichText;
    final texto = r.text.toPlainText().trim();
    if (texto.isEmpty || _grande(r.text.style)) continue;
    // Ícone (glifo de fonte) segue a regra de 3:1 de elemento gráfico, não a de texto.
    if (e.findAncestorWidgetOfExactType<Icon>() != null) continue;
    var coberto = false;
    e.visitAncestorElements((a) {
      coberto = _superficie(a.widget);
      return !coberto;
    });
    if (!coberto) soltos.add(texto);
  }
  return soltos;
}

void main() {
  late Banco db;
  final hoje = DateUtils.dateOnly(DateTime.now());
  setUpAll(carregarFontes);

  Future<void> abrir(WidgetTester tester, Widget Function() tela, {Future<void> Function()? preparar}) async {
    tester.view
      ..physicalSize = const Size(412, 915)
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
      home: Builder(builder: (_) => tela()),
    ));
    await assentar(tester);
  }

  Future<void> fechar(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
    await tester.runAsync(db.close);
  }

  testWidgets('abas: nenhum texto pequeno solto no fundo', (tester) async {
    await abrir(tester, () => PrincipalTela(db: db));
    final soltos = <String, List<String>>{'Início': _textosSoltos(tester)};
    for (final aba in ['Dieta', 'Treino', 'Hábitos', 'Progresso']) {
      await tester.tap(find.descendant(of: find.byType(NavigationBar), matching: find.text(aba)));
      await assentar(tester);
      soltos[aba] = _textosSoltos(tester);
    }
    await tester.tap(find.descendant(of: find.byType(NavigationBar), matching: find.text('Dieta')));
    await assentar(tester);
    await tester.tap(find.widgetWithText(Tab, 'Receitas'));
    await assentar(tester);
    soltos['Receitas'] = _textosSoltos(tester);
    soltos.removeWhere((_, l) => l.isEmpty);
    expect(soltos, isEmpty);
    await fechar(tester);
  });

  // Fora da PrincipalTela: as abas têm botões flutuantes com o mesmo herói.
  testWidgets('ajustes: nenhum texto pequeno solto no fundo', (tester) async {
    await abrir(tester, () => InicioTela(db: db, dia: ValueNotifier(hoje), abrirAba: (_) {}));
    await tester.tap(find.byTooltip('Ajustes'));
    await assentar(tester);
    expect(_textosSoltos(tester), isEmpty);
    await fechar(tester);
  });

  testWidgets('sessão de treino: nenhum texto pequeno solto no fundo', (tester) async {
    late String sessao;
    await abrir(tester, () => SessaoTela(db: db, sessaoId: sessao), preparar: () async {
      final treinos = Treinos(db);
      final a = (await treinos.observarModelos().first).firstWhere((m) => m.nome == 'Treino A');
      sessao = await treinos.iniciar(modelo: a);
    });
    expect(_textosSoltos(tester), isEmpty);
    await fechar(tester);
  });

  testWidgets('busca de alimento: nenhum texto pequeno solto no fundo', (tester) async {
    await abrir(tester, () => DiarioTela(db: db, dia: ValueNotifier(hoje)));
    await tester.tap(find.text('Adicionar'));
    await assentar(tester);
    await tester.enterText(find.widgetWithText(TextField, 'Buscar alimento'), 'frango');
    await assentar(tester);
    expect(_textosSoltos(tester), isEmpty);
    await fechar(tester);
  });

  final telas = <String, Widget Function()>{
    'meta': () => MetaTela(db: db),
    'perfil': () => PerfilTela(db: db),
    'preferências': () => PreferenciasTela(db: db),
    'privacidade': () => const PrivacidadeTela(),
    'exportar': () => ExportarCsvTela(db: db),
    'apagar tudo': () => ApagarTudoTela(db: db),
    'Health Connect': () => HealthConnectTela(db: db),
    'novo hábito': () => HabitoTela(db: db),
    'novo modelo': () => ModeloTela(db: db),
    'escolher exercício': () => EscolherExercicioTela(db: db),
    'minhas receitas': () => MinhasReceitasTela(db: db),
    'nova receita': () => ReceitaTela(db: db),
    'novo alimento': () => NovoAlimentoTela(db: db),
    'medida': () => MedidaTela(db: db, tipo: 'cintura'),
  };
  telas.forEach((nome, tela) {
    testWidgets('$nome: nenhum texto pequeno solto no fundo', (tester) async {
      await abrir(tester, tela);
      expect(_textosSoltos(tester), isEmpty);
      await fechar(tester);
    });
  });
}
