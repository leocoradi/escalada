import 'package:escalada/atualizacao/atualizador.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Map<String, Object?> release(String tag, {String nomeApk = 'escalada.apk'}) => {
        'tag_name': tag,
        'name': '0.1.0 (12)',
        'assets': [
          {'name': 'outro.txt', 'url': 'u0', 'size': 1},
          {
            'name': nomeApk,
            'url': 'https://api.github.com/repos/x/y/releases/assets/1',
            'size': 30000000,
            'digest': 'sha256:abc123',
          },
        ],
      };

  test('acha versão mais nova e o APK com o hash', () {
    final v = versaoMaisNova(release('build-12'), 11)!;
    expect(v.build, 12);
    expect(v.urlApk, endsWith('/assets/1'));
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
