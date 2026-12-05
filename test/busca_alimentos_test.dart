import 'dart:convert';
import 'dart:io';

import 'package:drift/native.dart';
import 'package:escalada/dados/alimentos.dart';
import 'package:escalada/dados/banco.dart';
import 'package:escalada/dados/catalogo.dart';
import 'package:escalada/dados/diario.dart';
import 'package:escalada/dados/receitas.dart';
import 'package:escalada/telas/adicionar_alimento_tela.dart' show porcaoDoRegistro;
import 'package:flutter_test/flutter_test.dart';

/// Ordem da busca e lista de recentes (doc 03, fluxo 1), com a TACO de verdade.
void main() {
  late Banco db;
  late RepositorioAlimentos alimentos;
  late Diario diario;

  setUp(() async {
    db = Banco(NativeDatabase.memory());
    alimentos = RepositorioAlimentos(db);
    diario = Diario(db);
    await Catalogo(db).garantir((c) => File(c).readAsString());
  });
  tearDown(() => db.close());

  Future<String> registrar(String id, double g) async =>
      diario.registrar(dataLocal: '2026-12-05', tipo: 'almoco', alimento: (await alimentos.porId(id))!, quantidade: g);
  List<String> nomes(List<Alimento> l) => [for (final a in l) a.nome];

  test('sem histórico, o alimento-base vem antes dos pratos', () async {
    final l = nomes(await alimentos.buscar('arroz'));
    expect(l.first, startsWith('Arroz, '));
    expect(l.indexOf('Arroz, tipo 1, cozido'), lessThan(l.indexOf('Arroz carreteiro')));
    expect(l.indexOf('Arroz carreteiro'), lessThan(l.indexOf('Bolinho de arroz')));
  });

  test('o mais registrado nos últimos 90 dias sobe; favorito continua na frente', () async {
    await registrar('taco:3', 150);
    await registrar('taco:3', 120);
    expect(nomes(await alimentos.buscar('arroz')).first, 'Arroz, tipo 1, cozido');

    // Fora da janela de 90 dias o uso não conta.
    final depois = DateTime.now().add(const Duration(days: 91));
    expect(nomes(await alimentos.buscar('arroz', agora: depois)).first, isNot('Arroz, tipo 1, cozido'));

    final carreteiro = (await alimentos.buscar('carreteiro')).single;
    await alimentos.definirFavorito(carreteiro, true);
    expect(nomes(await alimentos.buscar('arroz')).take(2), ['Arroz carreteiro', 'Arroz, tipo 1, cozido']);
  });

  test('registro excluído não conta como uso', () async {
    final id = await registrar('taco:3', 150);
    await diario.excluir([id]);
    expect(nomes(await alimentos.buscar('arroz')).first, isNot('Arroz, tipo 1, cozido'));
  });

  test('recentes: um por alimento, com o último registro não excluído', () async {
    await registrar('taco:3', 150);
    final ultimo = await registrar('taco:3', 200);
    await registrar('taco:53', 50);
    var l = await alimentos.observarRecentes().first;
    expect([for (final r in l) (r.alimento.id, r.ultimo.quantidade)], [('taco:53', 50.0), ('taco:3', 200.0)]);

    await diario.excluir([ultimo]);
    l = await alimentos.observarRecentes().first;
    expect(l.last.ultimo.quantidade, 150);
    expect((await alimentos.ultimoRegistro('taco:3'))!.quantidade, 150);
  });

  test('repetir registro em porção apagada usa as gramas', () async {
    final pao = (await alimentos.porId('taco:53'))!;
    final unidade = (await alimentos.porcoesDe(pao.id)).first;
    final id = await diario.registrar(
        dataLocal: '2026-12-05', tipo: 'cafe', alimento: pao, quantidade: 2, porcao: unidade);
    final r = (await (db.select(db.registrosAlimento)..where((x) => x.id.equals(id))).getSingle());
    expect(porcaoDoRegistro(r, [unidade]), (2.0, unidade));
    expect(porcaoDoRegistro(r, const []), (unidade.gramas * 2, null));
  });

  test('nome curto: mostra "Ovo cozido", busca pelo curto e a alergia ainda olha o nome da TACO', () async {
    final ovo = (await alimentos.porId('taco:488'))!;
    expect((ovo.exibicao, ovo.nome), ('Ovo cozido', 'Ovo, de galinha, inteiro, cozido/10minutos'));
    expect((await alimentos.buscar('mandioquinha')).map((a) => a.id), contains('taco:86'));
    final id = await registrar('taco:488', 100);
    expect((await (db.select(db.registrosAlimento)..where((r) => r.id.equals(id))).getSingle()).nome, 'Ovo cozido');
    // "Pão francês" não diz trigo; quem tem alergia a trigo continua avisado.
    final pao = (await alimentos.porId('taco:53'))!;
    expect(pao.exibicao, 'Pão francês');
    await RepositorioReceitas(db).adicionarPreferencia(alvoTipo: 'termo', alvo: 'trigo', rotulo: 'trigo', tipo: 'alergia');
    expect((await RepositorioReceitas(db).bloqueioDe(pao))?.tipo, 'alergia');
  });

  test('dados/alimentos_nomes_curtos.json: ids existem e nomes não se repetem', () {
    final taco = jsonDecode(File('dados/alimentos_taco.json').readAsStringSync()) as Map<String, Object?>;
    final ids = {for (final a in (taco['alimentos'] as List).cast<Map<String, Object?>>()) a['id']};
    final curtos = (jsonDecode(File('dados/alimentos_nomes_curtos.json').readAsStringSync()) as Map)['nomes'] as Map;
    expect(curtos.keys.where((k) => !ids.contains(k)), isEmpty);
    expect(curtos.values.toSet(), hasLength(curtos.length));
  });
}

