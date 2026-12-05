import 'package:drift/native.dart';
import 'package:escalada/dados/banco.dart';
import 'package:escalada/dados/alimentos.dart';
import 'package:escalada/dados/catalogo.dart';
import 'package:escalada/dados/diario.dart';
import 'package:escalada/tema.dart';
import 'package:escalada/telas/diario_tela.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'diario_test.dart' show medidas, taco;

/// Fluxo 1 do doc 03 de ponta a ponta: Adicionar → buscar → quantidade →
/// Salvar → Concluir → item no Diário → Desfazer.
void main() {
  testWidgets('registrar arroz pela busca e desfazer', (tester) async {
    final db = Banco(NativeDatabase.memory());
    await tester.runAsync(() => Catalogo(db).importar(taco(), medidas));
    final dia = ValueNotifier(DateTime(2026, 12, 2));
    await tester.pumpWidget(MaterialApp(
      theme: temaClaro(),
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      supportedLocales: const [Locale('pt', 'BR')],
      locale: const Locale('pt', 'BR'),
      home: DiarioTela(db: db, dia: dia),
    ));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Adicionar'));
    await tester.pumpAndSettle();
    await tester.enterText(find.widgetWithText(TextField, 'Buscar alimento'), 'arroz');
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Arroz, tipo 1, cozido'));
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
    await tester.pumpAndSettle();
    expect(find.text('kcal 128 · P 3 · C 28 · G < 1'), findsOneWidget); // prévia de 100 g
    await tester.enterText(find.widgetWithText(TextField, 'Quantidade'), '150');
    await tester.pump();
    await tester.tap(find.text('Salvar'));
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
    await tester.pumpAndSettle();
    // A tela fica aberta para o próximo item, com a busca limpa.
    expect(find.text('Arroz, tipo 1, cozido registrado.'), findsOneWidget);
    await tester.tap(find.text('Concluir · 1 item · 192 kcal'));
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
    await tester.pumpAndSettle();

    expect(find.text('Arroz, tipo 1, cozido'), findsOneWidget);
    expect(find.text('150 g'), findsOneWidget);
    expect(find.text('192 kcal'), findsOneWidget);
    expect(find.text('kcal 192 · P 4 · C 42 · G < 1'), findsOneWidget); // total do dia, sem meta

    await tester.tap(find.text('Desfazer'));
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
    await tester.pumpAndSettle();
    expect(find.text('150 g'), findsNothing);
    final ativos = await tester.runAsync(() =>
        (db.select(db.registrosAlimento)..where((r) => r.excluidoEm.isNull())).get());
    expect(ativos, isEmpty);

    // Os streams do drift se desfazem com timers da zona de teste: desmonta,
    // avança o relógio e só então fecha o banco.
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
    await tester.runAsync(db.close);
  });

  testWidgets('recente repete a última porção; folha abre nela; vários itens numa visita', (tester) async {
    final db = Banco(NativeDatabase.memory());
    await tester.runAsync(() async {
      await Catalogo(db).importar(taco(), medidas);
      final diario = Diario(db);
      final a = RepositorioAlimentos(db);
      await diario.registrar(
          dataLocal: '2026-12-01', tipo: 'almoco', alimento: (await a.porId('taco:3'))!, quantidade: 150);
      await diario.registrar(
          dataLocal: '2026-12-01', tipo: 'cafe', alimento: (await a.porId('taco:53'))!, quantidade: 50);
    });
    final dia = ValueNotifier(DateTime(2026, 12, 2));
    await tester.pumpWidget(MaterialApp(
      theme: temaClaro(),
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      supportedLocales: const [Locale('pt', 'BR')],
      locale: const Locale('pt', 'BR'),
      home: DiarioTela(db: db, dia: dia),
    ));
    Future<void> assentar() async {
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
      await tester.pumpAndSettle();
    }
    await assentar();
    await tester.tap(find.byTooltip('Adicionar em Almoço'));
    await assentar();

    // Ontem (01/12) teve almoço: atalho para repetir.
    expect(find.text('Repetir almoço de ontem'), findsOneWidget);
    expect(find.text('150 g · 192 kcal · TACO'), findsOneWidget);
    await tester.tap(find.byTooltip('Registrar 150 g de Arroz, tipo 1, cozido'));
    await assentar();

    // A folha do pão abre nos 50 g de sempre, com o texto selecionado.
    await tester.tap(find.text('Pão, trigo, francês'));
    await assentar();
    final campo = tester.widget<TextField>(find.widgetWithText(TextField, 'Quantidade'));
    expect(campo.controller!.text, '50');
    expect(campo.controller!.selection, const TextSelection(baseOffset: 0, extentOffset: 2));
    await tester.tap(find.widgetWithText(ActionChip, '100 g'));
    await tester.pump();
    await tester.tap(find.text('Salvar'));
    await assentar();
    await tester.tap(find.text('Concluir · 2 itens · 492 kcal'));
    await assentar();

    expect(find.text('2 itens registrados.'), findsOneWidget);
    final hoje = await tester.runAsync(() => Diario(db).observarDia('2026-12-02').first);
    expect([for (final r in hoje!) for (final i in r.itens) '${i.nome} ${i.quantidade}'],
        ['Arroz, tipo 1, cozido 150.0', 'Pão, trigo, francês 100.0']);

    // O aviso com "Desfazer" some sozinho depois de 5 s.
    await tester.pump(const Duration(seconds: 6));
    await tester.pumpAndSettle();
    expect(find.text('2 itens registrados.'), findsNothing);

    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
    await tester.runAsync(db.close);
  });
}
