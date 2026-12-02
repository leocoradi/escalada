import 'package:drift/native.dart';
import 'package:escalada/dados/banco.dart';
import 'package:escalada/dados/catalogo.dart';
import 'package:escalada/tema.dart';
import 'package:escalada/telas/diario_tela.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'diario_test.dart' show medidas, taco;

/// Fluxo 1 do doc 03 de ponta a ponta: Adicionar → buscar → quantidade →
/// Salvar → item no Diário → Desfazer.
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

    expect(find.text('Arroz, tipo 1, cozido'), findsOneWidget);
    expect(find.text('150 g'), findsOneWidget);
    expect(find.text('192 kcal'), findsNWidgets(2)); // item e total do dia (sem meta)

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
}
