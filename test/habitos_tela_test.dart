import 'package:drift/native.dart';
import 'package:escalada/dados/banco.dart';
import 'package:escalada/tema.dart';
import 'package:escalada/telas/habitos_tela.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// Fluxo 7 do doc 03: criar pelo modelo e do zero, somar água e marcar o dia.
void main() {
  testWidgets('criar Água e um sim/não, somar +250 e marcar', (tester) async {
    final db = Banco(NativeDatabase.memory());
    await tester.pumpWidget(MaterialApp(
      theme: temaClaro(),
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      supportedLocales: const [Locale('pt', 'BR')],
      locale: const Locale('pt', 'BR'),
      home: HabitosTela(db: db),
    ));
    Future<void> espera() async {
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
      await tester.pumpAndSettle();
    }

    await espera();
    expect(find.textContaining('Comece por um modelo'), findsOneWidget);

    await tester.tap(find.text('Novo hábito'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Água').last); // a da folha; a outra é do cartão de modelos
    await tester.pumpAndSettle();
    await tester.tap(find.text('Salvar hábito'));
    await espera();
    expect(find.text('Informe a meta.'), findsOneWidget); // sem meta padrão
    await tester.enterText(find.widgetWithText(TextField, 'Meta'), '2000');
    await tester.tap(find.text('Salvar hábito'));
    await espera();
    expect(find.text('0 / 2.000 ml'), findsOneWidget);

    await tester.tap(find.byTooltip('Somar 250 ml em Água'));
    await espera();
    expect(find.text('250 / 2.000 ml'), findsOneWidget);

    await tester.tap(find.text('Novo hábito'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Do zero'));
    await tester.pumpAndSettle();
    await tester.enterText(find.widgetWithText(TextField, 'Nome'), 'Alongar');
    await tester.tap(find.text('Salvar hábito'));
    await espera();
    expect(find.text('Ainda não'), findsOneWidget);
    expect(find.textContaining('Sequência'), findsNothing); // zerada não aparece
    await tester.tap(find.byTooltip('Marcar Alongar'));
    await espera();
    expect(find.text('Feito'), findsOneWidget);
    expect(find.text('Sequência: 1 dia · melhor 1 dia'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
    await tester.runAsync(db.close);
  });
}
