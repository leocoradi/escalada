import 'dart:convert';

import 'package:drift/drift.dart';

import '../dominio/calculo_meta.dart';
import '../dominio/nutricao.dart';
import '../util/ids.dart';
import 'banco.dart';

/// Única porta de escrita das metas diárias (doc 07, Metas). Uma meta nova
/// vale a partir da data dela; as antigas ficam para o histórico.
class RepositorioMetas {
  RepositorioMetas(this.db);
  final Banco db;

  Stream<List<Meta>> observar() => (db.select(db.metas)
        ..where((m) => m.excluidoEm.isNull())
        ..orderBy([(m) => OrderingTerm.desc(m.vigenteDesde)]))
      .watch()
      .map((l) => [for (final m in l) _dominio(m)]);

  /// Grava a meta; se já existe uma com a mesma data de início, substitui.
  Future<void> definir(Meta meta) {
    final erro = meta.erro;
    if (erro != null) throw ArgumentError(erro);
    return db.transaction(() async {
      final agora = DateTime.now().toUtc();
      final existente = await (db.select(db.metas)
            ..where((m) => m.vigenteDesde.equals(meta.vigenteDesde) & m.excluidoEm.isNull()))
          .getSingleOrNull();
      final valores = MetasCompanion(
        atualizadoEm: Value(agora),
        vigenteDesde: Value(meta.vigenteDesde),
        kcal: Value(meta.kcal),
        proteinaG: Value(meta.proteinaG),
        carboidratoG: Value(meta.carboidratoG),
        gorduraG: Value(meta.gorduraG),
        toleranciaPct: Value(meta.toleranciaPct),
      );
      if (existente == null) {
        await db.into(db.metas).insert(
            valores.copyWith(id: Value(novoId()), criadoEm: Value(agora)));
      } else {
        await (db.update(db.metas)..where((m) => m.id.equals(existente.id)))
            .write(valores.copyWith(versao: Value(existente.versao + 1)));
      }
    });
  }

  static const chavePerfil = 'perfil';

  /// Dados do corpo usados no cálculo da meta (doc 07). Ficam em app_meta e
  /// entram no backup.
  Future<Perfil?> lerPerfil() async {
    final j = await db.lerMeta(chavePerfil);
    return j == null ? null : Perfil.fromJson(jsonDecode(j) as Map<String, Object?>);
  }

  Future<void> gravarPerfil(Perfil p) {
    final erro = p.erro(DateTime.now());
    if (erro != null) throw ArgumentError(erro);
    return db.gravarMeta(chavePerfil, jsonEncode(p.toJson()));
  }

  static Meta _dominio(MetaSalva m) => Meta(
        vigenteDesde: m.vigenteDesde,
        kcal: m.kcal,
        proteinaG: m.proteinaG,
        carboidratoG: m.carboidratoG,
        gorduraG: m.gorduraG,
        toleranciaPct: m.toleranciaPct,
      );
}
