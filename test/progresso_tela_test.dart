import 'package:drift/native.dart';
import 'package:escalada/dados/banco.dart';
import 'package:escalada/dados/habitos.dart';
import 'package:escalada/dados/metas.dart';
import 'package:escalada/dados/pesos.dart';
import 'package:escalada/dominio/nutricao.dart';
import 'package:escalada/tema.dart';
import 'package:escalada/telas/habitos_tela.dart';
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
      final pesos = Pesos(db);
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
    expect(find.textContaining('Dentro da meta em 0 de 3 dias'), findsOneWidget);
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
}

/// O drift entrega os streams fora da zona falsa do teste.
Future<void> espera(WidgetTester tester) async {
  await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
  await tester.pumpAndSettle();
}
