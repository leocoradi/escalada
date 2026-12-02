import 'dart:io';

import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:escalada/backup/backup.dart';
import 'package:escalada/dados/alimentos.dart';
import 'package:escalada/dados/banco.dart';
import 'package:escalada/dados/medidas.dart';
import 'package:escalada/externo/open_food_facts.dart';
import 'package:escalada/saude/health_connect.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late Banco db;
  late RepositorioMedidas pesos;

  setUp(() {
    db = Banco(NativeDatabase.memory());
    pesos = RepositorioMedidas(db);
  });
  tearDown(() => db.close());

  Future<List<VinculosHcData>> vinculos() => db.select(db.vinculosHc).get();

  test('medidas: % de gordura vai para o Health Connect, cintura não; faixa por tipo', () async {
    await pesos.registrar(18.5, DateTime(2026, 12, 2, 7), tipo: 'gordura_pct');
    await pesos.registrar(84, DateTime(2026, 12, 2, 7), tipo: 'cintura');
    expect((await pesos.observar('gordura_pct').first).single.unidade, '%');
    expect((await pesos.observar('cintura').first).single.unidade, 'cm');
    expect(await pesos.observarTodas().first, hasLength(2));
    final v = await vinculos();
    expect(v.single.registroId, (await pesos.observar('gordura_pct').first).single.id);

    expect(() => pesos.registrar(1, DateTime(2026, 12, 2), tipo: 'gordura_pct'), throwsArgumentError);
    expect(() => pesos.registrar(84, DateTime(2026, 12, 2), tipo: 'pescoco'), throwsArgumentError);
    expect(() => pesos.registrar(10, DateTime(2026, 12, 2)), throwsArgumentError); // peso abaixo de 20 kg
  });

  test('registrar, editar e excluir mantêm um único vínculo pendente', () async {
    await pesos.registrar(82.4, DateTime(2026, 12, 2, 7, 30));
    var m = (await pesos.observar().first).single;
    expect(m.dataLocal, '2026-12-02');
    expect((await vinculos()).single.estado, 'pendente');

    await pesos.editar(m, 81.9, m.instante);
    m = (await pesos.observar().first).single;
    expect(m.valor, 81.9);
    expect(m.versao, 2);

    await pesos.excluir(m);
    expect(await pesos.observar().first, isEmpty);
    final v = await vinculos();
    expect(v, hasLength(1)); // o mesmo vínculo, para apagar no Health Connect
    expect(v.single.estado, 'pendente');
  });

  test('recusa peso fora da faixa e edição de peso importado', () async {
    expect(() => pesos.registrar(5, DateTime.now()), throwsArgumentError);
    expect(() => pesos.registrar(double.nan, DateTime.now()), throwsArgumentError);
    await db.into(db.medidas).insert(MedidasCompanion.insert(
          id: 'x',
          criadoEm: DateTime.now(),
          atualizadoEm: DateTime.now(),
          tipo: 'peso',
          valor: 80,
          unidade: 'kg',
          instante: DateTime.now(),
          dataLocal: '2026-12-01',
          fuso: '-03',
          origem: 'health_connect',
        ));
    final m = (await pesos.observar().first).single;
    expect(() => pesos.editar(m, 79, DateTime.now()), throwsStateError);
  });

  test('importação ignora o próprio app, repetidos e valores inválidos', () {
    LidoHc p(String id, String origem, double kg) =>
        LidoHc(hcId: id, origem: origem, nomeOrigem: origem, valor: kg, inicio: DateTime(2026));
    final r = paraImportar(min: RepositorioMedidas.faixaKg.min, max: RepositorioMedidas.faixaKg.max, [
      p('1', 'com.balanca', 80), // novo
      p('2', pacoteDoApp, 81), // gravado pelo Escalada
      p('3', 'com.balanca', 82), // já importado antes
      p('4', 'com.balanca', 900), // fora da faixa
      p('1', 'com.balanca', 80), // repetido na mesma leitura
    ], {'3'});
    expect(r.map((e) => e.hcId), ['1']);
  });

  test('backup restaura os dados e devolve registros do app como pendentes',
      () async {
    await pesos.registrar(82.4, DateTime(2026, 12, 1));
    await pesos.registrar(82.0, DateTime(2026, 12, 2));
    await (db.update(db.vinculosHc)).write(
        const VinculosHcCompanion(estado: Value('enviado')));

    final backup = Backup(db);
    // A exportação real usa 600 mil iterações; aqui o custo é aceitável (~2 s).
    final arquivo = await backup.exportar('senha-de-teste-longa');
    final resumo = await backup.abrir(arquivo, 'senha-de-teste-longa');
    expect(resumo.pesos, 2);

    await pesos.registrar(90, DateTime(2026, 12, 3)); // some na restauração
    final tmp = Directory.systemTemp.createTempSync();
    await backup.restaurar(resumo, 'senha-de-teste-longa', tmp);
    expect(File('${tmp.path}/antes-da-restauracao.escalada').existsSync(), isTrue);

    final lista = await pesos.observar().first;
    expect(lista.map((m) => m.valor), [82.0, 82.4]);
    expect((await vinculos()).map((v) => v.estado).toSet(), {'pendente'});
  }, timeout: const Timeout(Duration(minutes: 2)));

  test('produto do Open Food Facts vira alimento não conferido com porção, '
      'e entra no backup', () async {
    final repo = RepositorioAlimentos(db);
    const p = ProdutoOff(
        codigo: '7891000100103', nome: 'Biscoito', base: '100g',
        kcal: 500, proteinaG: 10, carboidratoG: 60, gorduraG: 20,
        porcaoNome: '30 g', porcaoG: 30);
    final a = await repo.salvarDoOff(p);
    expect(a.conferido, isFalse);
    expect((await repo.porCodigo('7891000100103'))!.id, a.id);
    expect((await db.select(db.porcoes).get()).single.gramas, 30);
    expect(await repo.observarContagemOff().first, (total: 1, completos: 1));

    final backup = Backup(db);
    final resumo =
        await backup.abrir(await backup.exportar('senha-de-teste-longa'), 'senha-de-teste-longa');
    expect(resumo.alimentos, 1);
    await backup.restaurar(resumo, 'senha-de-teste-longa', Directory.systemTemp.createTempSync());
    expect((await db.select(db.porcoes).get()).single.alimentoId, a.id);
  }, timeout: const Timeout(Duration(minutes: 2)));
}
