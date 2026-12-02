import 'package:drift/drift.dart' hide isNull;
import 'package:drift/native.dart';
import 'package:escalada/dados/banco.dart';
import 'package:escalada/dados/diario.dart';
import 'package:escalada/dados/habitos.dart';
import 'package:escalada/dados/treinos.dart';
import 'package:escalada/saude/health_connect.dart';
import 'package:escalada/util/ids.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:health/health.dart' show MealType;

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
}
