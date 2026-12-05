import 'dart:async';

import 'package:escalada/telas/comum.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// Erro de leitura não parece dia vazio; a espera não pisca (revisão de UX, A6).
void main() {
  testWidgets('erro mostra aviso e "Tentar de novo" lê outra vez', (tester) async {
    var leituras = 0;
    Stream<int> ler() {
      leituras++;
      return leituras == 1 ? Stream.error(StateError('banco travado')) : Stream.value(7);
    }

    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: Recarregavel(
          child: Builder(
            builder: (_) => StreamBuilder(
              stream: ler(),
              builder: (context, s) => estadoDeCarga([s]) ?? Text('valor ${s.data}'),
            ),
          ),
        ),
      ),
    ));
    await tester.pump();
    expect(find.text('Não foi possível ler os dados'), findsOneWidget);
    expect(find.textContaining('banco travado'), findsOneWidget);

    await tester.tap(find.text('Tentar de novo'));
    await tester.pump();
    await tester.pump();
    expect(find.text('valor 7'), findsOneWidget);
    expect(leituras, 2);
  });

  testWidgets('sem Recarregavel acima, o aviso não oferece o botão', (tester) async {
    await tester.pumpWidget(MaterialApp(home: Scaffold(body: FalhaAoLer(erro: StateError('x')))));
    expect(find.text('Tentar de novo'), findsNothing);
    expect(find.textContaining('Volte e abra esta tela de novo'), findsOneWidget);
  });

  testWidgets('espera só mostra o indicador depois de 300 ms', (tester) async {
    final c = StreamController<int>();
    await tester.pumpWidget(MaterialApp(
      home: StreamBuilder(stream: c.stream, builder: (context, s) => estadoDeCarga([s]) ?? const Text('pronto')),
    ));
    expect(find.byType(CircularProgressIndicator), findsNothing);
    await tester.pump(const Duration(milliseconds: 350));
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    c.add(1);
    await tester.pump();
    expect(find.text('pronto'), findsOneWidget);
    await c.close();
  });
}
