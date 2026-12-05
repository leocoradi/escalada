import 'dart:convert';
import 'dart:io';

import 'package:drift/native.dart';
import 'package:escalada/backup/backup.dart';
import 'package:escalada/dados/alimentos.dart';
import 'package:escalada/dados/banco.dart';
import 'package:escalada/dados/catalogo.dart';
import 'package:escalada/dados/diario.dart';
import 'package:escalada/dados/metas.dart';
import 'package:escalada/dominio/calculo_meta.dart';
import 'package:escalada/dominio/nutricao.dart';
import 'package:flutter_test/flutter_test.dart';

/// Trecho no formato de dados/alimentos_taco.json e medidas_caseiras.json.
String taco({double kcalArroz = 128}) => jsonEncode({
      'alimentos': [
        {
          'id': 'taco:3', 'origem_id': 3, 'versao_catalogo': 'TACO 4a ed. 2011',
          'descricao': 'Arroz, tipo 1, cozido', 'grupo': 'Cereais e derivados',
          'unidade_base': 'g', 'energia_kcal': kcalArroz, 'proteina_g': 2.5,
          'carboidrato_g': 28.1, 'gordura_g': 0.2, 'fibra_g': 1.6, 'sodio_mg': 1,
        },
        {
          'id': 'taco:450', 'origem_id': 450, 'descricao': 'Iogurte, sabor abacaxi',
          'unidade_base': 'g', 'energia_kcal': null, 'proteina_g': null,
          'carboidrato_g': null, 'gordura_g': null,
        },
        {
          'id': 'taco:53', 'origem_id': 53, 'descricao': 'Pão, trigo, francês',
          'unidade_base': 'g', 'energia_kcal': 300, 'proteina_g': 8,
          'carboidrato_g': 58.6, 'gordura_g': 3.1,
        },
      ],
    });

const medidas = '''{"ingredientes": [
  {"chave": "pao frances", "alimento_id": "taco:53", "unidades": {"unidade": [50, "POF"]}},
  {"chave": "pao", "alimento_id": "taco:53", "unidades": {"unidade": [60, "outra"], "fatia": [25, "x"]}},
  {"chave": "arroz", "alimento_id": "taco:3", "g_por_ml": 0.8, "unidades": {}},
  {"chave": "sem alimento", "alimento_id": null, "unidades": {"lata": [395, "x"]}}
]}''';

void main() {
  late Banco db;
  late RepositorioAlimentos alimentos;
  late Diario diario;

  setUp(() async {
    db = Banco(NativeDatabase.memory());
    alimentos = RepositorioAlimentos(db);
    diario = Diario(db);
    await Catalogo(db).importar(taco(), medidas);
  });
  tearDown(() => db.close());

  test('catálogo: porções das medidas e reimportação mantém favorito', () async {
    final porcoes = await alimentos.porcoesDe('taco:53');
    expect([for (final p in porcoes) '${p.nome} ${p.gramas}'],
        ['fatia 25.0', 'unidade 50.0']); // a primeira chave vale
    final arroz = await alimentos.porcoesDe('taco:3');
    expect([for (final p in arroz) '${p.nome} ${p.gramas}'],
        ['colher de sopa 12.0', 'xícara 192.0']);

    await alimentos.definirFavorito((await alimentos.porId('taco:3'))!, true);
    await Catalogo(db).importar(taco(kcalArroz: 130), medidas);
    final a = (await alimentos.porId('taco:3'))!;
    expect(a.kcal, 130);
    expect(a.favorito, isTrue);
    expect(await db.lerMeta(Catalogo.chaveVersao), Catalogo.versao);
    // A TACO já está na versão: garantir só lê os outros catálogos.
    final lidos = <String>[];
    expect(
        await Catalogo(db).garantir((c) async {
          lidos.add(c);
          return '{"exercicios": [], "nomes": {}, "pratos": [], "receitas": []}';
        }),
        isTrue);
    expect(lidos, ['dados/exercicios.json', 'dados/exercicios_pt.json', 'dados/pratos_app.json', 'dados/receitas_afrodite_calculadas.json']);
    expect(await Catalogo(db).garantir((_) => throw 'não deve ler'), isFalse);
  });

  test('busca ignora acento e caixa, exige todas as palavras e põe favorito antes', () async {
    expect((await alimentos.buscar('PAO frances')).map((a) => a.id), ['taco:53']);
    expect(await alimentos.buscar('pão integral'), isEmpty);
    expect(await alimentos.buscar('100%'), isEmpty);
    final vo = await alimentos.criarProprio(nome: 'Arroz da vó', base: '100g', kcal: 150);
    // "Arroz, …" é o alimento-base de "arroz"; depois, o nome que começa com a palavra.
    expect((await alimentos.buscar('arroz')).map((a) => a.nome), ['Arroz, tipo 1, cozido', 'Arroz da vó']);
    // O que eu registro sobe (busca_alimentos_test.dart cobre a janela de 90 dias).
    await diario.registrar(dataLocal: '2026-12-02', tipo: 'almoco', alimento: vo, quantidade: 100);
    expect((await alimentos.buscar('arroz')).first.nome, 'Arroz da vó');
    await alimentos.definirFavorito((await alimentos.porId('taco:3'))!, true);
    expect((await alimentos.buscar('arroz')).first.id, 'taco:3');
  });

  test('registro com porção, total do dia, edição, exclusão e desfazer', () async {
    final pao = (await alimentos.porId('taco:53'))!;
    final unidade = (await alimentos.porcoesDe('taco:53')).last; // 50 g
    await diario.registrar(
        dataLocal: '2026-12-02', tipo: 'cafe', alimento: pao, quantidade: 2, porcao: unidade);
    final arroz = (await alimentos.porId('taco:3'))!;
    final id = await diario.registrar(
        dataLocal: '2026-12-02', tipo: 'almoco', alimento: arroz, quantidade: 150);

    var dia = await diario.observarDia('2026-12-02').first;
    expect(dia.map((r) => r.refeicao.tipo), ['cafe', 'almoco']);
    expect(dia.first.itens.single.gramas, 100);
    expect(dia.first.total.kcal, 300);
    expect(dia.last.total.kcal, closeTo(192, 1e-9));

    // O snapshot fica: mudar o catálogo não muda o que já foi registrado.
    await Catalogo(db).importar(taco(kcalArroz: 999), medidas);
    final reg = dia.last.itens.single;
    await diario.editarQuantidade(reg, 100);
    dia = await diario.observarDia('2026-12-02').first;
    expect(dia.last.total.kcal, 128);
    expect(dia.last.itens.single.versao, 2);

    await diario.excluir([id]);
    expect((await diario.observarDia('2026-12-02').first).map((r) => r.refeicao.tipo), ['cafe']);
    await diario.restaurar([id]);
    expect(await diario.observarDia('2026-12-02').first, hasLength(2));
  });

  test('alimento sem valores conta 0 e o rápido guarda os totais digitados', () async {
    final iogurte = (await alimentos.porId('taco:450'))!;
    await diario.registrar(
        dataLocal: '2026-12-02', tipo: 'lanche', alimento: iogurte, quantidade: 170);
    await diario.registrarRapido(
        dataLocal: '2026-12-02', tipo: 'lanche', kcal: 250, proteinaG: 20);
    final r = (await diario.observarDia('2026-12-02').first).single;
    expect(r.total.kcal, 250);
    expect(r.total.proteinaG, 20);
    expect(r.itens.last.nome, 'Registro rápido');
    expect(() => diario.registrarRapido(dataLocal: '2026-12-02', tipo: 'lanche', kcal: -1),
        throwsArgumentError);
    expect(
        () => diario.registrar(
            dataLocal: '2026-12-02', tipo: 'lanche', alimento: iogurte, quantidade: 0),
        throwsArgumentError);
  });

  test('copiar refeição junta na refeição do mesmo tipo do outro dia', () async {
    final arroz = (await alimentos.porId('taco:3'))!;
    await diario.registrar(dataLocal: '2026-12-01', tipo: 'almoco', alimento: arroz, quantidade: 100);
    await diario.registrar(dataLocal: '2026-12-02', tipo: 'almoco', alimento: arroz, quantidade: 50);
    final ontem = (await diario.observarDia('2026-12-01').first).single;
    final ids = await diario.copiarRefeicao(ontem, '2026-12-02');
    var hoje = await diario.observarDia('2026-12-02').first;
    expect(hoje.single.itens.map((i) => i.gramas), [50, 100]);
    await diario.excluir(ids);
    hoje = await diario.observarDia('2026-12-02').first;
    expect(hoje.single.itens, hasLength(1));
  });

  test('meta nova na mesma data substitui; inválida é recusada', () async {
    final metas = RepositorioMetas(db);
    const m = Meta(vigenteDesde: '2026-12-01', kcal: 2200, proteinaG: 160,
        carboidratoG: 230, gorduraG: 70);
    await metas.definir(m);
    await metas.definir(const Meta(vigenteDesde: '2026-12-01', kcal: 2000, proteinaG: 160,
        carboidratoG: 180, gorduraG: 70));
    await metas.definir(const Meta(vigenteDesde: '2026-12-10', kcal: 1900, proteinaG: 160,
        carboidratoG: 160, gorduraG: 70));
    final l = await metas.observar().first;
    expect(l.map((m) => m.kcal), [1900, 2000]);
    expect(metaDoDia(l, '2026-12-05')!.kcal, 2000);
    expect(() => metas.definir(const Meta(vigenteDesde: '2026-12-01', kcal: 0, proteinaG: 0,
        carboidratoG: 0, gorduraG: 0)), throwsArgumentError);
  });

  test('backup leva diário, metas e favoritos e deixa o catálogo de fora', () async {
    final arroz = (await alimentos.porId('taco:3'))!;
    await alimentos.definirFavorito(arroz, true);
    final proprio = await alimentos.criarProprio(nome: 'Granola caseira', base: '100g', kcal: 450);
    await alimentos.criarPorcao(proprio.id, 'tigela', 40);
    await diario.registrar(dataLocal: '2026-12-02', tipo: 'cafe', alimento: proprio, quantidade: 40);
    await diario.registrar(dataLocal: '2026-12-02', tipo: 'almoco', alimento: arroz, quantidade: 100);
    await RepositorioMetas(db).definir(const Meta(
        vigenteDesde: '2026-12-01', kcal: 2000, proteinaG: 150, carboidratoG: 200, gorduraG: 67));
    const perfil = Perfil(sexo: Sexo.feminino, nascimento: '1992-03-10', alturaCm: 165,
        atividade: Atividade.ativa, objetivo: Objetivo.perder, gorduraPct: 28);
    await RepositorioMetas(db).gravarPerfil(perfil);

    final backup = Backup(db);
    const senha = 'senha-de-teste-longa';
    final resumo = await backup.abrir(await backup.exportar(senha), senha);
    expect(resumo.alimentos, 1);
    expect(resumo.registros, 2);
    expect((resumo.conteudo['porcoes'] as List), hasLength(1)); // sem as do catálogo

    await alimentos.definirFavorito(arroz, false);
    await db.gravarMeta(RepositorioMetas.chavePerfil, '{}'); // some na restauração
    await diario.registrarRapido(dataLocal: '2026-12-02', tipo: 'jantar', kcal: 500);
    await backup.restaurar(resumo, senha, Directory.systemTemp.createTempSync());

    final dia = await diario.observarDia('2026-12-02').first;
    expect(dia.map((r) => r.refeicao.tipo), ['cafe', 'almoco']);
    expect((await alimentos.porId('taco:3'))!.favorito, isTrue);
    expect(await alimentos.porcoesDe('taco:53'), hasLength(2)); // catálogo intacto
    expect(await RepositorioMetas(db).observar().first, hasLength(1));
    expect((await RepositorioMetas(db).lerPerfil())!.toJson(), perfil.toJson());
  }, timeout: const Timeout(Duration(minutes: 2)));
}
