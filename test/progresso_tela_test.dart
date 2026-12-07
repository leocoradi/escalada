import 'package:drift/native.dart';
import 'package:escalada/dados/banco.dart';
import 'package:escalada/dados/habitos.dart';
import 'package:escalada/dados/metas.dart';
import 'package:escalada/dados/medidas.dart';
import 'package:escalada/dominio/nutricao.dart';
import 'package:escalada/tema.dart';
import 'package:escalada/telas/habitos_tela.dart';
import 'package:escalada/telas/medidas_tela.dart';
import 'package:escalada/telas/progresso_graficos.dart';
import 'package:escalada/util/ids.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// Gráficos da aba Progresso e do detalhe do hábito: resumo em texto,
/// troca de período e "Ver dados" (doc 09, "Gráficos").
void main() {
  late Banco db;

  Future<void> montar(WidgetTester tester, Widget tela) async {
    // Tela alta para a lista montar todos os cartões.
    tester.view
      ..physicalSize = const Size(360, 3000)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(MaterialApp(
      theme: temaEscuro(),
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      supportedLocales: const [Locale('pt', 'BR')],
      locale: const Locale('pt', 'BR'),
      home: tela,
    ));
    await espera(tester);
  }

  Future<void> fechar(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
    await tester.runAsync(db.close);
  }

  testWidgets('peso, aderência, hábitos, período e tabela', (tester) async {
    db = Banco(NativeDatabase.memory());
    final agora = DateTime.now();
    await tester.runAsync(() async {
      final pesos = RepositorioMedidas(db);
      for (final (dias, kg) in [(9, 82.0), (6, 81.5), (3, 81.0), (1, 80.5)]) {
        await pesos.registrar(kg, agora.subtract(Duration(days: dias)));
      }
      await RepositorioMetas(db).definir(Meta(
          vigenteDesde: dataLocal(agora.subtract(const Duration(days: 3))),
          kcal: 2000, proteinaG: 150, carboidratoG: 200, gorduraG: 60));
      await RepositorioHabitos(db).salvar(nome: 'Ler', tipo: 'sim_nao');
    });
    await montar(tester, Scaffold(body: ListView(children: [GraficosProgresso(db: db)])));

    expect(find.textContaining('Último: 80,5 kg'), findsOneWidget);
    expect(find.textContaining('Nenhum dos 3 dias fechados ficou dentro da meta nos últimos 28 dias'), findsOneWidget);
    expect(find.text('Nenhum treino finalizado no período.'), findsOneWidget);
    expect(find.text('Ler'), findsOneWidget);

    await tester.tap(find.text('1 ano'));
    await espera(tester);
    expect(find.textContaining('Último: 80,5 kg'), findsOneWidget);

    await tester.tap(find.text('Ver dados').first);
    await tester.pumpAndSettle();
    expect(find.text('Tendência (kg)'), findsOneWidget);
    expect(find.text('82,0'), findsOneWidget);
    await fechar(tester);
  });

  testWidgets('detalhe do hábito de quantidade mostra o gráfico do mês', (tester) async {
    db = Banco(NativeDatabase.memory());
    final hoje = dataLocal(DateTime.now());
    late String id;
    await tester.runAsync(() async {
      final r = RepositorioHabitos(db);
      id = await r.salvar(nome: 'Água', tipo: 'quantidade', unidade: 'ml', meta: 2000, modelo: 'agua');
      final h = (await r.situacoes(hoje)).single.habito;
      await r.registrar(h, dataLocal: hoje, valor: 750);
    });
    await montar(tester, HabitoDetalheTela(db: db, habitoId: id));
    expect(find.text('Por dia'), findsOneWidget);
    expect(find.textContaining('Linha tracejada: meta de 2.000 ml.'), findsOneWidget);
    await fechar(tester);
  });

  testWidgets('medida: registrar cintura, ver no gráfico e recusar valor fora da faixa', (tester) async {
    db = Banco(NativeDatabase.memory());
    await montar(tester, MedidaTela(db: db, tipo: 'cintura'));
    expect(find.text('Nenhum registro ainda. Use o botão abaixo.'), findsOneWidget);

    await tester.tap(find.text('Registrar'));
    await tester.pumpAndSettle();
    expect(find.text('Registrar cintura'), findsOneWidget);
    await tester.enterText(find.byType(TextField), '5');
    await tester.tap(find.text('Salvar'));
    await tester.pumpAndSettle();
    expect(find.text('Digite um valor entre 30 e 250 cm.'), findsOneWidget);

    await tester.enterText(find.byType(TextField), '84,5');
    await tester.tap(find.text('Salvar'));
    await espera(tester);
    expect(find.text('84,5 cm'), findsOneWidget);
    expect(find.textContaining('Último: 84,5 cm'), findsOneWidget);
    await fechar(tester);
  });
}

/// O drift entrega os streams fora da zona falsa do teste.
Future<void> espera(WidgetTester tester) async {
  await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
  await tester.pumpAndSettle();
}
