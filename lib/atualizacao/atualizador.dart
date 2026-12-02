import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:cryptography/cryptography.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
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
        a['url'] is String &&
        a['size'] is int) {
      final digest = a['digest'];
      return VersaoNova(
        build: build,
        nome: (release['name'] as String?) ?? tag as String,
        urlApk: a['url'] as String,
        sha256: digest is String && digest.startsWith('sha256:')
            ? digest.substring(7)
            : null,
        tamanho: a['size'] as int,
      );
    }
  }
  return null;
}

/// Procura, baixa e abre o instalador da versão nova publicada no GitHub.
///
/// O repositório é privado, então a consulta usa um token do GitHub só de
/// leitura, informado pelo usuário em "Atualizar app" e guardado no Keystore
/// (doc 05, "Gestão de segredos"). Só sai do aparelho o próprio token.
/// O Android só instala por cima se o APK tiver a mesma assinatura; além
/// disso, o arquivo baixado é conferido pelo SHA-256 que o GitHub publica.
class Atualizador {
  static const repositorio = 'leocoradi/escalada';
  static const _chaveToken = 'token_github_v1';
  static const _armazem = FlutterSecureStorage();
  static const _canal = MethodChannel('escalada/instalador');
  static const _tamanhoMaximo = 200 << 20; // 200 MB

  Future<String?> token() => _armazem.read(key: _chaveToken);
  Future<void> salvarToken(String t) => _armazem.write(key: _chaveToken, value: t.trim());
  Future<void> apagarToken() => _armazem.delete(key: _chaveToken);

  Future<int> buildInstalado() async =>
      (await _canal.invokeMethod<int>('versaoInstalada')) ?? 0;

  /// Null quando não há token ou já está na versão mais nova.
  Future<VersaoNova?> procurar() async {
    final t = await token();
    if (t == null || t.isEmpty) return null;
    final (status, corpo) = await _get(
      Uri.https('api.github.com', '/repos/$repositorio/releases/latest'),
      {'Authorization': 'Bearer $t', 'Accept': 'application/vnd.github+json'},
    );
    if (status == 404) return null; // nenhuma versão publicada ainda
    if (status == 401 || status == 403) {
      throw const HttpException('Token do GitHub recusado. Confira ou gere outro.');
    }
    if (status != 200) throw HttpException('GitHub respondeu $status.');
    final json = jsonDecode(utf8.decode(corpo));
    if (json is! Map<String, Object?>) return null;
    return versaoMaisNova(json, await buildInstalado());
  }

  /// Baixa o APK, confere o SHA-256 e abre o instalador do Android.
  Future<void> instalar(VersaoNova v) async {
    if (v.tamanho > _tamanhoMaximo) throw const HttpException('APK grande demais.');
    final t = await token();
    // A API responde com redirecionamento para o armazenamento do GitHub; o
    // token não pode ir junto para o outro domínio.
    final (status, local) = await _get(Uri.parse(v.urlApk),
        {'Authorization': 'Bearer $t', 'Accept': 'application/octet-stream'},
        seguirRedirecionamento: false);
    final Uri destino;
    List<int>? bytes;
    if (status == 302 || status == 301 || status == 307) {
      destino = Uri.parse(utf8.decode(local));
      final (s2, b2) = await _get(destino, const {});
      if (s2 != 200) throw HttpException('Download falhou ($s2).');
      bytes = b2;
    } else if (status == 200) {
      bytes = local;
    } else {
      throw HttpException('Download falhou ($status).');
    }
    if (v.sha256 != null) {
      final h = await Sha256().hash(bytes);
      final hex = h.bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
      if (hex != v.sha256) throw const HttpException('APK baixado não confere. Tente de novo.');
    }
    final pasta = Directory('${(await getTemporaryDirectory()).path}/atualizacao');
    await pasta.create(recursive: true);
    final arquivo = File('${pasta.path}/escalada.apk');
    await arquivo.writeAsBytes(bytes, flush: true);
    await _canal.invokeMethod<void>('instalar', {'caminho': arquivo.path});
  }

  /// GET com tempo limite. Sem seguir redirecionamento, devolve o `Location`
  /// no lugar do corpo.
  Future<(int, List<int>)> _get(Uri url, Map<String, String> cabecalhos,
      {bool seguirRedirecionamento = true}) async {
    final cliente = HttpClient()
      ..connectionTimeout = const Duration(seconds: 10)
      ..userAgent = 'Escalada';
    try {
      final req = await cliente.getUrl(url).timeout(const Duration(seconds: 10));
      req.followRedirects = seguirRedirecionamento;
      cabecalhos.forEach(req.headers.set);
      final res = await req.close().timeout(const Duration(seconds: 20));
      if (!seguirRedirecionamento && res.isRedirect) {
        await res.drain<void>();
        return (res.statusCode, utf8.encode(res.headers.value('location') ?? ''));
      }
      final corpo = await res.timeout(const Duration(minutes: 5)).fold<List<int>>(
        [],
        (a, b) {
          if (a.length + b.length > _tamanhoMaximo) {
            throw const HttpException('Resposta grande demais.');
          }
          return a..addAll(b);
        },
      );
      return (res.statusCode, corpo);
    } finally {
      cliente.close(force: true);
    }
  }
}
