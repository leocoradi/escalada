import 'dart:io';

import 'package:drift/native.dart';
import 'package:escalada/backup/backup.dart';
import 'package:escalada/dados/alimentos.dart';
import 'package:escalada/dados/banco.dart';
import 'package:escalada/dados/catalogo.dart';
import 'package:escalada/dados/diario.dart';
import 'package:escalada/dados/habitos.dart';
import 'package:escalada/dados/receitas.dart';
import 'package:escalada/dominio/nutricao.dart';
import 'package:escalada/util/ids.dart';
import 'package:flutter_test/flutter_test.dart';

/// Usa os arquivos reais de dados/, como o app no primeiro uso.
String ler(String nome) => File('dados/$nome').readAsStringSync();

void main() {
  late Banco db;
  late RepositorioReceitas rec;
  const hoje = '2026-12-02';
  const alvo = Macros(kcal: 700, proteinaG: 40, carboidratoG: 80, gorduraG: 20);

  setUp(() async {
    db = Banco(NativeDatabase.memory());
    rec = RepositorioReceitas(db);
    await Catalogo(db).importar(ler('alimentos_taco.json'), ler('medidas_caseiras.json'));
    await Catalogo(db).importarReceitas(ler('pratos_app.json'), ler('receitas_afrodite_calculadas.json'));
  });
  tearDown(() => db.close());

  test('catálogo: 98 pratos e 585 receitas; reimportar mantém "Nunca mostrar"', () async {
    final todas = await db.select(db.receitas).get();
    expect(todas.where((r) => r.origem == 'prato_app'), hasLength(98));
    expect(todas.where((r) => r.origem == 'afrodite'), hasLength(585));
    final pao = (await rec.completa('prato:pao-frances-com-manteiga-e-cafe'))!;
    expect(pao.receita.kcal, closeTo(219.15, 1e-9));
    expect(pao.ingredientes.map((i) => i.$2?.id), ['taco:53', 'taco:261', 'taco:471', 'taco:494']);
    expect(todas.where((r) => (r.modoPreparo ?? '').isNotEmpty).length, 546);

    await rec.definirNuncaMostrar(pao.receita.id, true);
    await Catalogo(db).importarReceitas(ler('pratos_app.json'), ler('receitas_afrodite_calculadas.json'));
    expect((await rec.completa(pao.receita.id))!.receita.nuncaMostrar, isTrue);
    expect((await rec.completa(pao.receita.id))!.ingredientes, hasLength(4));
  });

  test('cartas: alergia filtra, "Agora não" esconde, "Quero" e registrar no diário', () async {
    var (r, porId) = await rec.cartas(tipo: 'almoco', hoje: hoje, alvo: alvo);
    expect(r.cartas.length, greaterThan(100));
    for (final c in r.cartas.where((c) => !c.acima)) {
      expect(c.valores.kcal!, lessThanOrEqualTo(700 + 1e-9));
    }

    await rec.adicionarPreferencia(alvoTipo: 'termo', alvo: 'Leite', rotulo: 'Leite', tipo: 'alergia');
    (r, porId) = await rec.cartas(tipo: 'almoco', hoje: hoje, alvo: alvo);
    expect(r.porAlergia, greaterThan(0));
    for (final c in r.cartas) {
      expect(porId[c.receita.id]!.receita.alergenos, isNot(contains('leite')));
    }

    final primeira = r.cartas.first;
    final idRecusa = await rec.avaliar(primeira.receita.id, 'almoco', 'agora_nao');
    var (depois, _) = await rec.cartas(tipo: 'almoco', hoje: dataLocal(DateTime.now()), alvo: alvo);
    expect(depois.cartas.map((c) => c.receita.id), isNot(contains(primeira.receita.id)));
    await rec.desfazerAvaliacao(idRecusa);
    (depois, _) = await rec.cartas(tipo: 'almoco', hoje: dataLocal(DateTime.now()), alvo: alvo);
    expect(depois.cartas.first.receita.id, primeira.receita.id);

    final dia = dataLocal(DateTime.now());
    await rec.avaliar(primeira.receita.id, 'almoco', 'quero');
    final escolhida = (await rec.observarEscolhidas('almoco', dia).first).single;
    final (registro, _) = await rec.registrar(escolhida,
        quantidade: primeira.quantidade, tipo: 'almoco', dataLocal: dia);
    final total = (await Diario(db).observarDia(dia).first).single.total;
    expect(total.kcal, closeTo(primeira.valores.kcal!, 1e-6));
    expect(total.proteinaG, closeTo(primeira.valores.proteinaG!, 1e-6));
    expect(await rec.observarEscolhidas('almoco', dia).first, isEmpty);

    // O registro é editável no Diário: vira alimento com a porção da receita.
    final a = (await RepositorioAlimentos(db).porId('receita:${primeira.receita.id}'))!;
    expect((await RepositorioAlimentos(db).porcoesDe(a.id)).single.nome, 'porção');
    expect(registro, isNotEmpty);

    // Alergia vale para o registro manual do alimento da receita (pelos ingredientes).
    await rec.adicionarPreferencia(alvoTipo: 'alimento', alvo: 'taco:3', rotulo: 'Arroz', tipo: 'excluir');
    final arroz = (await RepositorioAlimentos(db).porId('taco:3'))!;
    expect((await rec.bloqueioDe(arroz))?.tipo, 'excluir');
  });

  test('alergia marcada num alimento bloqueia o mesmo alimento com outro id', () async {
    Future<Iterable<String>> nomes() async {
      final (r, porId) = await rec.cartas(tipo: 'lanche', hoje: hoje, alvo: alvo);
      return r.cartas.map((c) => porId[c.receita.id]!.receita.nome);
    }

    expect(await nomes(), contains('Cookie de Amendoim'));
    final cru = (await db.select(db.alimentos).get()).firstWhere((a) => a.nome.startsWith('Amendoim, grão'));
    await rec.adicionarPreferencia(alvoTipo: 'alimento', alvo: cru.id, rotulo: cru.nome, tipo: 'alergia');
    final p = (await rec.observarPreferencias().first).single;
    expect((p.alvoTipo, p.alvo, p.rotulo), ('termo', 'Amendoim', 'Amendoim'));
    // Cookie de Amendoim usa taco:558 (torrado, salgado), não o grão cru.
    expect(await nomes(), isNot(contains('Cookie de Amendoim')));
    // "Gosto" num alimento continua valendo só para ele.
    await rec.adicionarPreferencia(alvoTipo: 'alimento', alvo: cru.id, rotulo: cru.nome, tipo: 'gosto');
    expect((await rec.observarPreferencias().first).map((p) => p.alvoTipo), contains('alimento'));
  });

  test('receita do usuário: totais pela fórmula do doc 07; ingrediente sem kcal deixa sem kcal', () async {
    final al = RepositorioAlimentos(db);
    final arroz = (await al.porId('taco:3'))!, frango = (await al.porId('taco:410'))!;
    final id = await rec.salvarReceita(
      nome: 'Arroz com frango',
      tipos: ['almoco', 'jantar', 'xx'],
      porcoes: 2,
      ingredientes: [(arroz, 200), (frango, 150)],
    );
    final r = (await rec.completa(id))!.receita;
    expect(r.kcal, closeTo(arroz.kcal! * 2 + frango.kcal! * 1.5, 1e-9));
    expect(r.pesoG, 350);
    expect(r.tiposRefeicao, 'almoco,jantar');

    final leite = (await al.porId('taco:458'))!;
    await rec.salvarReceita(id: id, nome: 'Arroz doce', tipos: ['lanche'], porcoes: 4, pesoFinalG: 800,
        ingredientes: [(arroz, 200), (leite, 500)]);
    final doce = (await rec.completa(id))!;
    expect(doce.receita.kcal, isNull);
    expect(doce.receita.pesoG, 800);
    expect(doce.ingredientes, hasLength(2));
    expect(() => rec.salvarReceita(nome: 'x', tipos: const [], porcoes: 1, ingredientes: const []), throwsArgumentError);
  });

  test('sugestões para fechar o dia usam favoritos e respeitam exclusões', () async {
    final al = RepositorioAlimentos(db);
    await al.definirFavorito((await al.porId('taco:410'))!, true); // frango grelhado
    await al.definirFavorito((await al.porId('taco:3'))!, true); // arroz
    const meta = Meta(vigenteDesde: '2026-01-01', kcal: 2000, proteinaG: 150, carboidratoG: 200, gorduraG: 60);
    const consumido = Macros(kcal: 1400, proteinaG: 80, carboidratoG: 170, gorduraG: 45);
    var s = await rec.sugestoesParaFecharODia(meta: meta, consumido: consumido, hoje: hoje);
    expect(s.first.alimento.id, 'taco:410');
    expect(s.first.motivo, startsWith('Ajuda na proteína que falta · seu favorito')); // 70 g de proteína pedem mais que 200 g

    await rec.adicionarPreferencia(alvoTipo: 'termo', alvo: 'frango', rotulo: 'frango', tipo: 'excluir');
    s = await rec.sugestoesParaFecharODia(meta: meta, consumido: consumido, hoje: hoje);
    expect(s.map((x) => x.alimento.id), isNot(contains('taco:410')));
  });

  test('backup leva preferências, receitas próprias, avaliações, "Nunca mostrar" e hábitos', () async {
    final al = RepositorioAlimentos(db);
    final habitos = RepositorioHabitos(db);
    final agua = await habitos.salvar(nome: 'Água', tipo: 'quantidade', unidade: 'ml', meta: 2000);
    await habitos.registrar((await habitos.situacoes(hoje)).single.habito, dataLocal: hoje, valor: 500);
    await rec.adicionarPreferencia(alvoTipo: 'termo', alvo: 'coentro', rotulo: 'coentro', tipo: 'excluir');
    final propria = await rec.salvarReceita(
        nome: 'Cuscuz da casa', tipos: ['cafe'], porcoes: 1, ingredientes: [((await al.porId('taco:3'))!, 100)]);
    await rec.avaliar(propria, 'cafe', 'quero');
    await rec.definirNuncaMostrar('prato:pao-frances-com-manteiga-e-cafe', true);

    final backup = Backup(db);
    const senha = 'senha-de-teste-longa';
    final resumo = await backup.abrir(await backup.exportar(senha), senha);

    await db.delete(db.avaliacoesReceita).go();
    await habitos.excluir(agua);
    await rec.excluirReceita(propria);
    await rec.definirNuncaMostrar('prato:pao-frances-com-manteiga-e-cafe', false);
    await rec.definirNuncaMostrar('prato:cuscuz-com-manteiga-e-cafe', true);
    await backup.restaurar(resumo, senha, Directory.systemTemp.createTempSync());

    expect((await rec.observarPreferencias().first).single.alvo, 'coentro');
    expect((await rec.observarMinhas().first).single.nome, 'Cuscuz da casa');
    expect((await rec.completa(propria))!.ingredientes, hasLength(1));
    expect(await db.select(db.avaliacoesReceita).get(), hasLength(1));
    expect((await rec.observarNuncaMostrar().first).map((r) => r.id), ['prato:pao-frances-com-manteiga-e-cafe']);
    expect((await habitos.situacoes(hoje)).single.valor(hoje), 500);
  }, timeout: const Timeout(Duration(minutes: 2)));
}
