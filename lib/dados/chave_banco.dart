import 'dart:io';

import 'package:cryptography/cryptography.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:path_provider/path_provider.dart';

/// Chave de 256 bits do banco, gerada no primeiro uso e guardada no Android
/// Keystore via flutter_secure_storage (doc 05). Nunca fica em arquivo.
class ChaveBanco {
  static const _nome = 'chave_banco_v1';
  static const _armazem = FlutterSecureStorage();

  /// Devolve a chave em hexadecimal. Se a chave sumiu mas o banco existe
  /// (Keystore invalidado), lança [ChavePerdida] em vez de criar outra:
  /// uma chave nova não abriria o banco e o app pareceria vazio.
  static Future<String> obter() async {
    final salva = await _armazem.read(key: _nome);
    if (salva != null) {
      if (!RegExp(r'^[0-9a-f]{64}$').hasMatch(salva)) {
        throw const ChavePerdida();
      }
      return salva;
    }
    if (await _arquivoDoBanco().then((f) => f.exists())) {
      throw const ChavePerdida();
    }
    final nova = SecretKeyData.random(length: 32)
        .bytes
        .map((b) => b.toRadixString(16).padLeft(2, '0'))
        .join();
    await _armazem.write(key: _nome, value: nova);
    return nova;
  }

  // Mesmo caminho que o drift_flutter usa por padrão para name: 'escalada'.
  static Future<File> _arquivoDoBanco() async =>
      File('${(await getApplicationDocumentsDirectory()).path}/escalada.sqlite');
}

class ChavePerdida implements Exception {
  const ChavePerdida();
  @override
  String toString() =>
      'A chave do banco não está mais no aparelho, então os dados atuais não '
      'podem ser lidos. Para recomeçar: Configurações > Apps > Escalada > '
      'Armazenamento > Limpar dados. Depois, restaure o último backup.';
}
