import 'package:drift/native.dart';
import 'package:escalada/dados/banco.dart';
import 'package:escalada/dados/metas.dart';
import 'package:escalada/dominio/nutricao.dart';
import 'package:escalada/tema.dart';
import 'package:escalada/telas/boas_vindas_tela.dart';
import 'package:escalada/telas/comum.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// Primeiro uso (A5) e resumo do dia que diz quanto falta (M2), da revisão de UX.
void main() {
  Widget app(Widget home) => MaterialApp(
        theme: temaEscuro(),
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        supportedLocales: const [Locale('pt', 'BR')],
        locale: const Locale('pt', 'BR'),
        home: home,
      );

  testWidgets('boas-vindas só no banco sem meta; "Pular por agora" leva ao app e não volta', (tester) async {
    final db = Banco(NativeDatabase.memory());
    addTearDown(db.close);
    expect(await tester.runAsync(() => BoasVindasTela.mostrar(db)), isTrue);

    await tester.pumpWidget(app(BoasVindasTela(db: db, depois: (_) => const Text('o app'))));
    await tester.pumpAndSettle();
    expect(find.bySemanticsLabel('Escalada'), findsOneWidget);
    await tester.tap(find.text('Pular por agora'));
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
    await tester.pumpAndSettle();
    expect(find.text('o app'), findsOneWidget);
    expect(await tester.runAsync(() => BoasVindasTela.mostrar(db)), isFalse);
  });

  test('quem já tem meta não vê as boas-vindas', () async {
    final db = Banco(NativeDatabase.memory());
    addTearDown(db.close);
    await RepositorioMetas(db).definir(
        const Meta(vigenteDesde: '2026-12-01', kcal: 2000, proteinaG: 150, carboidratoG: 200, gorduraG: 60));
    expect(await BoasVindasTela.mostrar(db), isFalse);
  });

  testWidgets('resumo: número grande do que falta, macros em colunas e o que passou da meta', (tester) async {
    const meta = Meta(vigenteDesde: '2026-12-01', kcal: 2800, proteinaG: 161, carboidratoG: 364, gorduraG: 78);
    await tester.pumpWidget(app(const Scaffold(
        body: ResumoDoDia(total: Macros(kcal: 1097, proteinaG: 81, carboidratoG: 140, gorduraG: 90), meta: meta))));
    expect(find.text('1.703'), findsOneWidget);
    expect(find.text('kcal restantes'), findsOneWidget);
    expect(find.text('faltam 80 g'), findsOneWidget);
    expect(find.text('faltam 224 g'), findsOneWidget);
    expect(find.text('12 g acima'), findsOneWidget);

    await tester.pumpWidget(app(const Scaffold(
        body: LinhaDoDia(total: Macros(kcal: 3000, proteinaG: 81, carboidratoG: 140, gorduraG: 90), meta: meta))));
    expect(find.text('200 kcal acima da meta · P 80 · C 224 · G 0 g'), findsOneWidget);
  });
}
