import 'package:escalada/telas/comum.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('botão flutuante perde o rótulo ao descer e volta ao subir', (tester) async {
    await tester.pumpWidget(MaterialApp(
      home: RecolheAoRolar(
        builder: (context, recolhido) => Scaffold(
          floatingActionButton:
              BotaoFlutuante(recolhido: recolhido, icone: Icons.add, rotulo: 'Adicionar', aoTocar: () {}),
          body: ListView(children: [for (var i = 0; i < 60; i++) ListTile(title: Text('Item $i'))]),
        ),
      ),
    ));
    expect(find.text('Adicionar'), findsOneWidget);

    await tester.drag(find.byType(ListView), const Offset(0, -300));
    await tester.pumpAndSettle();
    expect(find.text('Adicionar'), findsNothing);
    expect(find.byTooltip('Adicionar'), findsOneWidget); // o nome continua para o leitor de tela

    await tester.drag(find.byType(ListView), const Offset(0, 100));
    await tester.pumpAndSettle();
    expect(find.text('Adicionar'), findsOneWidget);
  });
}
