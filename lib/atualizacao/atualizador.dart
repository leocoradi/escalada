import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';

/// Versão publicada pelo workflow como release do GitHub (doc 15).
class VersaoNova {
  const VersaoNova({
    required this.build,
    required this.nome,
    required this.urlApk,
    required this.sha256,
    required this.tamanho,
  });
  final int build;
  final String nome, urlApk;
  final String? sha256;
  final int tamanho;
}

/// Lê a resposta de `GET /repos/{dono}/{repo}/releases/latest` e devolve a
/// versão se ela for mais nova que [buildInstalado]. A tag segue `build-N`,
/// com N = versionCode do APK (número da execução do Actions).
VersaoNova? versaoMaisNova(Map<String, Object?> release, int buildInstalado) {
  final tag = release['tag_name'];
  final m = tag is String ? RegExp(r'^build-(\d+)$').firstMatch(tag) : null;
  if (m == null) return null;
  final build = int.parse(m[1]!);
  if (build <= buildInstalado) return null;
  final assets = release['assets'];
  if (assets is! List) return null;
  for (final a in assets) {
    if (a is Map<String, Object?> &&
        a['name'] == 'escalada.apk' &&
        a['browser_download_url'] is String &&
        a['size'] is int) {
      final digest = a['digest'];
      return VersaoNova(
        build: build,
        nome: (release['name'] as String?) ?? tag as String,
        urlApk: a['browser_download_url'] as String,
        sha256: digest is String && digest.startsWith('sha256:')
            ? digest.substring(7)
            : null,
        tamanho: a['size'] as int,
      );
    }
  }
  return null;
}

/// Erro da atualização com mensagem pronta para a tela.
class FalhaAtualizacao implements Exception {
  const FalhaAtualizacao(this.mensagem);
  final String mensagem;
  @override
  String toString() => mensagem;
}

/// Procura, baixa e abre o instalador da versão nova publicada no GitHub.
///
/// O repositório é público: a consulta e o download não levam credencial nem
/// dado do usuário. O Android só instala por cima se o APK tiver a mesma assinatura; além
/// disso, o arquivo baixado é conferido pelo SHA-256 que o GitHub publica.
class Atualizador {
  static const repositorio = 'leocoradi/escalada';
  static const _canal = MethodChannel('escalada/instalador');
  static const _tamanhoMaximo = 200 << 20; // 200 MB

  Future<int> buildInstalado() async =>
      (await _canal.invokeMethod<int>('versaoInstalada')) ?? 0;

  /// Null quando já está na versão mais nova ou nada foi publicado.
  Future<VersaoNova?> procurar() async {
    final (status, corpo) = await _get(
      Uri.https('api.github.com', '/repos/$repositorio/releases/latest'),
      {'Accept': 'application/vnd.github+json'},
    );
    if (status == 404) return null; // nenhuma versão publicada ainda
    if (status != 200) throw HttpException('GitHub respondeu $status.');
    final json = jsonDecode(utf8.decode(corpo));
    if (json is! Map<String, Object?>) return null;
    return versaoMaisNova(json, await buildInstalado());
  }

  /// Baixa o APK, confere o SHA-256 e abre o instalador do Android.
  Future<void> instalar(VersaoNova v) async {
    if (v.tamanho > _tamanhoMaximo) throw const FalhaAtualizacao('APK grande demais.');
    final (status, bytes) = await _get(Uri.parse(v.urlApk), const {});
    if (status != 200) throw FalhaAtualizacao('Download falhou ($status). Tente de novo.');
    if (v.sha256 != null) {
      final h = await Sha256().hash(bytes);
      final hex = h.bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
      if (hex != v.sha256) throw const FalhaAtualizacao('APK baixado não confere. Tente de novo.');
    }
    final pasta = Directory('${(await getTemporaryDirectory()).path}/atualizacao');
    await pasta.create(recursive: true);
    final arquivo = File('${pasta.path}/escalada.apk');
    await arquivo.writeAsBytes(bytes, flush: true);
    try {
      await _canal.invokeMethod<void>('instalar', {'caminho': arquivo.path});
    } on PlatformException catch (e) {
      if (e.code != 'ASSINATURA') rethrow;
      throw const FalhaAtualizacao(
          'A versão nova foi assinada com outra chave e o Android não instala por cima. '
          'Faça backup, desinstale o app, instale o APK da página de releases e restaure '
          '(doc 15, seção 4).');
    }
  }

  /// GET com tempo limite e limite de tamanho; segue redirecionamentos.
  Future<(int, List<int>)> _get(Uri url, Map<String, String> cabecalhos) async {
    final cliente = HttpClient()
      ..connectionTimeout = const Duration(seconds: 10)
      ..userAgent = 'Escalada';
    try {
      final req = await cliente.getUrl(url).timeout(const Duration(seconds: 10));
      cabecalhos.forEach(req.headers.set);
      final res = await req.close().timeout(const Duration(seconds: 20));
      // Bytes contíguos: uma List<int> comum gasta de 4 a 8 bytes por byte do APK.
      final corpo = BytesBuilder(copy: false);
      await for (final b in res.timeout(const Duration(minutes: 5))) {
        if (corpo.length + b.length > _tamanhoMaximo) {
          throw const HttpException('Resposta grande demais.');
        }
        corpo.add(b);
      }
      return (res.statusCode, corpo.takeBytes());
    } finally {
      cliente.close(force: true);
    }
  }
}
