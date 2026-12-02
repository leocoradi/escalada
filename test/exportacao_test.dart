import 'package:drift/native.dart';
import 'package:escalada/dados/banco.dart';
import 'package:escalada/dados/catalogo.dart';
import 'package:escalada/dados/diario.dart';
import 'package:escalada/dados/exportacao.dart';
import 'package:escalada/dados/medidas.dart';
import 'package:escalada/dados/treinos.dart';
import 'package:escalada/tema.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:escalada/telas/dados_tela.dart';
import 'package:material_ui/material_ui.dart';

import 'treinos_test.dart' show catalogo;

void main() {
  late Banco db;
  setUp(() => db = Banco(NativeDatabase.memory()));
  tearDown(() => db.close());

  List<String> linhas(String texto) {
    expect(texto, startsWith('﻿'));
    expect(texto, endsWith('\r\n'));
    return texto.substring(1).trimRight().split('\r\n');
  }

  test('csv: ponto e vírgula, vírgula decimal e aspas só quando precisa', () {
    expect(
      linhas(csv([
        ['a', 'b;c', 'diz "oi"', 82.4, 80.0, 0.125, null, 3],
      ])),
      ['a;"b;c";"diz ""oi""";82,4;80;0,13;;3'],
    );
  });

  test('diário, séries e medidas no período, sem os excluídos', () async {
    final diario = Diario(db);
    await diario.registrarRapido(dataLocal: '2026-11-30', tipo: 'almoco', kcal: 700, nome: 'Fora');
    await diario.registrarRapido(dataLocal: '2026-12-01', tipo: 'almoco', kcal: 650.5, nome: 'Marmita; frango', proteinaG: 40);
    final apagado = await diario.registrarRapido(dataLocal: '2026-12-01', tipo: 'jantar', kcal: 300);
    await diario.excluir([apagado]);
    final e = linhas(await ExportacaoCsv(db).diario('2026-12-01', '2026-12-02'));
    expect(e.first, 'data;refeicao;alimento;quantidade;unidade;gramas;kcal;proteina_g;carboidrato_g;gordura_g');
    expect(e, hasLength(2));
    expect(e[1], startsWith('2026-12-01;Almoço;"Marmita; frango";'));
    expect(e[1], contains(';650,5;40;'));

    await Catalogo(db).importarExercicios(catalogo());
    final t = Treinos(db);
    final s = await t.iniciar(agora: DateTime(2026, 12, 1, 18));
    await t.adicionarSerie(s, 'fed:Barbell_Squat');
    final serie = (await t.observarSessao(s).first).single.series.single;
    await t.atualizarSerie(serie, carga: 82.5, reps: 8, concluida: true);
    await t.finalizar(s);
    final aberta = await t.iniciar(agora: DateTime(2026, 12, 2, 18)); // não finalizada: fica fora
    await t.adicionarSerie(aberta, 'fed:Barbell_Squat');
    expect(linhas(await ExportacaoCsv(db).series(null, '2026-12-02')).skip(1), [
      '2026-12-01;Treino livre;Barbell Squat;0;trabalho;82,5;8;;;;sim',
    ]);

    final m = RepositorioMedidas(db);
    await m.registrar(80.4, DateTime(2026, 11, 1, 7));
    await m.registrar(84, DateTime(2026, 12, 1, 7, 30), tipo: 'cintura');
    expect(linhas(await ExportacaoCsv(db).medidas('2026-11-15', '2026-12-02')).skip(1), [
      '2026-12-01;07:30;Cintura;84;cm;app',
    ]);
  });

  test('tema guardado por nome; desconhecido vira o do sistema', () {
    expect(temaDe('escuro'), ThemeMode.dark);
    expect(temaDe('claro'), ThemeMode.light);
    expect(temaDe(null), ThemeMode.system);
    expect(temaDe('roxo'), ThemeMode.system);
    expect(nomesTema[ThemeMode.dark], 'escuro');
  });

  testWidgets('apagar tudo só libera o botão com a palavra digitada', (tester) async {
    await tester.pumpWidget(MaterialApp(home: ApagarTudoTela(db: db)));
    FilledButton botao() => tester.widget(find.byType(FilledButton));
    expect(botao().onPressed, isNull);
    await tester.enterText(find.byType(TextField), 'apaga');
    await tester.pump();
    expect(botao().onPressed, isNull);
    await tester.enterText(find.byType(TextField), 'APAGAR');
    await tester.pump();
    expect(botao().onPressed, isNotNull);
  });
}
