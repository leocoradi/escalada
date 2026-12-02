import 'package:escalada/atualizacao/atualizador.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Map<String, Object?> release(String tag, {String nomeApk = 'escalada.apk'}) => {
        'tag_name': tag,
        'name': '0.1.0 (12)',
        'assets': [
          {'name': 'outro.txt', 'browser_download_url': 'u0', 'size': 1},
          {
            'name': nomeApk,
            'browser_download_url': 'https://github.com/x/y/releases/download/build-12/escalada.apk',
            'size': 30000000,
            'digest': 'sha256:abc123',
          },
        ],
      };

  test('acha versão mais nova e o APK com o hash', () {
    final v = versaoMaisNova(release('build-12'), 11)!;
    expect(v.build, 12);
    expect(v.urlApk, endsWith('/build-12/escalada.apk'));
    expect(v.sha256, 'abc123');
  });

  test('ignora versão igual ou mais antiga', () {
    expect(versaoMaisNova(release('build-12'), 12), isNull);
    expect(versaoMaisNova(release('build-3'), 12), isNull);
  });

  test('ignora tag fora do padrão e release sem APK', () {
    expect(versaoMaisNova(release('v1.0'), 0), isNull);
    expect(versaoMaisNova(release('build-12', nomeApk: 'x.apk'), 0), isNull);
    expect(versaoMaisNova({'tag_name': 'build-12'}, 0), isNull);
  });
}
