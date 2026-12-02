import 'package:drift/drift.dart' hide isNull;
import 'package:drift_dev/api/migrations_native.dart';
import 'package:escalada/dados/banco.dart';
import 'package:flutter_test/flutter_test.dart';

import 'generated_migrations/schema.dart';
import 'generated_migrations/schema_v1.dart' as v1;
import 'generated_migrations/schema_v2.dart' as v2;
import 'generated_migrations/schema_v3.dart' as v3;

/// Cada versão do esquema migra para a atual e o resultado bate com o
/// snapshot em drift_schemas/ (gere com `dart run drift_dev schema dump`).
void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late SchemaVerifier verificador;

  setUpAll(() => verificador = SchemaVerifier(GeneratedHelper()));

  test('v1 → v4 cria as tabelas novas e mantém os pesos', () async {
    final esquema = await verificador.schemaAt(1);
    final antigo = v1.DatabaseAtV1(esquema.newConnection());
    await antigo.customStatement(
        "INSERT INTO medidas (id, criado_em, atualizado_em, versao, tipo, valor, unidade, "
        "instante, data_local, fuso, origem) VALUES ('p1', '2026-12-01T10:00:00.000Z', "
        "'2026-12-01T10:00:00.000Z', 1, 'peso', 82.4, 'kg', '2026-12-01T10:00:00.000Z', "
        "'2026-12-01', '-03', 'usuario')");
    await antigo.close();

    final db = Banco(esquema.newConnection());
    await verificador.migrateAndValidate(db, 4);
    final pesos = await db.select(db.medidas).get();
    expect(pesos.single.valor, 82.4);
    expect(await db.select(db.alimentos).get(), isEmpty);
    await db.close();
  });

  test('v2 → v4 acrescenta termos de busca e mantém os alimentos', () async {
    final esquema = await verificador.schemaAt(2);
    final antigo = v2.DatabaseAtV2(esquema.newConnection());
    await antigo.customStatement(
        "INSERT INTO alimentos (id, criado_em, atualizado_em, versao, origem, nome, base) "
        "VALUES ('a1', '2026-12-01T10:00:00.000Z', '2026-12-01T10:00:00.000Z', 1, 'off', "
        "'Iogurte Natural', '100g')");
    await antigo.close();

    final db = Banco(esquema.newConnection());
    await verificador.migrateAndValidate(db, 4);
    final a = await db.select(db.alimentos).getSingle();
    expect(a.nome, 'Iogurte Natural');
    expect(a.termosBusca, 'iogurte natural');
    expect(await db.select(db.metas).get(), isEmpty);
    await db.close();
  });

  test('v3 → v4 cria as tabelas de treino e mantém as metas', () async {
    final esquema = await verificador.schemaAt(3);
    final antigo = v3.DatabaseAtV3(esquema.newConnection());
    await antigo.customStatement(
        "INSERT INTO metas (id, criado_em, atualizado_em, versao, vigente_desde, kcal, "
        "proteina_g, carboidrato_g, gordura_g, tolerancia_pct) VALUES ('m1', "
        "'2026-12-01T10:00:00.000Z', '2026-12-01T10:00:00.000Z', 1, '2026-12-01', 2000, "
        "150, 200, 67, 10)");
    await antigo.close();

    final db = Banco(esquema.newConnection());
    await verificador.migrateAndValidate(db, 4);
    expect((await db.select(db.metas).getSingle()).kcal, 2000);
    expect(await db.select(db.series).get(), isEmpty);
    await db.close();
  });
}
