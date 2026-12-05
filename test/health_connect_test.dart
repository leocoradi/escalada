import 'package:drift/drift.dart' hide isNull;
import 'package:drift/native.dart';
import 'package:escalada/dados/banco.dart';
import 'package:escalada/dados/diario.dart';
import 'package:escalada/dados/habitos.dart';
import 'package:escalada/dados/treinos.dart';
import 'package:escalada/dominio/treino.dart' show atividadesPadrao;
import 'package:escalada/saude/health_connect.dart';
import 'package:escalada/util/ids.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:health/health.dart';

/// Parte do Health Connect que roda sem o aparelho: o que fica pendente de
/// envio e como o lido vira registro. A troca real está no roteiro de teste
/// no aparelho (docs/15).
void main() {
  late Banco db;
  final hoje = dataLocal(DateTime.now());

  setUp(() => db = Banco(NativeDatabase.memory()));
  tearDown(() => db.close());

  Future<Map<String, String>> vinculos(String entidade) async => {
        for (final v in await (db.select(db.vinculosHc)..where((v) => v.entidade.equals(entidade))).get())
          v.registroId: v.estado
      };

  test('refeição: cada mudança nos itens sobe a versão e fica pendente', () async {
    final diario = Diario(db);
    final a = await diario.registrarRapido(dataLocal: hoje, tipo: 'almoco', kcal: 500);
    final refeicao = (await diario.observarDia(hoje).first).single.refeicao;
    expect(await vinculos('refeicao'), {refeicao.id: 'pendente'});
    expect(refeicao.versao, 2);

    await (db.update(db.vinculosHc)).write(const VinculosHcCompanion(estado: Value('enviado')));
    await diario.registrarRapido(dataLocal: hoje, tipo: 'almoco', kcal: 200);
    await diario.excluir([a]);
    expect(await vinculos('refeicao'), {refeicao.id: 'pendente'});
    final depois = await (db.select(db.refeicoes)..where((r) => r.id.equals(refeicao.id))).getSingle();
    expect(depois.versao, 4);
  });

  test('treino finalizado e água em ml ficam pendentes; outros hábitos não', () async {
    final treinos = Treinos(db);
    final s = await treinos.iniciar();
    expect(await vinculos('sessao_treino'), isEmpty); // em andamento não vai
    await treinos.finalizar(s);
    expect(await vinculos('sessao_treino'), {s: 'pendente'});

    final habitos = RepositorioHabitos(db);
    await habitos.salvar(nome: 'Água', tipo: 'quantidade', unidade: 'ml', meta: 2000, modelo: 'agua');
    await habitos.salvar(nome: 'Ler', tipo: 'sim_nao');
    final l = await habitos.situacoes(hoje);
    final agua = await habitos.registrar(l.first.habito, dataLocal: hoje, valor: 250);
    await habitos.marcar(l.last.habito, hoje, true);
    expect(await vinculos('registro_habito'), {agua: 'pendente'});
    await (db.update(db.vinculosHc)).write(const VinculosHcCompanion(estado: Value('enviado')));
    await habitos.excluirRegistros([agua]);
    expect(await vinculos('registro_habito'), {agua: 'pendente'});

    // Água de dia passado vai ao meio-dia daquele dia.
    final ontem = dataLocal(DateTime.now().subtract(const Duration(days: 1)));
    final id = await habitos.registrar(l.first.habito, dataLocal: ontem, valor: 500);
    final r = await (db.select(db.registrosHabito)..where((r) => r.id.equals(id))).getSingle();
    expect(dataLocal(r.instante), ontem);
    expect(r.instante.toLocal().hour, 12);
  });

  test('passos do Health Connect e do app: vale o maior', () async {
    final habitos = RepositorioHabitos(db);
    final id = await habitos.salvar(nome: 'Passos', tipo: 'quantidade', unidade: 'passos', meta: 8000, modelo: 'passos');
    await habitos.registrar((await habitos.situacoes(hoje)).single.habito, dataLocal: hoje, valor: 3000);
    final t = DateTime.now().toUtc();
    await db.into(db.registrosHabito).insert(RegistrosHabitoCompanion.insert(
        id: 'passos:$id:$hoje', criadoEm: t, atualizadoEm: t, habitoId: id, dataLocal: hoje, valor: 9000,
        origem: const Value('health_connect'), instante: t, fuso: '-03'));
    expect((await habitos.situacoes(hoje)).single.valor(hoje), 9000);
  });

  test('lido vira registro: sono no dia em que termina, água em ml', () {
    final sono = LidoHc(
        hcId: 's', origem: 'x', nomeOrigem: 'x', valor: 0,
        inicio: DateTime(2026, 12, 1, 23, 30), fim: DateTime(2026, 12, 2, 7, 0));
    expect(registroDoHc('sono', sono), (dataLocal: '2026-12-02', valor: 450.0, instante: DateTime(2026, 12, 2, 7)));
    final agua = LidoHc(hcId: 'a', origem: 'x', nomeOrigem: 'x', valor: 0.3, inicio: DateTime(2026, 12, 2, 9));
    expect(registroDoHc('agua', agua).valor, closeTo(300, 1e-9));
  });

  test('lido do plugin: a origem é o pacote em sourceName (sourceId vem vazio)', () {
    LidoHc lido(String pacote) => lidoDe(HealthDataPoint(
        uuid: 'u', value: NumericHealthValue(numericValue: 80), type: HealthDataType.WEIGHT,
        unit: HealthDataUnit.KILOGRAM, dateFrom: DateTime(2026), dateTo: DateTime(2026),
        sourcePlatform: HealthPlatformType.googleHealthConnect, sourceDeviceId: 'd',
        sourceId: '', sourceName: pacote));
    expect(paraImportar([lido(pacoteDoApp), lido('com.balanca')], {}, min: 20, max: 400).map((l) => l.origem),
        ['com.balanca']);
  });

  test('apaga as cópias do próprio app importadas antes da correção', () async {
    final t = DateTime.utc(2026, 12, 2, 9);
    Future<void> medida(String id, String? app) => db.into(db.medidas).insert(MedidasCompanion.insert(
        id: id, criadoEm: t, atualizadoEm: t, tipo: 'peso', valor: 80, unidade: 'kg', instante: t,
        dataLocal: '2026-12-02', fuso: '-03', origem: 'health_connect', origemApp: Value(app)));
    await medida('copia', pacoteDoApp);
    await medida('balanca', 'com.balanca');
    final habitos = RepositorioHabitos(db);
    final h = await habitos.salvar(nome: 'Água', tipo: 'quantidade', unidade: 'ml', meta: 2000, modelo: 'agua');
    Future<void> agua(String id, String origem, double ml, DateTime quando) =>
        db.into(db.registrosHabito).insert(RegistrosHabitoCompanion.insert(
            id: id, criadoEm: t, atualizadoEm: t, habitoId: h, dataLocal: '2026-12-02', valor: ml,
            origem: Value(origem), instante: quando, fuso: '-03'));
    await agua('meu', 'usuario', 250, t.add(const Duration(microseconds: 123456)));
    await agua('volta', 'health_connect', 250, t); // o HC guarda milissegundos
    await agua('outro_app', 'health_connect', 300, t.add(const Duration(hours: 1)));

    await ServicoHealthConnect(db).apagarReimportados();
    final medidas = await (db.select(db.medidas)..where((m) => m.excluidoEm.isNull())).get();
    expect(medidas.map((m) => m.id), ['balanca']);
    final regs = await (db.select(db.registrosHabito)..where((r) => r.excluidoEm.isNull())).get();
    expect(regs.map((r) => r.id).toSet(), {'meu', 'outro_app'});
  });

  test('passos: relê do último dia lido, sem passar de 30 dias nem da criação', () {
    expect(diasDePassos(inicio: '2026-11-01', hoje: '2026-12-02'), hasLength(30));
    expect(diasDePassos(inicio: '2026-11-30', hoje: '2026-12-02'), ['2026-11-30', '2026-12-01', '2026-12-02']);
    expect(diasDePassos(inicio: '2026-11-01', hoje: '2026-12-02', ultimoLido: '2026-12-01'), ['2026-12-01', '2026-12-02']);
  });

  test('tipo de refeição no Health Connect', () {
    expect(tipoDeRefeicaoHc('cafe'), MealType.BREAKFAST);
    expect(tipoDeRefeicaoHc('ceia'), MealType.SNACK);
    expect(tipoDeRefeicaoHc('outra'), MealType.UNKNOWN);
  });

  test('toda atividade do app tem tipo de treino válido no plugin', () {
    for (final a in atividadesPadrao.values) {
      expect(HealthWorkoutActivityType.values.byName(a.tipoHc).name, a.tipoHc);
    }
  });
}
