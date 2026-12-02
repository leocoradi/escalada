import 'package:drift/native.dart';
import 'package:escalada/dados/banco.dart';
import 'package:escalada/dados/diario.dart';
import 'package:escalada/dados/habitos.dart';
import 'package:escalada/dados/metas.dart';
import 'package:escalada/dados/treinos.dart';
import 'package:escalada/dominio/habitos.dart';
import 'package:escalada/dominio/nutricao.dart';
import 'package:escalada/util/ids.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late Banco db;
  late RepositorioHabitos repo;
  final hoje = dataLocal(DateTime.now());

  setUp(() {
    db = Banco(NativeDatabase.memory());
    repo = RepositorioHabitos(db);
  });
  tearDown(() => db.close());

  Future<SituacaoHabito> situacao(String id) async =>
      (await repo.situacoes(hoje)).singleWhere((s) => s.habito.id == id);

  test('quantidade soma o dia e guarda a meta; editar a meta vale para hoje', () async {
    final id = await repo.salvar(nome: 'Água', tipo: 'quantidade', unidade: 'ml', meta: 2000, modelo: 'agua');
    var s = await situacao(id);
    await repo.registrar(s.habito, dataLocal: hoje, valor: 1500);
    final desfazer = await repo.registrar(s.habito, dataLocal: hoje, valor: 500);
    s = await situacao(id);
    expect(s.valor(hoje), 2000);
    expect(s.estado(hoje), EstadoDia.cumprido);
    expect(s.seq, (atual: 1, melhor: 1));
    expect((await repo.registrosDoDia(id, hoje)).map((r) => r.metaVigente), [2000, 2000]);

    await repo.excluirRegistros([desfazer]);
    expect((await situacao(id)).estado(hoje), EstadoDia.aberto);
    await repo.salvar(id: id, nome: 'Água', tipo: 'quantidade', unidade: 'ml', meta: 1500);
    s = await situacao(id);
    expect(s.estado(hoje), EstadoDia.cumprido);
    expect(s.habito.versao, 2);

    expect(() => repo.salvar(nome: 'x', tipo: 'quantidade'), throwsArgumentError);
    expect(() => repo.salvar(nome: ' ', tipo: 'sim_nao'), throwsArgumentError);
  });

  test('sim/não marca e desmarca; arquivar e excluir', () async {
    final id = await repo.salvar(
        nome: 'Alongar', tipo: 'sim_nao', frequencia: 'dias_semana', diasSemana: {5, 1, 3}, icone: 'yoga');
    var s = await situacao(id);
    expect(s.habito.diasSemana, '1,3,5');
    expect(await repo.marcar(s.habito, hoje, true), hasLength(1));
    expect(await repo.marcar(s.habito, hoje, true), isEmpty); // já marcado
    expect((await situacao(id)).valor(hoje), 1);
    final tirados = await repo.marcar(s.habito, hoje, false);
    expect((await situacao(id)).valor(hoje), 0);
    await repo.restaurar(tirados);
    expect((await situacao(id)).valor(hoje), 1);

    await repo.arquivar(id, true);
    expect((await situacao(id)).habito.arquivadoEm, isNotNull);
    await repo.excluir(id);
    expect(await repo.situacoes(hoje), isEmpty);
    expect(await repo.registrosDoDia(id, hoje), isEmpty);
  });

  test('automáticos seguem diário, meta e treino, e não aceitam registro', () async {
    final dieta = await repo.salvar(nome: 'Dieta registrada', tipo: 'sim_nao', fonte: 'automatico', modelo: 'dieta_registrada');
    final naMeta = await repo.salvar(nome: 'Na meta', tipo: 'sim_nao', fonte: 'automatico', modelo: 'dentro_meta');
    final treino = await repo.salvar(
        nome: 'Treino', tipo: 'sim_nao', fonte: 'automatico', modelo: 'treino', frequencia: 'vezes_semana', vezesSemana: 3);
    final emissoes = <List<SituacaoHabito>>[];
    final sub = repo.observar(hoje).listen(emissoes.add);

    final diario = Diario(db);
    final r = await diario.registrarRapido(dataLocal: hoje, tipo: 'almoco', kcal: 1950);
    expect((await situacao(dieta)).valor(hoje), 1);
    expect((await situacao(naMeta)).valor(hoje), 0); // sem meta
    await RepositorioMetas(db).definir(
        Meta(vigenteDesde: hoje, kcal: 2000, proteinaG: 150, carboidratoG: 200, gorduraG: 67));
    expect((await situacao(naMeta)).valor(hoje), 1);
    await diario.excluir([r]); // regra 6: some com a única refeição
    expect((await situacao(dieta)).valor(hoje), 0);

    final treinos = Treinos(db);
    final sessao = await treinos.iniciar();
    expect((await situacao(treino)).valor(hoje), 0); // em andamento não conta
    await treinos.finalizar(sessao);
    expect((await situacao(treino)).valor(hoje), 1);

    await pumpEventQueue();
    expect(emissoes.length, greaterThan(1));
    await sub.cancel();
    final h = (await situacao(dieta)).habito;
    await expectLater(repo.registrar(h, dataLocal: hoje, valor: 1), throwsArgumentError);
    expect(() => repo.salvar(nome: 'x', tipo: 'quantidade', meta: 1, fonte: 'automatico'), throwsArgumentError);
  });
}
