import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import '../dominio/nutricao.dart' show normalizar;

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

/// Alimento por 100 g ou 100 ml (doc 04). Na fase 0, só produtos lidos por
/// código de barras no Open Food Facts; a TACO entra na fase 1.
@TableIndex(name: 'alimento_codigo_barras', columns: {#codigoBarras})
@TableIndex(name: 'alimento_nome', columns: {#nome})
class Alimentos extends Table with RegistroDoUsuario {
  TextColumn get origem => text()(); // 'taco'|'pof'|'off'|'usda'|'usuario'|'receita'
  TextColumn get origemId => text().nullable()();
  TextColumn get nome => text()();
  TextColumn get marca => text().nullable()();
  TextColumn get grupo => text().nullable()();
  TextColumn get base => text()(); // '100g' | '100ml'
  RealColumn get kcal => real().nullable()();
  RealColumn get proteinaG => real().nullable()();
  RealColumn get carboidratoG => real().nullable()();
  RealColumn get gorduraG => real().nullable()();
  RealColumn get fibraG => real().nullable()();
  RealColumn get sodioMg => real().nullable()();
  TextColumn get codigoBarras => text().nullable()();
  BoolColumn get favorito => boolean().withDefault(const Constant(false))();
  // Dado de base colaborativa fica "não conferido" até o usuário confirmar (doc 07, regra 5).
  BoolColumn get conferido => boolean().withDefault(const Constant(true))();
  TextColumn get versaoCatalogo => text().nullable()();
  // Esquema 3: nome e marca sem acento e em minúsculas, para a busca.
  TextColumn get termosBusca => text().nullable()();
  // Esquema 8: nome para mostrar ("Ovo cozido"); `nome` fica com o da TACO,
  // que a busca e as preferências comparam.
  TextColumn get nomeCurto => text().nullable()();
}

/// Medida caseira ou porção do rótulo de um alimento, em gramas (doc 04).
@DataClassName('Porcao')
@TableIndex(name: 'porcao_alimento', columns: {#alimentoId})
class Porcoes extends Table with RegistroDoUsuario {
  TextColumn get alimentoId => text().references(Alimentos, #id)();
  TextColumn get nome => text()();
  RealColumn get gramas => real()();
}

/// Meta diária com vigência (doc 07, Metas). A classe de domínio `Meta`
/// fica em lib/dominio/nutricao.dart.
@DataClassName('MetaSalva')
@TableIndex(name: 'meta_vigente_desde', columns: {#vigenteDesde})
class Metas extends Table with RegistroDoUsuario {
  TextColumn get vigenteDesde => text()(); // AAAA-MM-DD
  RealColumn get kcal => real()();
  RealColumn get proteinaG => real()();
  RealColumn get carboidratoG => real()();
  RealColumn get gorduraG => real()();
  RealColumn get toleranciaPct => real().withDefault(const Constant(10))();
}

/// Refeição de um dia (doc 04).
@DataClassName('Refeicao')
@TableIndex(name: 'refeicao_data_local', columns: {#dataLocal})
class Refeicoes extends Table with RegistroDoUsuario {
  TextColumn get tipo => text()(); // 'cafe'|'almoco'|'lanche'|'jantar'|'ceia'|'outra'
  DateTimeColumn get instante => dateTime()();
  TextColumn get dataLocal => text()();
  TextColumn get fuso => text()();
  TextColumn get observacao => text().nullable()();
}

/// Alimento registrado numa refeição, com cópia dos valores por 100 g do
/// momento do registro (doc 04). Registro rápido: sem alimento, gramas = 100
/// e o snapshot guarda os totais digitados, então a mesma fórmula vale.
@DataClassName('RegistroAlimento')
@TableIndex(name: 'registro_refeicao', columns: {#refeicaoId})
class RegistrosAlimento extends Table with RegistroDoUsuario {
  TextColumn get refeicaoId => text().references(Refeicoes, #id)();
  TextColumn get alimentoId => text().nullable().references(Alimentos, #id)();
  TextColumn get nome => text()(); // cópia do nome, para exibir mesmo se o alimento mudar
  RealColumn get quantidade => real()();
  TextColumn get unidade => text()(); // 'g'|'ml'|'porcao'|'rapido'
  TextColumn get porcaoId => text().nullable()();
  RealColumn get gramas => real()(); // quantidade na base do alimento (g ou ml)
  RealColumn get snapKcal => real().nullable()();
  RealColumn get snapProteinaG => real().nullable()();
  RealColumn get snapCarboidratoG => real().nullable()();
  RealColumn get snapGorduraG => real().nullable()();
  BoolColumn get energiaEstimada => boolean().withDefault(const Constant(false))();
}

/// Exercício do catálogo free-exercise-db (id `fed:<id original>`), atividade
/// do app (id `atividade:<chave>`) ou do usuário (doc 09). Músculos separados por vírgula; instruções por linha.
@DataClassName('Exercicio')
@TableIndex(name: 'exercicio_nome', columns: {#nome})
class Exercicios extends Table with RegistroDoUsuario {
  TextColumn get origem => text()(); // 'free-exercise-db' | 'escalada' (atividades) | 'usuario'
  TextColumn get origemId => text().nullable()();
  TextColumn get nome => text()(); // o usuário pode renomear
  TextColumn get nomeOriginal => text().nullable()();
  TextColumn get tipo => text()(); // 'forca' | 'cardio' | 'mobilidade' | 'atividade'
  TextColumn get equipamento => text().nullable()();
  TextColumn get musculosPrimarios => text().withDefault(const Constant(''))();
  TextColumn get musculosSecundarios => text().withDefault(const Constant(''))();
  TextColumn get instrucoes => text().nullable()();
  BoolColumn get oculto => boolean().withDefault(const Constant(false))();
  IntColumn get descansoS => integer().nullable()(); // null = padrão do app
  TextColumn get termosBusca => text().nullable()();
  TextColumn get versaoCatalogo => text().nullable()();
}

/// Modelo de treino (doc 06) e seus exercícios, em ordem.
@DataClassName('ModeloTreino')
class ModelosTreino extends Table with RegistroDoUsuario {
  TextColumn get nome => text()();
}

@DataClassName('ItemModelo')
@TableIndex(name: 'item_modelo_modelo', columns: {#modeloId})
class ItensModelo extends Table with RegistroDoUsuario {
  TextColumn get modeloId => text().references(ModelosTreino, #id)();
  TextColumn get exercicioId => text().references(Exercicios, #id)();
  IntColumn get ordem => integer()();
  IntColumn get seriesPlanejadas => integer().withDefault(const Constant(3))();
  IntColumn get repsAlvo => integer().nullable()();
  RealColumn get cargaAlvo => real().nullable()();
}

/// Sessão de treino; o dia é o do início (doc 09, regra 5).
@DataClassName('SessaoTreino')
@TableIndex(name: 'sessao_data_local', columns: {#dataLocal})
class SessoesTreino extends Table with RegistroDoUsuario {
  TextColumn get modeloId => text().nullable().references(ModelosTreino, #id)();
  TextColumn get nome => text()(); // nome do modelo no início, ou "Treino livre"
  DateTimeColumn get inicio => dateTime()();
  DateTimeColumn get fim => dateTime().nullable()();
  TextColumn get dataLocal => text()();
  TextColumn get fuso => text()();
  TextColumn get observacao => text().nullable()();
}

/// Série de um exercício numa sessão (doc 04 e 09).
@DataClassName('Serie')
@TableIndex(name: 'serie_sessao', columns: {#sessaoId})
@TableIndex(name: 'serie_exercicio', columns: {#exercicioId})
class Series extends Table with RegistroDoUsuario {
  TextColumn get sessaoId => text().references(SessoesTreino, #id)();
  TextColumn get exercicioId => text().references(Exercicios, #id)();
  IntColumn get ordem => integer()();
  TextColumn get tipo => text().withDefault(const Constant('trabalho'))(); // 'aquecimento'|'trabalho'|'falha'
  RealColumn get cargaKg => real().nullable()();
  IntColumn get repeticoes => integer().nullable()();
  RealColumn get rpe => real().nullable()();
  BoolColumn get concluida => boolean().withDefault(const Constant(false))();
  // Cardio simples (fase 2): duração e distância; carga e repetições ficam nulas.
  IntColumn get duracaoS => integer().nullable()();
  RealColumn get distanciaM => real().nullable()();
}

/// Receita (doc 08): prato do app (`prato:...`), receita do afrodite com
/// macros estimados (`afrodite:...`) ou do usuário. Totais da receita
/// inteira; [pesoG] é a soma dos ingredientes ou o peso final informado.
@DataClassName('Receita')
@TableIndex(name: 'receita_nome', columns: {#nome})
class Receitas extends Table with RegistroDoUsuario {
  TextColumn get origem => text()(); // 'prato_app' | 'afrodite' | 'usuario'
  TextColumn get nome => text()();
  TextColumn get tiposRefeicao => text().withDefault(const Constant(''))(); // separados por vírgula
  RealColumn get porcoes => real().withDefault(const Constant(1))();
  RealColumn get pesoG => real()();
  RealColumn get kcal => real().nullable()(); // null: algum ingrediente sem kcal
  RealColumn get proteinaG => real().nullable()();
  RealColumn get carboidratoG => real().nullable()();
  RealColumn get gorduraG => real().nullable()();
  TextColumn get modoPreparo => text().nullable()(); // um passo por linha
  TextColumn get alergenos => text().withDefault(const Constant(''))(); // separados por vírgula
  BoolColumn get estimado => boolean().withDefault(const Constant(false))();
  BoolColumn get completa => boolean().withDefault(const Constant(true))();
  BoolColumn get nuncaMostrar => boolean().withDefault(const Constant(false))();
  TextColumn get versaoCatalogo => text().nullable()();
}

/// Ingrediente de receita. Sem chave estrangeira em [alimentoId]: as
/// receitas do afrodite citam `usda:N`, que não está em `alimentos`.
@DataClassName('IngredienteReceita')
@TableIndex(name: 'ingrediente_receita_receita', columns: {#receitaId})
class IngredientesReceita extends Table with RegistroDoUsuario {
  TextColumn get receitaId => text().references(Receitas, #id)();
  TextColumn get alimentoId => text().nullable()();
  TextColumn get descricao => text()(); // linha da receita ou nome do alimento
  RealColumn get gramas => real()();
  IntColumn get ordem => integer()();
}

/// Gosto, exclusão ou alergia (doc 08, "Preferências").
@DataClassName('Preferencia')
class Preferencias extends Table with RegistroDoUsuario {
  TextColumn get alvoTipo => text()(); // 'alimento' | 'grupo' | 'termo'
  TextColumn get alvo => text()(); // id do alimento, nome do grupo ou termo
  TextColumn get rotulo => text()(); // o que a tela mostra
  TextColumn get tipo => text()(); // 'gosto' | 'excluir' | 'alergia'
}

/// Ação na tela de receitas (doc 08, "Ações na carta").
@DataClassName('AvaliacaoReceita')
@TableIndex(name: 'avaliacao_receita_chave', columns: {#receitaId, #tipoRefeicao, #dataLocal})
class AvaliacoesReceita extends Table with RegistroDoUsuario {
  TextColumn get receitaId => text().references(Receitas, #id)();
  TextColumn get tipoRefeicao => text()();
  TextColumn get acao => text()(); // 'quero' | 'agora_nao' | 'registrada'
  DateTimeColumn get instante => dateTime()();
  TextColumn get dataLocal => text()();
}

/// Hábito configurado pelo usuário (doc 13). Regras em lib/dominio/habitos.dart.
@DataClassName('Habito')
class Habitos extends Table with RegistroDoUsuario {
  TextColumn get nome => text()();
  TextColumn get icone => text().nullable()(); // chave de iconesHabito
  TextColumn get tipo => text()(); // 'quantidade' | 'duracao' | 'sim_nao'
  TextColumn get unidade => text().nullable()(); // duração: sempre minutos
  RealColumn get meta => real().nullable()();
  TextColumn get direcao => text().withDefault(const Constant('no_minimo'))(); // ou 'no_maximo'
  TextColumn get frequencia => text().withDefault(const Constant('diaria'))(); // 'dias_semana' | 'vezes_semana'
  TextColumn get diasSemana => text().withDefault(const Constant(''))(); // 1 = segunda ... 7 = domingo, por vírgula
  IntColumn get vezesSemana => integer().nullable()();
  TextColumn get fonte => text().withDefault(const Constant('manual'))(); // 'health_connect' | 'automatico'
  TextColumn get modelo => text().nullable()(); // 'agua'|'sono'|'passos'|'dieta_registrada'|'dentro_meta'|'treino'
  DateTimeColumn get arquivadoEm => dateTime().nullable()();
}

/// Valor de um hábito num dia; o dia soma os registros (doc 13).
@DataClassName('RegistroHabito')
@TableIndex(name: 'registro_habito_chave', columns: {#habitoId, #dataLocal})
class RegistrosHabito extends Table with RegistroDoUsuario {
  TextColumn get habitoId => text().references(Habitos, #id)();
  TextColumn get dataLocal => text()();
  RealColumn get valor => real()(); // unidade do hábito, minutos ou 1
  RealColumn get metaVigente => real().nullable()();
  TextColumn get origem => text().withDefault(const Constant('usuario'))(); // ou 'health_connect'
  DateTimeColumn get instante => dateTime()();
  TextColumn get fuso => text()();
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

@DriftDatabase(tables: [
  Medidas, VinculosHc, AppMeta, Alimentos, Porcoes, Metas, Refeicoes, RegistrosAlimento,
  Exercicios, ModelosTreino, ItensModelo, SessoesTreino, Series,
  Receitas, IngredientesReceita, Preferencias, AvaliacoesReceita,
  Habitos, RegistrosHabito,
])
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

  /// Histórico do esquema em drift_schemas/. Toda versão nova tem migração
  /// e teste em test/migracoes_test.dart (doc 04, "Versionamento do esquema").
  @override
  int get schemaVersion => 8;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onUpgrade: (m, de, para) async {
          if (de < 2) {
            await m.createTable(alimentos);
            await m.createTable(porcoes);
            await m.createIndex(alimentoCodigoBarras);
            await m.createIndex(alimentoNome);
            await m.createIndex(porcaoAlimento);
          }
          if (de < 3) {
            // Em v2 a coluna ainda não existia; no caminho v1 → v3 o createTable
            // acima já a criou.
            if (de == 2) {
              await m.addColumn(alimentos, alimentos.termosBusca);
              for (final r in await customSelect('SELECT id, nome, marca FROM alimentos').get()) {
                await customUpdate('UPDATE alimentos SET termos_busca = ? WHERE id = ?',
                    variables: [
                      Variable(termosDeBusca(r.read<String>('nome'), r.read<String?>('marca'))),
                      Variable(r.read<String>('id')),
                    ]);
              }
            }
            await m.createTable(metas);
            await m.createTable(refeicoes);
            await m.createTable(registrosAlimento);
            await m.createIndex(metaVigenteDesde);
            await m.createIndex(refeicaoDataLocal);
            await m.createIndex(registroRefeicao);
          }
          if (de < 4) {
            for (final TableInfo t in [exercicios, modelosTreino, itensModelo, sessoesTreino, series]) {
              await m.createTable(t);
            }
            for (final i in [exercicioNome, itemModeloModelo, sessaoDataLocal, serieSessao, serieExercicio]) {
              await m.createIndex(i);
            }
          }
          if (de < 5) {
            for (final TableInfo t in [receitas, ingredientesReceita, preferencias, avaliacoesReceita]) {
              await m.createTable(t);
            }
            for (final i in [receitaNome, ingredienteReceitaReceita, avaliacaoReceitaChave]) {
              await m.createIndex(i);
            }
          }
          if (de < 6) {
            await m.createTable(habitos);
            await m.createTable(registrosHabito);
            await m.createIndex(registroHabitoChave);
          }
          // Antes de v4 a tabela de séries nasce já com as colunas, no createTable acima.
          if (de >= 4 && de < 7) {
            await m.addColumn(series, series.duracaoS);
            await m.addColumn(series, series.distanciaM);
          }
          // Antes de v2 a tabela de alimentos nasce já com a coluna.
          if (de >= 2 && de < 8) await m.addColumn(alimentos, alimentos.nomeCurto);
        },
        beforeOpen: (d) async {
          await customStatement('PRAGMA foreign_keys = ON');
        },
      );

  /// Medidas visíveis (não excluídas) de um tipo, da mais recente para a mais antiga.
  Stream<List<Medida>> observarMedidas(String tipo) => (select(medidas)
        ..where((m) => m.tipo.equals(tipo) & m.excluidoEm.isNull())
        ..orderBy([(m) => OrderingTerm.desc(m.instante)]))
      .watch();

  Future<String?> lerMeta(String chave) async =>
      (await (select(appMeta)..where((m) => m.chave.equals(chave)))
              .getSingleOrNull())
          ?.valor;

  /// Registro a enviar, substituir ou apagar no Health Connect na próxima
  /// troca (doc 02, regras 1 e 4). [entidade]: 'medida', 'refeicao',
  /// 'sessao_treino' ou 'registro_habito'.
  Future<void> marcarPendenteHc(String entidade, String registroId) =>
      into(vinculosHc).insertOnConflictUpdate(VinculosHcCompanion.insert(
        entidade: entidade,
        registroId: registroId,
        estado: 'pendente',
        atualizadoEm: DateTime.now().toUtc(),
      ));

  Future<void> gravarMeta(String chave, String valor) =>
      into(appMeta).insertOnConflictUpdate(
          AppMetaCompanion.insert(chave: chave, valor: valor));
}

/// Nome e marca sem acento e em minúsculas (doc 06, "Buscar alimento").
String termosDeBusca(String nome, String? marca) =>
    normalizar(marca == null ? nome : '$nome $marca');

/// Nome para mostrar: o curto quando há (TACO), senão o nome. Busca e
/// preferências usam `nome`.
extension NomeParaMostrar on Alimento {
  String get exibicao => nomeCurto ?? nome;
}
