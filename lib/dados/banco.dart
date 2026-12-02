import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'banco.g.dart';

/// Campos comuns a toda tabela de dados do usuário (doc 02, requisito 5).
mixin RegistroDoUsuario on Table {
  TextColumn get id => text()();
  DateTimeColumn get criadoEm => dateTime()();
  DateTimeColumn get atualizadoEm => dateTime()();
  DateTimeColumn get excluidoEm => dateTime().nullable()();
  IntColumn get versao => integer().withDefault(const Constant(1))();

  @override
  Set<Column> get primaryKey => {id};
}

/// Peso e medidas corporais (doc 04). Na fase 0, só o peso é usado.
class Medidas extends Table with RegistroDoUsuario {
  TextColumn get tipo => text()(); // 'peso', 'cintura', 'gordura_pct'...
  RealColumn get valor => real()();
  TextColumn get unidade => text()(); // 'kg', 'cm', '%'
  DateTimeColumn get instante => dateTime()(); // UTC
  TextColumn get dataLocal => text()(); // AAAA-MM-DD
  TextColumn get fuso => text()();
  TextColumn get origem => text()(); // 'usuario' | 'health_connect'
  TextColumn get origemApp => text().nullable()(); // app que gravou no Health Connect
}

/// Estado de cada registro trocado com o Health Connect (doc 04).
@TableIndex(name: 'vinculo_hc_id', columns: {#hcId}, unique: true)
class VinculosHc extends Table {
  TextColumn get entidade => text()(); // 'medida', 'refeicao'...
  TextColumn get registroId => text()();
  TextColumn get hcId => text().nullable()();
  IntColumn get versaoEnviada => integer().nullable()();
  TextColumn get estado => text()(); // 'pendente'|'enviado'|'excluir'|'erro'|'importado'
  TextColumn get ultimoErro => text().nullable()();
  DateTimeColumn get atualizadoEm => dateTime()();

  @override
  Set<Column> get primaryKey => {entidade, registroId};
}

/// Pares chave/valor do app: data do último backup, versões de catálogo etc.
class AppMeta extends Table {
  TextColumn get chave => text()();
  TextColumn get valor => text()();

  @override
  Set<Column> get primaryKey => {chave};
}

@DriftDatabase(tables: [Medidas, VinculosHc, AppMeta])
class Banco extends _$Banco {
  Banco(super.e);

  /// Abre o arquivo `escalada.sqlite` cifrado com [chaveHex] (64 dígitos hex,
  /// 256 bits). Recusa abrir se o SQLite embutido não tiver cifra, para nunca
  /// gravar dado de saúde em claro por erro de build.
  factory Banco.cifrado(String chaveHex) => Banco(driftDatabase(
        name: 'escalada',
        native: DriftNativeOptions(
          setup: (db) {
            if (db.select('PRAGMA cipher').isEmpty) {
              throw StateError('SQLite sem suporte a cifra (sqlite3mc ausente).');
            }
            db.execute("PRAGMA hexkey = '$chaveHex'");
            // Falha aqui se a chave não abre o arquivo existente.
            db.select('SELECT count(*) FROM sqlite_master');
          },
        ),
      ));

  @override
  int get schemaVersion => 1;

  /// Medidas visíveis (não excluídas) de um tipo, da mais recente para a mais antiga.
  Stream<List<Medida>> observarMedidas(String tipo) => (select(medidas)
        ..where((m) => m.tipo.equals(tipo) & m.excluidoEm.isNull())
        ..orderBy([(m) => OrderingTerm.desc(m.instante)]))
      .watch();

  Future<String?> lerMeta(String chave) async =>
      (await (select(appMeta)..where((m) => m.chave.equals(chave)))
              .getSingleOrNull())
          ?.valor;

  Future<void> gravarMeta(String chave, String valor) =>
      into(appMeta).insertOnConflictUpdate(
          AppMetaCompanion.insert(chave: chave, valor: valor));
}
