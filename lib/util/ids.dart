import 'dart:math';

final _aleatorio = Random.secure();

/// UUID v4 gerado no aparelho (doc 04). O mesmo valor vira o
/// `clientRecordId` no Health Connect.
String novoId() {
  final b = List<int>.generate(16, (_) => _aleatorio.nextInt(256));
  b[6] = (b[6] & 0x0f) | 0x40; // versão 4
  b[8] = (b[8] & 0x3f) | 0x80; // variante RFC 4122
  final h = b.map((x) => x.toRadixString(16).padLeft(2, '0')).join();
  return '${h.substring(0, 8)}-${h.substring(8, 12)}-${h.substring(12, 16)}-'
      '${h.substring(16, 20)}-${h.substring(20)}';
}

/// Data local no formato AAAA-MM-DD (doc 04: `data_local`).
String dataLocal(DateTime instante) {
  final l = instante.toLocal();
  return '${l.year.toString().padLeft(4, '0')}-'
      '${l.month.toString().padLeft(2, '0')}-${l.day.toString().padLeft(2, '0')}';
}

/// Fuso do aparelho no momento do registro.
// shortcut: guarda a abreviação do sistema (ex. "-03"), não o nome IANA do
// doc 04; trocar por um pacote de fuso IANA se o app passar a lidar com viagens.
String fusoAtual() => DateTime.now().timeZoneName;
