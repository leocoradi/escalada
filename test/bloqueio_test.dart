import 'package:drift/native.dart';
import 'package:escalada/dados/banco.dart';
import 'package:escalada/telas/bloqueio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_auth/local_auth.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  tearDown(() => minutosBloqueio.value = null);

  test('valor guardado e tempo fora do app', () {
    expect([bloqueioDe('5'), bloqueioDe('15'), bloqueioDe('desligado'), bloqueioDe('7'), bloqueioDe(null)],
        [5, 15, null, null, null]);
    final saiu = DateTime(2026, 12, 2, 10);
    expect(deveTravar(5, saiu, saiu.add(const Duration(minutes: 4, seconds: 59))), isFalse);
    expect(deveTravar(5, saiu, saiu.add(const Duration(minutes: 5))), isTrue);
    expect(deveTravar(null, saiu, saiu.add(const Duration(hours: 1))), isFalse);
    expect(deveTravar(5, null, saiu), isFalse);
    // Relógio do aparelho voltou: não trava por conta disso.
    expect(deveTravar(5, saiu, saiu.subtract(const Duration(hours: 1))), isFalse);
  });

  Future<void> sair(WidgetTester tester) async {
    for (final e in [AppLifecycleState.inactive, AppLifecycleState.hidden, AppLifecycleState.paused]) {
      tester.binding.handleAppLifecycleStateChanged(e);
    }
    await tester.pump();
  }

  Future<void> voltar(WidgetTester tester) async {
    for (final e in [AppLifecycleState.hidden, AppLifecycleState.inactive, AppLifecycleState.resumed]) {
      tester.binding.handleAppLifecycleStateChanged(e);
    }
    await tester.pump();
  }

  testWidgets('abre travado, desbloqueia e trava de novo só depois do tempo fora', (tester) async {
    minutosBloqueio.value = 5;
    final respostas = [false, true, true];
    var pedidos = 0;
    var agora = DateTime(2026, 12, 2, 10);
    await tester.pumpWidget(MaterialApp(
      home: const Text('Diário de hoje'),
      builder: (_, child) => TravaDoApp(
        autenticar: () async => respostas[pedidos++],
        agora: () => agora,
        child: child!,
      ),
    ));
    await tester.pump();
    expect(pedidos, 1); // pediu sozinho ao abrir; a pessoa cancelou
    expect(find.text('Diário de hoje'), findsNothing);
    expect(find.text('Escalada bloqueado'), findsOneWidget);

    await tester.tap(find.text('Desbloquear'));
    await tester.pump();
    expect(find.text('Diário de hoje'), findsOneWidget);

    await sair(tester);
    agora = agora.add(const Duration(minutes: 4));
    await voltar(tester);
    expect((pedidos, find.text('Diário de hoje').evaluate().length), (2, 1));

    await sair(tester);
    agora = agora.add(const Duration(minutes: 5));
    await voltar(tester);
    expect(pedidos, 3);
    await tester.pump();
    expect(find.text('Diário de hoje'), findsOneWidget);
  });

  testWidgets('aparelho sem bloqueio de tela não deixa o app travado para sempre', (tester) async {
    minutosBloqueio.value = 1;
    await tester.pumpWidget(MaterialApp(
      home: const Text('Diário de hoje'),
      builder: (_, child) => TravaDoApp(
        autenticar: () async => throw const LocalAuthException(code: LocalAuthExceptionCode.noCredentialsSet),
        child: child!,
      ),
    ));
    await tester.pump();
    expect(find.text('Diário de hoje'), findsOneWidget);
  });

  testWidgets('ligar em Ajustes exige desbloquear antes e grava a escolha', (tester) async {
    final db = Banco(NativeDatabase.memory());
    Object resposta = const LocalAuthException(code: LocalAuthExceptionCode.noCredentialsSet);
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: AjusteBloqueio(
          db: db,
          autenticar: () async => resposta is bool ? resposta : throw resposta,
        ),
      ),
    ));
    await tester.tap(find.byType(Switch));
    await tester.pump();
    expect(minutosBloqueio.value, isNull);
    expect(find.text('Configure um bloqueio de tela no Android para usar.'), findsOneWidget);

    resposta = true;
    await tester.runAsync(() async {
      await tester.tap(find.byType(Switch));
      await Future<void>.delayed(const Duration(milliseconds: 50));
    });
    await tester.pump();
    expect(minutosBloqueio.value, 5);
    await tester.tap(find.text('15 min'));
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
    expect(await tester.runAsync(() => db.lerMeta(chaveBloqueio)), '15');

    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
    await tester.runAsync(db.close);
  });
}
