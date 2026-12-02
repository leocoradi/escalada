import 'package:drift/drift.dart';

import '../dominio/nutricao.dart';
import 'banco.dart';
import 'diario.dart';
import 'medidas.dart';

/// Arquivo CSV que o Excel e o Planilhas em português abrem direto: `;`
/// entre campos, vírgula decimal, BOM de UTF-8 e fim de linha CRLF. Campo
/// com `;`, aspas ou quebra de linha vai entre aspas (RFC 4180).
String csv(List<List<Object?>> linhas) {
  String campo(Object? v) {
    final t = switch (v) {
      null => '',
      double d => d == d.roundToDouble() ? d.toStringAsFixed(0) : _decimal(d),
      _ => '$v',
    };
    return RegExp('[;"\r\n]').hasMatch(t) ? '"${t.replaceAll('"', '""')}"' : t;
  }

  return '﻿${linhas.map((l) => l.map(campo).join(';')).join('\r\n')}\r\n';
}

// Até 2 casas, sem zeros à direita: 82.40 → "82,4".
String _decimal(double d) =>
    d.toStringAsFixed(2).replaceFirst(RegExp(r'0+$'), '').replaceFirst(RegExp(r'\.$'), '').replaceAll('.', ',');

/// Tipos de exportação legível (doc 04, "Exportação legível").
enum TipoCsv {
  diario('Diário alimentar', 'diario'),
  series('Séries de treino', 'series'),
  medidas('Peso e medidas', 'medidas');

  const TipoCsv(this.rotulo, this.arquivo);
  final String rotulo, arquivo;
}

/// Só leitura. Período por `data_local`, de [de] (null = desde o início)
/// até [ate], inclusive; registros excluídos ficam de fora.
class ExportacaoCsv {
  ExportacaoCsv(this.db);
  final Banco db;

  Future<String> gerar(TipoCsv tipo, String? de, String ate) => switch (tipo) {
        TipoCsv.diario => diario(de, ate),
        TipoCsv.series => series(de, ate),
        TipoCsv.medidas => medidas(de, ate),
      };

  Expression<bool> _periodo(GeneratedColumn<String> dia, String? de, String ate) =>
      dia.isSmallerOrEqualValue(ate) & (de == null ? const Constant(true) : dia.isBiggerOrEqualValue(de));

  /// Uma linha por alimento registrado, com kcal e macros já calculados.
  Future<String> diario(String? de, String ate) async {
    final q = db.select(db.registrosAlimento).join([
      innerJoin(db.refeicoes, db.refeicoes.id.equalsExp(db.registrosAlimento.refeicaoId)),
    ])
      ..where(db.registrosAlimento.excluidoEm.isNull() &
          db.refeicoes.excluidoEm.isNull() &
          _periodo(db.refeicoes.dataLocal, de, ate))
      ..orderBy([OrderingTerm.asc(db.refeicoes.dataLocal), OrderingTerm.asc(db.refeicoes.instante)]);
    return csv([
      ['data', 'refeicao', 'alimento', 'quantidade', 'unidade', 'gramas', 'kcal', 'proteina_g', 'carboidrato_g', 'gordura_g'],
      for (final l in await q.get())
        if ((l.readTable(db.refeicoes), l.readTable(db.registrosAlimento)) case (final r, final a))
          if (valoresDoRegistro(a) case final m)
            [r.dataLocal, nomeRefeicao(r.tipo), a.nome, a.quantidade, a.unidade, a.gramas, m.kcal, m.proteinaG, m.carboidratoG, m.gorduraG],
    ]);
  }

  /// Uma linha por série das sessões finalizadas.
  Future<String> series(String? de, String ate) async {
    final q = db.select(db.series).join([
      innerJoin(db.sessoesTreino, db.sessoesTreino.id.equalsExp(db.series.sessaoId)),
      innerJoin(db.exercicios, db.exercicios.id.equalsExp(db.series.exercicioId)),
    ])
      ..where(db.series.excluidoEm.isNull() &
          db.sessoesTreino.excluidoEm.isNull() &
          db.sessoesTreino.fim.isNotNull() &
          _periodo(db.sessoesTreino.dataLocal, de, ate))
      ..orderBy([OrderingTerm.asc(db.sessoesTreino.inicio), OrderingTerm.asc(db.series.ordem)]);
    return csv([
      ['data', 'sessao', 'exercicio', 'ordem', 'tipo', 'carga_kg', 'repeticoes', 'rpe', 'duracao_min', 'distancia_km', 'concluida'],
      for (final l in await q.get())
        if ((l.readTable(db.sessoesTreino), l.readTable(db.exercicios), l.readTable(db.series)) case (final s, final e, final x))
          [
            s.dataLocal, s.nome, e.nome, x.ordem, x.tipo, x.cargaKg, x.repeticoes, x.rpe, //
            x.duracaoS == null ? null : x.duracaoS! / 60,
            x.distanciaM == null ? null : x.distanciaM! / 1000,
            x.concluida ? 'sim' : 'não',
          ],
    ]);
  }

  /// Uma linha por medida (peso, % de gordura e circunferências).
  Future<String> medidas(String? de, String ate) async {
    final l = await (db.select(db.medidas)
          ..where((m) => m.excluidoEm.isNull() & _periodo(m.dataLocal, de, ate))
          ..orderBy([(m) => OrderingTerm.asc(m.instante)]))
        .get();
    return csv([
      ['data', 'hora', 'medida', 'valor', 'unidade', 'origem'],
      for (final m in l)
        [
          m.dataLocal,
          m.instante.toLocal().toIso8601String().substring(11, 16),
          tiposMedida[m.tipo]?.rotulo ?? m.tipo,
          m.valor,
          m.unidade,
          m.origem == 'usuario' ? 'app' : (m.origemApp ?? 'Health Connect'),
        ],
    ]);
  }
}
