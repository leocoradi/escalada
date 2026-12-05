import 'package:drift/drift.dart' hide isNull;
import 'package:drift_dev/api/migrations_native.dart';
import 'package:escalada/dados/banco.dart';
import 'package:flutter_test/flutter_test.dart';

import 'generated_migrations/schema.dart';
import 'generated_migrations/schema_v1.dart' as v1;
import 'generated_migrations/schema_v2.dart' as v2;
import 'generated_migrations/schema_v3.dart' as v3;
import 'generated_migrations/schema_v4.dart' as v4;
import 'generated_migrations/schema_v5.dart' as v5;
import 'generated_migrations/schema_v6.dart' as v6;
import 'generated_migrations/schema_v7.dart' as v7;

/// Cada versão do esquema migra para a atual e o resultado bate com o
/// snapshot em drift_schemas/ (gere com `dart run drift_dev schema dump`).
void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late SchemaVerifier verificador;

  setUpAll(() => verificador = SchemaVerifier(GeneratedHelper()));

  test('v1 → atual cria as tabelas novas e mantém os pesos', () async {
    final esquema = await verificador.schemaAt(1);
    final antigo = v1.DatabaseAtV1(esquema.newConnection());
    await antigo.customStatement(
        "INSERT INTO medidas (id, criado_em, atualizado_em, versao, tipo, valor, unidade, "
        "instante, data_local, fuso, origem) VALUES ('p1', '2026-12-01T10:00:00.000Z', "
        "'2026-12-01T10:00:00.000Z', 1, 'peso', 82.4, 'kg', '2026-12-01T10:00:00.000Z', "
        "'2026-12-01', '-03', 'usuario')");
    await antigo.close();

    final db = Banco(esquema.newConnection());
    await verificador.migrateAndValidate(db, db.schemaVersion);
    final pesos = await db.select(db.medidas).get();
    expect(pesos.single.valor, 82.4);
    expect(await db.select(db.alimentos).get(), isEmpty);
    await db.close();
  });

  test('v2 → atual acrescenta termos de busca e mantém os alimentos', () async {
    final esquema = await verificador.schemaAt(2);
    final antigo = v2.DatabaseAtV2(esquema.newConnection());
    await antigo.customStatement(
        "INSERT INTO alimentos (id, criado_em, atualizado_em, versao, origem, nome, base) "
        "VALUES ('a1', '2026-12-01T10:00:00.000Z', '2026-12-01T10:00:00.000Z', 1, 'off', "
        "'Iogurte Natural', '100g')");
    await antigo.close();

    final db = Banco(esquema.newConnection());
    await verificador.migrateAndValidate(db, db.schemaVersion);
    final a = await db.select(db.alimentos).getSingle();
    expect(a.nome, 'Iogurte Natural');
    expect(a.termosBusca, 'iogurte natural');
    expect(await db.select(db.metas).get(), isEmpty);
    await db.close();
  });

  test('v3 → atual cria as tabelas de treino e mantém as metas', () async {
    final esquema = await verificador.schemaAt(3);
    final antigo = v3.DatabaseAtV3(esquema.newConnection());
    await antigo.customStatement(
        "INSERT INTO metas (id, criado_em, atualizado_em, versao, vigente_desde, kcal, "
        "proteina_g, carboidrato_g, gordura_g, tolerancia_pct) VALUES ('m1', "
        "'2026-12-01T10:00:00.000Z', '2026-12-01T10:00:00.000Z', 1, '2026-12-01', 2000, "
        "150, 200, 67, 10)");
    await antigo.close();

    final db = Banco(esquema.newConnection());
    await verificador.migrateAndValidate(db, db.schemaVersion);
    expect((await db.select(db.metas).getSingle()).kcal, 2000);
    expect(await db.select(db.series).get(), isEmpty);
    await db.close();
  });

  test('v4 → atual cria as tabelas de receitas e mantém o treino', () async {
    final esquema = await verificador.schemaAt(4);
    final antigo = v4.DatabaseAtV4(esquema.newConnection());
    await antigo.customStatement(
        "INSERT INTO sessoes_treino (id, criado_em, atualizado_em, versao, nome, inicio, "
        "data_local, fuso) VALUES ('s1', '2026-12-01T10:00:00.000Z', "
        "'2026-12-01T10:00:00.000Z', 1, 'Treino A', '2026-12-01T10:00:00.000Z', '2026-12-01', '-03')");
    await antigo.close();

    final db = Banco(esquema.newConnection());
    await verificador.migrateAndValidate(db, db.schemaVersion);
    expect((await db.select(db.sessoesTreino).getSingle()).nome, 'Treino A');
    expect(await db.select(db.receitas).get(), isEmpty);
    expect(await db.select(db.preferencias).get(), isEmpty);
    await db.close();
  });

  test('v5 → atual cria as tabelas de hábitos e mantém as preferências', () async {
    final esquema = await verificador.schemaAt(5);
    final antigo = v5.DatabaseAtV5(esquema.newConnection());
    await antigo.customStatement(
        "INSERT INTO preferencias (id, criado_em, atualizado_em, versao, alvo_tipo, alvo, rotulo, tipo) "
        "VALUES ('p1', '2026-12-01T10:00:00.000Z', '2026-12-01T10:00:00.000Z', 1, 'termo', 'coentro', "
        "'coentro', 'excluir')");
    await antigo.close();

    final db = Banco(esquema.newConnection());
    await verificador.migrateAndValidate(db, db.schemaVersion);
    expect((await db.select(db.preferencias).getSingle()).alvo, 'coentro');
    expect(await db.select(db.habitos).get(), isEmpty);
    expect(await db.select(db.registrosHabito).get(), isEmpty);
    await db.close();
  });

  test('v6 → atual acrescenta duração e distância às séries e mantém as antigas', () async {
    final esquema = await verificador.schemaAt(6);
    final antigo = v6.DatabaseAtV6(esquema.newConnection());
    const t = "'2026-12-01T10:00:00.000Z'";
    await antigo.customStatement(
        'INSERT INTO exercicios (id, criado_em, atualizado_em, versao, origem, nome, tipo) '
        "VALUES ('e1', $t, $t, 1, 'usuario', 'Agachamento', 'forca')");
    await antigo.customStatement(
        'INSERT INTO sessoes_treino (id, criado_em, atualizado_em, versao, nome, inicio, data_local, fuso) '
        "VALUES ('s1', $t, $t, 1, 'Treino A', $t, '2026-12-01', '-03')");
    await antigo.customStatement(
        'INSERT INTO series (id, criado_em, atualizado_em, versao, sessao_id, exercicio_id, ordem, carga_kg, repeticoes) '
        "VALUES ('x1', $t, $t, 1, 's1', 'e1', 0, 80, 5)");
    await antigo.close();

    final db = Banco(esquema.newConnection());
    await verificador.migrateAndValidate(db, db.schemaVersion);
    final x = await db.select(db.series).getSingle();
    expect((x.cargaKg, x.repeticoes, x.duracaoS, x.distanciaM), (80, 5, null, null));
    await db.close();
  });

  test('v7 → atual acrescenta o nome curto aos alimentos e mantém os antigos', () async {
    final esquema = await verificador.schemaAt(7);
    final antigo = v7.DatabaseAtV7(esquema.newConnection());
    await antigo.customStatement(
        "INSERT INTO alimentos (id, criado_em, atualizado_em, versao, origem, nome, base, favorito) "
        "VALUES ('taco:488', '2026-12-01T10:00:00.000Z', '2026-12-01T10:00:00.000Z', 1, 'taco', "
        "'Ovo, de galinha, inteiro, cozido/10minutos', '100g', 1)");
    await antigo.close();

    final db = Banco(esquema.newConnection());
    await verificador.migrateAndValidate(db, db.schemaVersion);
    final a = await db.select(db.alimentos).getSingle();
    expect((a.nome, a.nomeCurto, a.favorito, a.exibicao), ('Ovo, de galinha, inteiro, cozido/10minutos', null, true,
        'Ovo, de galinha, inteiro, cozido/10minutos'));
    await db.close();
  });
}
