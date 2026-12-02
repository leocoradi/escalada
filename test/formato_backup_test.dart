import 'dart:typed_data';

import 'package:escalada/backup/formato_backup.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  // Poucas iterações para o teste rodar rápido; o formato guarda o número
  // no cabeçalho, então a decifração usa o mesmo valor.
  const it = 1000;
  const senha = 'senha-de-teste-longa';
  final dados = {
    'versao_esquema': 1,
    'tabelas': {
      'medidas': [
        {'id': 'a', 'valor': 82.5}
      ]
    }
  };

  test('volta ao conteúdo original com a senha certa', () async {
    final arq = await FormatoBackup.cifrar(dados, senha, iteracoes: it);
    expect(await FormatoBackup.decifrar(arq, senha), dados);
  });

  test('falha com senha errada', () async {
    final arq = await FormatoBackup.cifrar(dados, senha, iteracoes: it);
    expect(FormatoBackup.decifrar(arq, 'outra-senha-longa'),
        throwsA(isA<BackupInvalido>()));
  });

  test('falha se um byte do conteúdo ou do cabeçalho mudar', () async {
    final arq = await FormatoBackup.cifrar(dados, senha, iteracoes: it);
    for (final pos in [30, arq.length - 20]) {
      final alterado = Uint8List.fromList(arq)..[pos] ^= 1;
      expect(FormatoBackup.decifrar(alterado, senha),
          throwsA(isA<BackupInvalido>()));
    }
  });

  test('recusa senha curta e arquivo de outro formato', () async {
    expect(FormatoBackup.cifrar(dados, 'curta', iteracoes: it),
        throwsA(isA<BackupInvalido>()));
    expect(FormatoBackup.decifrar(Uint8List(100), senha),
        throwsA(isA<BackupInvalido>()));
  });

  test('dois backups do mesmo conteúdo saem diferentes (sal e nonce novos)',
      () async {
    final a = await FormatoBackup.cifrar(dados, senha, iteracoes: it);
    final b = await FormatoBackup.cifrar(dados, senha, iteracoes: it);
    expect(a, isNot(b));
  });
}
