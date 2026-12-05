import 'package:drift/native.dart';
import 'package:escalada/dados/banco.dart';
import 'package:escalada/dados/treinos.dart';
import 'package:escalada/tema.dart';
import 'package:escalada/telas/treino_tela.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'apoio/exemplo.dart';

/// Descanso com TalkBack (revisão de UX, M11): anúncio falado no início, sem
/// região viva lendo o relógio a cada segundo.
void main() {
  test('duração falada', () {
    expect(duracaoFalada(90), '1 minuto e 30 segundos');
    expect(duracaoFalada(120), '2 minutos');
    expect(duracaoFalada(60), '1 minuto');
    expect(duracaoFalada(45), '45 segundos');
    expect(duracaoFalada(1), '1 segundo');
    expect(duracaoFalada(61), '1 minuto e 1 segundo');
  });

  testWidgets('marcar série anuncia o descanso uma vez', (tester) async {
    final falas = <String>[];
    tester.binding.defaultBinaryMessenger.setMockDecodedMessageHandler<Object?>(SystemChannels.accessibility, (m) async {
      final d = (m! as Map)['data'] as Map;
      if (d['message'] case final String s) falas.add(s);
      return null;
    });
    final db = Banco(NativeDatabase.memory());
    late String sessao;
    await tester.runAsync(() async {
      await semear(db, DateUtils.dateOnly(DateTime.now()));
      final t = Treinos(db);
      sessao = await t.iniciar(modelo: (await t.observarModelos().first).firstWhere((m) => m.nome == 'Treino A'));
    });
    final semantica = tester.ensureSemantics();
    await tester.pumpWidget(MaterialApp(theme: temaEscuro(), home: SessaoTela(db: db, sessaoId: sessao)));
    await assentar(tester);

    await tester.tap(find.byTooltip('Marcar como feita').first);
    await assentar(tester);
    expect(find.textContaining('Descanso 01:'), findsOneWidget);
    await tester.pump(const Duration(seconds: 3));
    expect(falas, ['Descanso de 1 minuto e 30 segundos.']);
    expect(find.byWidgetPredicate((w) => w is Semantics && (w.properties.liveRegion ?? false)), findsNothing);

    semantica.dispose();
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
    await tester.runAsync(db.close);
  });
}
