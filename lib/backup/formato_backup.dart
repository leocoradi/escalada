import 'dart:convert';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';

/// Formato do arquivo de backup cifrado (doc 05, "Criptografia em repouso").
///
/// Layout, em bytes:
/// ```
/// 0..3   "ESCB"           identificador do formato
/// 4      versão           1
/// 5..8   iterações        PBKDF2, uint32 big-endian
/// 9..24  sal              16 bytes aleatórios
/// 25..36 nonce            12 bytes aleatórios (IV do AES-GCM)
/// 37..   texto cifrado    JSON em UTF-8 cifrado com AES-256-GCM
/// fim-16 MAC              etiqueta de autenticação do GCM (16 bytes)
/// ```
/// O cabeçalho inteiro entra como dado autenticado (AAD): mudar um byte
/// dele faz a decifração falhar, como mudar o conteúdo.
class FormatoBackup {
  static const _magico = [0x45, 0x53, 0x43, 0x42]; // "ESCB"
  static const versao = 1;
  static const iteracoesPadrao = 600000; // recomendação OWASP para PBKDF2-HMAC-SHA256
  static const senhaMinima = 12;
  static const _tamCabecalho = 4 + 1 + 4 + 16 + 12;

  static final _aes = AesGcm.with256bits();

  static Pbkdf2 _kdf(int iteracoes) =>
      Pbkdf2(macAlgorithm: Hmac.sha256(), iterations: iteracoes, bits: 256);

  /// Cifra [conteudo] (um mapa serializável em JSON) com a [senha].
  /// Lento de propósito (PBKDF2): chame fora da thread da interface.
  static Future<Uint8List> cifrar(
    Map<String, Object?> conteudo,
    String senha, {
    int iteracoes = iteracoesPadrao,
  }) async {
    if (senha.length < senhaMinima) {
      throw const BackupInvalido('A senha precisa ter pelo menos 12 caracteres.');
    }
    final sal = SecretKeyData.random(length: 16).bytes;
    final nonce = _aes.newNonce();
    final cabecalho = BytesBuilder()
      ..add(_magico)
      ..addByte(versao)
      ..add((ByteData(4)..setUint32(0, iteracoes)).buffer.asUint8List())
      ..add(sal)
      ..add(nonce);
    final aad = cabecalho.toBytes();
    final chave = await _kdf(iteracoes)
        .deriveKeyFromPassword(password: senha, nonce: sal);
    final caixa = await _aes.encrypt(
      utf8.encode(jsonEncode(conteudo)),
      secretKey: chave,
      nonce: nonce,
      aad: aad,
    );
    return (BytesBuilder()
          ..add(aad)
          ..add(caixa.cipherText)
          ..add(caixa.mac.bytes))
        .toBytes();
  }

  /// Decifra um arquivo gerado por [cifrar]. Lança [BackupInvalido] para
  /// arquivo de outro formato, versão desconhecida, senha errada ou arquivo
  /// alterado (o GCM não distingue os dois últimos casos).
  static Future<Map<String, Object?>> decifrar(
    Uint8List arquivo,
    String senha,
  ) async {
    if (arquivo.length < _tamCabecalho + 16 ||
        !_comecaCom(arquivo, _magico)) {
      throw const BackupInvalido('Este arquivo não é um backup do Escalada.');
    }
    if (arquivo[4] != versao) {
      throw BackupInvalido(
          'Formato de backup ${arquivo[4]} não é suportado por esta versão do app.');
    }
    final iteracoes = ByteData.sublistView(arquivo, 5, 9).getUint32(0);
    // Limite contra arquivo forjado que travaria o aparelho derivando a chave.
    if (iteracoes < 1000 || iteracoes > 10000000) {
      throw const BackupInvalido('Cabeçalho do backup inválido.');
    }
    final sal = arquivo.sublist(9, 25);
    final nonce = arquivo.sublist(25, _tamCabecalho);
    final chave = await _kdf(iteracoes)
        .deriveKeyFromPassword(password: senha, nonce: sal);
    final List<int> claro;
    try {
      claro = await _aes.decrypt(
        SecretBox(
          arquivo.sublist(_tamCabecalho, arquivo.length - 16),
          nonce: nonce,
          mac: Mac(arquivo.sublist(arquivo.length - 16)),
        ),
        secretKey: chave,
        aad: arquivo.sublist(0, _tamCabecalho),
      );
    } on SecretBoxAuthenticationError {
      throw const BackupInvalido('Senha errada ou arquivo alterado.');
    }
    final json = jsonDecode(utf8.decode(claro));
    if (json is! Map<String, Object?>) {
      throw const BackupInvalido('Conteúdo do backup inválido.');
    }
    return json;
  }

  static bool _comecaCom(Uint8List a, List<int> prefixo) {
    for (var i = 0; i < prefixo.length; i++) {
      if (a[i] != prefixo[i]) return false;
    }
    return true;
  }
}

class BackupInvalido implements Exception {
  const BackupInvalido(this.mensagem);
  final String mensagem;
  @override
  String toString() => mensagem;
}
