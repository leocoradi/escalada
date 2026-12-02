// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'banco.dart';

// ignore_for_file: type=lint
class $MedidasTable extends Medidas with TableInfo<$MedidasTable, Medida> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MedidasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _criadoEmMeta = const VerificationMeta(
    'criadoEm',
  );
  @override
  late final GeneratedColumn<DateTime> criadoEm = GeneratedColumn<DateTime>(
    'criado_em',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _atualizadoEmMeta = const VerificationMeta(
    'atualizadoEm',
  );
  @override
  late final GeneratedColumn<DateTime> atualizadoEm = GeneratedColumn<DateTime>(
    'atualizado_em',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _excluidoEmMeta = const VerificationMeta(
    'excluidoEm',
  );
  @override
  late final GeneratedColumn<DateTime> excluidoEm = GeneratedColumn<DateTime>(
    'excluido_em',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _versaoMeta = const VerificationMeta('versao');
  @override
  late final GeneratedColumn<int> versao = GeneratedColumn<int>(
    'versao',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _tipoMeta = const VerificationMeta('tipo');
  @override
  late final GeneratedColumn<String> tipo = GeneratedColumn<String>(
    'tipo',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valorMeta = const VerificationMeta('valor');
  @override
  late final GeneratedColumn<double> valor = GeneratedColumn<double>(
    'valor',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unidadeMeta = const VerificationMeta(
    'unidade',
  );
  @override
  late final GeneratedColumn<String> unidade = GeneratedColumn<String>(
    'unidade',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _instanteMeta = const VerificationMeta(
    'instante',
  );
  @override
  late final GeneratedColumn<DateTime> instante = GeneratedColumn<DateTime>(
    'instante',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dataLocalMeta = const VerificationMeta(
    'dataLocal',
  );
  @override
  late final GeneratedColumn<String> dataLocal = GeneratedColumn<String>(
    'data_local',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fusoMeta = const VerificationMeta('fuso');
  @override
  late final GeneratedColumn<String> fuso = GeneratedColumn<String>(
    'fuso',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _origemMeta = const VerificationMeta('origem');
  @override
  late final GeneratedColumn<String> origem = GeneratedColumn<String>(
    'origem',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _origemAppMeta = const VerificationMeta(
    'origemApp',
  );
  @override
  late final GeneratedColumn<String> origemApp = GeneratedColumn<String>(
    'origem_app',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    criadoEm,
    atualizadoEm,
    excluidoEm,
    versao,
    tipo,
    valor,
    unidade,
    instante,
    dataLocal,
    fuso,
    origem,
    origemApp,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'medidas';
  @override
  VerificationContext validateIntegrity(
    Insertable<Medida> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('criado_em')) {
      context.handle(
        _criadoEmMeta,
        criadoEm.isAcceptableOrUnknown(data['criado_em']!, _criadoEmMeta),
      );
    } else if (isInserting) {
      context.missing(_criadoEmMeta);
    }
    if (data.containsKey('atualizado_em')) {
      context.handle(
        _atualizadoEmMeta,
        atualizadoEm.isAcceptableOrUnknown(
          data['atualizado_em']!,
          _atualizadoEmMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_atualizadoEmMeta);
    }
    if (data.containsKey('excluido_em')) {
      context.handle(
        _excluidoEmMeta,
        excluidoEm.isAcceptableOrUnknown(data['excluido_em']!, _excluidoEmMeta),
      );
    }
    if (data.containsKey('versao')) {
      context.handle(
        _versaoMeta,
        versao.isAcceptableOrUnknown(data['versao']!, _versaoMeta),
      );
    }
    if (data.containsKey('tipo')) {
      context.handle(
        _tipoMeta,
        tipo.isAcceptableOrUnknown(data['tipo']!, _tipoMeta),
      );
    } else if (isInserting) {
      context.missing(_tipoMeta);
    }
    if (data.containsKey('valor')) {
      context.handle(
        _valorMeta,
        valor.isAcceptableOrUnknown(data['valor']!, _valorMeta),
      );
    } else if (isInserting) {
      context.missing(_valorMeta);
    }
    if (data.containsKey('unidade')) {
      context.handle(
        _unidadeMeta,
        unidade.isAcceptableOrUnknown(data['unidade']!, _unidadeMeta),
      );
    } else if (isInserting) {
      context.missing(_unidadeMeta);
    }
    if (data.containsKey('instante')) {
      context.handle(
        _instanteMeta,
        instante.isAcceptableOrUnknown(data['instante']!, _instanteMeta),
      );
    } else if (isInserting) {
      context.missing(_instanteMeta);
    }
    if (data.containsKey('data_local')) {
      context.handle(
        _dataLocalMeta,
        dataLocal.isAcceptableOrUnknown(data['data_local']!, _dataLocalMeta),
      );
    } else if (isInserting) {
      context.missing(_dataLocalMeta);
    }
    if (data.containsKey('fuso')) {
      context.handle(
        _fusoMeta,
        fuso.isAcceptableOrUnknown(data['fuso']!, _fusoMeta),
      );
    } else if (isInserting) {
      context.missing(_fusoMeta);
    }
    if (data.containsKey('origem')) {
      context.handle(
        _origemMeta,
        origem.isAcceptableOrUnknown(data['origem']!, _origemMeta),
      );
    } else if (isInserting) {
      context.missing(_origemMeta);
    }
    if (data.containsKey('origem_app')) {
      context.handle(
        _origemAppMeta,
        origemApp.isAcceptableOrUnknown(data['origem_app']!, _origemAppMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Medida map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Medida(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      criadoEm: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}criado_em'],
      )!,
      atualizadoEm: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}atualizado_em'],
      )!,
      excluidoEm: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}excluido_em'],
      ),
      versao: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}versao'],
      )!,
      tipo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tipo'],
      )!,
      valor: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}valor'],
      )!,
      unidade: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unidade'],
      )!,
      instante: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}instante'],
      )!,
      dataLocal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}data_local'],
      )!,
      fuso: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fuso'],
      )!,
      origem: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}origem'],
      )!,
      origemApp: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}origem_app'],
      ),
    );
  }

  @override
  $MedidasTable createAlias(String alias) {
    return $MedidasTable(attachedDatabase, alias);
  }
}

class Medida extends DataClass implements Insertable<Medida> {
  final String id;
  final DateTime criadoEm;
  final DateTime atualizadoEm;
  final DateTime? excluidoEm;
  final int versao;
  final String tipo;
  final double valor;
  final String unidade;
  final DateTime instante;
  final String dataLocal;
  final String fuso;
  final String origem;
  final String? origemApp;
  const Medida({
    required this.id,
    required this.criadoEm,
    required this.atualizadoEm,
    this.excluidoEm,
    required this.versao,
    required this.tipo,
    required this.valor,
    required this.unidade,
    required this.instante,
    required this.dataLocal,
    required this.fuso,
    required this.origem,
    this.origemApp,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['criado_em'] = Variable<DateTime>(criadoEm);
    map['atualizado_em'] = Variable<DateTime>(atualizadoEm);
    if (!nullToAbsent || excluidoEm != null) {
      map['excluido_em'] = Variable<DateTime>(excluidoEm);
    }
    map['versao'] = Variable<int>(versao);
    map['tipo'] = Variable<String>(tipo);
    map['valor'] = Variable<double>(valor);
    map['unidade'] = Variable<String>(unidade);
    map['instante'] = Variable<DateTime>(instante);
    map['data_local'] = Variable<String>(dataLocal);
    map['fuso'] = Variable<String>(fuso);
    map['origem'] = Variable<String>(origem);
    if (!nullToAbsent || origemApp != null) {
      map['origem_app'] = Variable<String>(origemApp);
    }
    return map;
  }

  MedidasCompanion toCompanion(bool nullToAbsent) {
    return MedidasCompanion(
      id: Value(id),
      criadoEm: Value(criadoEm),
      atualizadoEm: Value(atualizadoEm),
      excluidoEm: excluidoEm == null && nullToAbsent
          ? const Value.absent()
          : Value(excluidoEm),
      versao: Value(versao),
      tipo: Value(tipo),
      valor: Value(valor),
      unidade: Value(unidade),
      instante: Value(instante),
      dataLocal: Value(dataLocal),
      fuso: Value(fuso),
      origem: Value(origem),
      origemApp: origemApp == null && nullToAbsent
          ? const Value.absent()
          : Value(origemApp),
    );
  }

  factory Medida.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Medida(
      id: serializer.fromJson<String>(json['id']),
      criadoEm: serializer.fromJson<DateTime>(json['criadoEm']),
      atualizadoEm: serializer.fromJson<DateTime>(json['atualizadoEm']),
      excluidoEm: serializer.fromJson<DateTime?>(json['excluidoEm']),
      versao: serializer.fromJson<int>(json['versao']),
      tipo: serializer.fromJson<String>(json['tipo']),
      valor: serializer.fromJson<double>(json['valor']),
      unidade: serializer.fromJson<String>(json['unidade']),
      instante: serializer.fromJson<DateTime>(json['instante']),
      dataLocal: serializer.fromJson<String>(json['dataLocal']),
      fuso: serializer.fromJson<String>(json['fuso']),
      origem: serializer.fromJson<String>(json['origem']),
      origemApp: serializer.fromJson<String?>(json['origemApp']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'criadoEm': serializer.toJson<DateTime>(criadoEm),
      'atualizadoEm': serializer.toJson<DateTime>(atualizadoEm),
      'excluidoEm': serializer.toJson<DateTime?>(excluidoEm),
      'versao': serializer.toJson<int>(versao),
      'tipo': serializer.toJson<String>(tipo),
      'valor': serializer.toJson<double>(valor),
      'unidade': serializer.toJson<String>(unidade),
      'instante': serializer.toJson<DateTime>(instante),
      'dataLocal': serializer.toJson<String>(dataLocal),
      'fuso': serializer.toJson<String>(fuso),
      'origem': serializer.toJson<String>(origem),
      'origemApp': serializer.toJson<String?>(origemApp),
    };
  }

  Medida copyWith({
    String? id,
    DateTime? criadoEm,
    DateTime? atualizadoEm,
    Value<DateTime?> excluidoEm = const Value.absent(),
    int? versao,
    String? tipo,
    double? valor,
    String? unidade,
    DateTime? instante,
    String? dataLocal,
    String? fuso,
    String? origem,
    Value<String?> origemApp = const Value.absent(),
  }) => Medida(
    id: id ?? this.id,
    criadoEm: criadoEm ?? this.criadoEm,
    atualizadoEm: atualizadoEm ?? this.atualizadoEm,
    excluidoEm: excluidoEm.present ? excluidoEm.value : this.excluidoEm,
    versao: versao ?? this.versao,
    tipo: tipo ?? this.tipo,
    valor: valor ?? this.valor,
    unidade: unidade ?? this.unidade,
    instante: instante ?? this.instante,
    dataLocal: dataLocal ?? this.dataLocal,
    fuso: fuso ?? this.fuso,
    origem: origem ?? this.origem,
    origemApp: origemApp.present ? origemApp.value : this.origemApp,
  );
  Medida copyWithCompanion(MedidasCompanion data) {
    return Medida(
      id: data.id.present ? data.id.value : this.id,
      criadoEm: data.criadoEm.present ? data.criadoEm.value : this.criadoEm,
      atualizadoEm: data.atualizadoEm.present
          ? data.atualizadoEm.value
          : this.atualizadoEm,
      excluidoEm: data.excluidoEm.present
          ? data.excluidoEm.value
          : this.excluidoEm,
      versao: data.versao.present ? data.versao.value : this.versao,
      tipo: data.tipo.present ? data.tipo.value : this.tipo,
      valor: data.valor.present ? data.valor.value : this.valor,
      unidade: data.unidade.present ? data.unidade.value : this.unidade,
      instante: data.instante.present ? data.instante.value : this.instante,
      dataLocal: data.dataLocal.present ? data.dataLocal.value : this.dataLocal,
      fuso: data.fuso.present ? data.fuso.value : this.fuso,
      origem: data.origem.present ? data.origem.value : this.origem,
      origemApp: data.origemApp.present ? data.origemApp.value : this.origemApp,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Medida(')
          ..write('id: $id, ')
          ..write('criadoEm: $criadoEm, ')
          ..write('atualizadoEm: $atualizadoEm, ')
          ..write('excluidoEm: $excluidoEm, ')
          ..write('versao: $versao, ')
          ..write('tipo: $tipo, ')
          ..write('valor: $valor, ')
          ..write('unidade: $unidade, ')
          ..write('instante: $instante, ')
          ..write('dataLocal: $dataLocal, ')
          ..write('fuso: $fuso, ')
          ..write('origem: $origem, ')
          ..write('origemApp: $origemApp')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    criadoEm,
    atualizadoEm,
    excluidoEm,
    versao,
    tipo,
    valor,
    unidade,
    instante,
    dataLocal,
    fuso,
    origem,
    origemApp,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Medida &&
          other.id == this.id &&
          other.criadoEm == this.criadoEm &&
          other.atualizadoEm == this.atualizadoEm &&
          other.excluidoEm == this.excluidoEm &&
          other.versao == this.versao &&
          other.tipo == this.tipo &&
          other.valor == this.valor &&
          other.unidade == this.unidade &&
          other.instante == this.instante &&
          other.dataLocal == this.dataLocal &&
          other.fuso == this.fuso &&
          other.origem == this.origem &&
          other.origemApp == this.origemApp);
}

class MedidasCompanion extends UpdateCompanion<Medida> {
  final Value<String> id;
  final Value<DateTime> criadoEm;
  final Value<DateTime> atualizadoEm;
  final Value<DateTime?> excluidoEm;
  final Value<int> versao;
  final Value<String> tipo;
  final Value<double> valor;
  final Value<String> unidade;
  final Value<DateTime> instante;
  final Value<String> dataLocal;
  final Value<String> fuso;
  final Value<String> origem;
  final Value<String?> origemApp;
  final Value<int> rowid;
  const MedidasCompanion({
    this.id = const Value.absent(),
    this.criadoEm = const Value.absent(),
    this.atualizadoEm = const Value.absent(),
    this.excluidoEm = const Value.absent(),
    this.versao = const Value.absent(),
    this.tipo = const Value.absent(),
    this.valor = const Value.absent(),
    this.unidade = const Value.absent(),
    this.instante = const Value.absent(),
    this.dataLocal = const Value.absent(),
    this.fuso = const Value.absent(),
    this.origem = const Value.absent(),
    this.origemApp = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MedidasCompanion.insert({
    required String id,
    required DateTime criadoEm,
    required DateTime atualizadoEm,
    this.excluidoEm = const Value.absent(),
    this.versao = const Value.absent(),
    required String tipo,
    required double valor,
    required String unidade,
    required DateTime instante,
    required String dataLocal,
    required String fuso,
    required String origem,
    this.origemApp = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       criadoEm = Value(criadoEm),
       atualizadoEm = Value(atualizadoEm),
       tipo = Value(tipo),
       valor = Value(valor),
       unidade = Value(unidade),
       instante = Value(instante),
       dataLocal = Value(dataLocal),
       fuso = Value(fuso),
       origem = Value(origem);
  static Insertable<Medida> custom({
    Expression<String>? id,
    Expression<DateTime>? criadoEm,
    Expression<DateTime>? atualizadoEm,
    Expression<DateTime>? excluidoEm,
    Expression<int>? versao,
    Expression<String>? tipo,
    Expression<double>? valor,
    Expression<String>? unidade,
    Expression<DateTime>? instante,
    Expression<String>? dataLocal,
    Expression<String>? fuso,
    Expression<String>? origem,
    Expression<String>? origemApp,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (criadoEm != null) 'criado_em': criadoEm,
      if (atualizadoEm != null) 'atualizado_em': atualizadoEm,
      if (excluidoEm != null) 'excluido_em': excluidoEm,
      if (versao != null) 'versao': versao,
      if (tipo != null) 'tipo': tipo,
      if (valor != null) 'valor': valor,
      if (unidade != null) 'unidade': unidade,
      if (instante != null) 'instante': instante,
      if (dataLocal != null) 'data_local': dataLocal,
      if (fuso != null) 'fuso': fuso,
      if (origem != null) 'origem': origem,
      if (origemApp != null) 'origem_app': origemApp,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MedidasCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? criadoEm,
    Value<DateTime>? atualizadoEm,
    Value<DateTime?>? excluidoEm,
    Value<int>? versao,
    Value<String>? tipo,
    Value<double>? valor,
    Value<String>? unidade,
    Value<DateTime>? instante,
    Value<String>? dataLocal,
    Value<String>? fuso,
    Value<String>? origem,
    Value<String?>? origemApp,
    Value<int>? rowid,
  }) {
    return MedidasCompanion(
      id: id ?? this.id,
      criadoEm: criadoEm ?? this.criadoEm,
      atualizadoEm: atualizadoEm ?? this.atualizadoEm,
      excluidoEm: excluidoEm ?? this.excluidoEm,
      versao: versao ?? this.versao,
      tipo: tipo ?? this.tipo,
      valor: valor ?? this.valor,
      unidade: unidade ?? this.unidade,
      instante: instante ?? this.instante,
      dataLocal: dataLocal ?? this.dataLocal,
      fuso: fuso ?? this.fuso,
      origem: origem ?? this.origem,
      origemApp: origemApp ?? this.origemApp,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (criadoEm.present) {
      map['criado_em'] = Variable<DateTime>(criadoEm.value);
    }
    if (atualizadoEm.present) {
      map['atualizado_em'] = Variable<DateTime>(atualizadoEm.value);
    }
    if (excluidoEm.present) {
      map['excluido_em'] = Variable<DateTime>(excluidoEm.value);
    }
    if (versao.present) {
      map['versao'] = Variable<int>(versao.value);
    }
    if (tipo.present) {
      map['tipo'] = Variable<String>(tipo.value);
    }
    if (valor.present) {
      map['valor'] = Variable<double>(valor.value);
    }
    if (unidade.present) {
      map['unidade'] = Variable<String>(unidade.value);
    }
    if (instante.present) {
      map['instante'] = Variable<DateTime>(instante.value);
    }
    if (dataLocal.present) {
      map['data_local'] = Variable<String>(dataLocal.value);
    }
    if (fuso.present) {
      map['fuso'] = Variable<String>(fuso.value);
    }
    if (origem.present) {
      map['origem'] = Variable<String>(origem.value);
    }
    if (origemApp.present) {
      map['origem_app'] = Variable<String>(origemApp.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MedidasCompanion(')
          ..write('id: $id, ')
          ..write('criadoEm: $criadoEm, ')
          ..write('atualizadoEm: $atualizadoEm, ')
          ..write('excluidoEm: $excluidoEm, ')
          ..write('versao: $versao, ')
          ..write('tipo: $tipo, ')
          ..write('valor: $valor, ')
          ..write('unidade: $unidade, ')
          ..write('instante: $instante, ')
          ..write('dataLocal: $dataLocal, ')
          ..write('fuso: $fuso, ')
          ..write('origem: $origem, ')
          ..write('origemApp: $origemApp, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $VinculosHcTable extends VinculosHc
    with TableInfo<$VinculosHcTable, VinculosHcData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VinculosHcTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _entidadeMeta = const VerificationMeta(
    'entidade',
  );
  @override
  late final GeneratedColumn<String> entidade = GeneratedColumn<String>(
    'entidade',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _registroIdMeta = const VerificationMeta(
    'registroId',
  );
  @override
  late final GeneratedColumn<String> registroId = GeneratedColumn<String>(
    'registro_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hcIdMeta = const VerificationMeta('hcId');
  @override
  late final GeneratedColumn<String> hcId = GeneratedColumn<String>(
    'hc_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _versaoEnviadaMeta = const VerificationMeta(
    'versaoEnviada',
  );
  @override
  late final GeneratedColumn<int> versaoEnviada = GeneratedColumn<int>(
    'versao_enviada',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _estadoMeta = const VerificationMeta('estado');
  @override
  late final GeneratedColumn<String> estado = GeneratedColumn<String>(
    'estado',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ultimoErroMeta = const VerificationMeta(
    'ultimoErro',
  );
  @override
  late final GeneratedColumn<String> ultimoErro = GeneratedColumn<String>(
    'ultimo_erro',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _atualizadoEmMeta = const VerificationMeta(
    'atualizadoEm',
  );
  @override
  late final GeneratedColumn<DateTime> atualizadoEm = GeneratedColumn<DateTime>(
    'atualizado_em',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    entidade,
    registroId,
    hcId,
    versaoEnviada,
    estado,
    ultimoErro,
    atualizadoEm,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'vinculos_hc';
  @override
  VerificationContext validateIntegrity(
    Insertable<VinculosHcData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('entidade')) {
      context.handle(
        _entidadeMeta,
        entidade.isAcceptableOrUnknown(data['entidade']!, _entidadeMeta),
      );
    } else if (isInserting) {
      context.missing(_entidadeMeta);
    }
    if (data.containsKey('registro_id')) {
      context.handle(
        _registroIdMeta,
        registroId.isAcceptableOrUnknown(data['registro_id']!, _registroIdMeta),
      );
    } else if (isInserting) {
      context.missing(_registroIdMeta);
    }
    if (data.containsKey('hc_id')) {
      context.handle(
        _hcIdMeta,
        hcId.isAcceptableOrUnknown(data['hc_id']!, _hcIdMeta),
      );
    }
    if (data.containsKey('versao_enviada')) {
      context.handle(
        _versaoEnviadaMeta,
        versaoEnviada.isAcceptableOrUnknown(
          data['versao_enviada']!,
          _versaoEnviadaMeta,
        ),
      );
    }
    if (data.containsKey('estado')) {
      context.handle(
        _estadoMeta,
        estado.isAcceptableOrUnknown(data['estado']!, _estadoMeta),
      );
    } else if (isInserting) {
      context.missing(_estadoMeta);
    }
    if (data.containsKey('ultimo_erro')) {
      context.handle(
        _ultimoErroMeta,
        ultimoErro.isAcceptableOrUnknown(data['ultimo_erro']!, _ultimoErroMeta),
      );
    }
    if (data.containsKey('atualizado_em')) {
      context.handle(
        _atualizadoEmMeta,
        atualizadoEm.isAcceptableOrUnknown(
          data['atualizado_em']!,
          _atualizadoEmMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_atualizadoEmMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {entidade, registroId};
  @override
  VinculosHcData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VinculosHcData(
      entidade: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entidade'],
      )!,
      registroId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}registro_id'],
      )!,
      hcId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hc_id'],
      ),
      versaoEnviada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}versao_enviada'],
      ),
      estado: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}estado'],
      )!,
      ultimoErro: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ultimo_erro'],
      ),
      atualizadoEm: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}atualizado_em'],
      )!,
    );
  }

  @override
  $VinculosHcTable createAlias(String alias) {
    return $VinculosHcTable(attachedDatabase, alias);
  }
}

class VinculosHcData extends DataClass implements Insertable<VinculosHcData> {
  final String entidade;
  final String registroId;
  final String? hcId;
  final int? versaoEnviada;
  final String estado;
  final String? ultimoErro;
  final DateTime atualizadoEm;
  const VinculosHcData({
    required this.entidade,
    required this.registroId,
    this.hcId,
    this.versaoEnviada,
    required this.estado,
    this.ultimoErro,
    required this.atualizadoEm,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['entidade'] = Variable<String>(entidade);
    map['registro_id'] = Variable<String>(registroId);
    if (!nullToAbsent || hcId != null) {
      map['hc_id'] = Variable<String>(hcId);
    }
    if (!nullToAbsent || versaoEnviada != null) {
      map['versao_enviada'] = Variable<int>(versaoEnviada);
    }
    map['estado'] = Variable<String>(estado);
    if (!nullToAbsent || ultimoErro != null) {
      map['ultimo_erro'] = Variable<String>(ultimoErro);
    }
    map['atualizado_em'] = Variable<DateTime>(atualizadoEm);
    return map;
  }

  VinculosHcCompanion toCompanion(bool nullToAbsent) {
    return VinculosHcCompanion(
      entidade: Value(entidade),
      registroId: Value(registroId),
      hcId: hcId == null && nullToAbsent ? const Value.absent() : Value(hcId),
      versaoEnviada: versaoEnviada == null && nullToAbsent
          ? const Value.absent()
          : Value(versaoEnviada),
      estado: Value(estado),
      ultimoErro: ultimoErro == null && nullToAbsent
          ? const Value.absent()
          : Value(ultimoErro),
      atualizadoEm: Value(atualizadoEm),
    );
  }

  factory VinculosHcData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VinculosHcData(
      entidade: serializer.fromJson<String>(json['entidade']),
      registroId: serializer.fromJson<String>(json['registroId']),
      hcId: serializer.fromJson<String?>(json['hcId']),
      versaoEnviada: serializer.fromJson<int?>(json['versaoEnviada']),
      estado: serializer.fromJson<String>(json['estado']),
      ultimoErro: serializer.fromJson<String?>(json['ultimoErro']),
      atualizadoEm: serializer.fromJson<DateTime>(json['atualizadoEm']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'entidade': serializer.toJson<String>(entidade),
      'registroId': serializer.toJson<String>(registroId),
      'hcId': serializer.toJson<String?>(hcId),
      'versaoEnviada': serializer.toJson<int?>(versaoEnviada),
      'estado': serializer.toJson<String>(estado),
      'ultimoErro': serializer.toJson<String?>(ultimoErro),
      'atualizadoEm': serializer.toJson<DateTime>(atualizadoEm),
    };
  }

  VinculosHcData copyWith({
    String? entidade,
    String? registroId,
    Value<String?> hcId = const Value.absent(),
    Value<int?> versaoEnviada = const Value.absent(),
    String? estado,
    Value<String?> ultimoErro = const Value.absent(),
    DateTime? atualizadoEm,
  }) => VinculosHcData(
    entidade: entidade ?? this.entidade,
    registroId: registroId ?? this.registroId,
    hcId: hcId.present ? hcId.value : this.hcId,
    versaoEnviada: versaoEnviada.present
        ? versaoEnviada.value
        : this.versaoEnviada,
    estado: estado ?? this.estado,
    ultimoErro: ultimoErro.present ? ultimoErro.value : this.ultimoErro,
    atualizadoEm: atualizadoEm ?? this.atualizadoEm,
  );
  VinculosHcData copyWithCompanion(VinculosHcCompanion data) {
    return VinculosHcData(
      entidade: data.entidade.present ? data.entidade.value : this.entidade,
      registroId: data.registroId.present
          ? data.registroId.value
          : this.registroId,
      hcId: data.hcId.present ? data.hcId.value : this.hcId,
      versaoEnviada: data.versaoEnviada.present
          ? data.versaoEnviada.value
          : this.versaoEnviada,
      estado: data.estado.present ? data.estado.value : this.estado,
      ultimoErro: data.ultimoErro.present
          ? data.ultimoErro.value
          : this.ultimoErro,
      atualizadoEm: data.atualizadoEm.present
          ? data.atualizadoEm.value
          : this.atualizadoEm,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VinculosHcData(')
          ..write('entidade: $entidade, ')
          ..write('registroId: $registroId, ')
          ..write('hcId: $hcId, ')
          ..write('versaoEnviada: $versaoEnviada, ')
          ..write('estado: $estado, ')
          ..write('ultimoErro: $ultimoErro, ')
          ..write('atualizadoEm: $atualizadoEm')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    entidade,
    registroId,
    hcId,
    versaoEnviada,
    estado,
    ultimoErro,
    atualizadoEm,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VinculosHcData &&
          other.entidade == this.entidade &&
          other.registroId == this.registroId &&
          other.hcId == this.hcId &&
          other.versaoEnviada == this.versaoEnviada &&
          other.estado == this.estado &&
          other.ultimoErro == this.ultimoErro &&
          other.atualizadoEm == this.atualizadoEm);
}

class VinculosHcCompanion extends UpdateCompanion<VinculosHcData> {
  final Value<String> entidade;
  final Value<String> registroId;
  final Value<String?> hcId;
  final Value<int?> versaoEnviada;
  final Value<String> estado;
  final Value<String?> ultimoErro;
  final Value<DateTime> atualizadoEm;
  final Value<int> rowid;
  const VinculosHcCompanion({
    this.entidade = const Value.absent(),
    this.registroId = const Value.absent(),
    this.hcId = const Value.absent(),
    this.versaoEnviada = const Value.absent(),
    this.estado = const Value.absent(),
    this.ultimoErro = const Value.absent(),
    this.atualizadoEm = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VinculosHcCompanion.insert({
    required String entidade,
    required String registroId,
    this.hcId = const Value.absent(),
    this.versaoEnviada = const Value.absent(),
    required String estado,
    this.ultimoErro = const Value.absent(),
    required DateTime atualizadoEm,
    this.rowid = const Value.absent(),
  }) : entidade = Value(entidade),
       registroId = Value(registroId),
       estado = Value(estado),
       atualizadoEm = Value(atualizadoEm);
  static Insertable<VinculosHcData> custom({
    Expression<String>? entidade,
    Expression<String>? registroId,
    Expression<String>? hcId,
    Expression<int>? versaoEnviada,
    Expression<String>? estado,
    Expression<String>? ultimoErro,
    Expression<DateTime>? atualizadoEm,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (entidade != null) 'entidade': entidade,
      if (registroId != null) 'registro_id': registroId,
      if (hcId != null) 'hc_id': hcId,
      if (versaoEnviada != null) 'versao_enviada': versaoEnviada,
      if (estado != null) 'estado': estado,
      if (ultimoErro != null) 'ultimo_erro': ultimoErro,
      if (atualizadoEm != null) 'atualizado_em': atualizadoEm,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VinculosHcCompanion copyWith({
    Value<String>? entidade,
    Value<String>? registroId,
    Value<String?>? hcId,
    Value<int?>? versaoEnviada,
    Value<String>? estado,
    Value<String?>? ultimoErro,
    Value<DateTime>? atualizadoEm,
    Value<int>? rowid,
  }) {
    return VinculosHcCompanion(
      entidade: entidade ?? this.entidade,
      registroId: registroId ?? this.registroId,
      hcId: hcId ?? this.hcId,
      versaoEnviada: versaoEnviada ?? this.versaoEnviada,
      estado: estado ?? this.estado,
      ultimoErro: ultimoErro ?? this.ultimoErro,
      atualizadoEm: atualizadoEm ?? this.atualizadoEm,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (entidade.present) {
      map['entidade'] = Variable<String>(entidade.value);
    }
    if (registroId.present) {
      map['registro_id'] = Variable<String>(registroId.value);
    }
    if (hcId.present) {
      map['hc_id'] = Variable<String>(hcId.value);
    }
    if (versaoEnviada.present) {
      map['versao_enviada'] = Variable<int>(versaoEnviada.value);
    }
    if (estado.present) {
      map['estado'] = Variable<String>(estado.value);
    }
    if (ultimoErro.present) {
      map['ultimo_erro'] = Variable<String>(ultimoErro.value);
    }
    if (atualizadoEm.present) {
      map['atualizado_em'] = Variable<DateTime>(atualizadoEm.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VinculosHcCompanion(')
          ..write('entidade: $entidade, ')
          ..write('registroId: $registroId, ')
          ..write('hcId: $hcId, ')
          ..write('versaoEnviada: $versaoEnviada, ')
          ..write('estado: $estado, ')
          ..write('ultimoErro: $ultimoErro, ')
          ..write('atualizadoEm: $atualizadoEm, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AppMetaTable extends AppMeta with TableInfo<$AppMetaTable, AppMetaData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppMetaTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _chaveMeta = const VerificationMeta('chave');
  @override
  late final GeneratedColumn<String> chave = GeneratedColumn<String>(
    'chave',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valorMeta = const VerificationMeta('valor');
  @override
  late final GeneratedColumn<String> valor = GeneratedColumn<String>(
    'valor',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [chave, valor];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_meta';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppMetaData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('chave')) {
      context.handle(
        _chaveMeta,
        chave.isAcceptableOrUnknown(data['chave']!, _chaveMeta),
      );
    } else if (isInserting) {
      context.missing(_chaveMeta);
    }
    if (data.containsKey('valor')) {
      context.handle(
        _valorMeta,
        valor.isAcceptableOrUnknown(data['valor']!, _valorMeta),
      );
    } else if (isInserting) {
      context.missing(_valorMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {chave};
  @override
  AppMetaData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppMetaData(
      chave: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}chave'],
      )!,
      valor: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}valor'],
      )!,
    );
  }

  @override
  $AppMetaTable createAlias(String alias) {
    return $AppMetaTable(attachedDatabase, alias);
  }
}

class AppMetaData extends DataClass implements Insertable<AppMetaData> {
  final String chave;
  final String valor;
  const AppMetaData({required this.chave, required this.valor});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['chave'] = Variable<String>(chave);
    map['valor'] = Variable<String>(valor);
    return map;
  }

  AppMetaCompanion toCompanion(bool nullToAbsent) {
    return AppMetaCompanion(chave: Value(chave), valor: Value(valor));
  }

  factory AppMetaData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppMetaData(
      chave: serializer.fromJson<String>(json['chave']),
      valor: serializer.fromJson<String>(json['valor']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'chave': serializer.toJson<String>(chave),
      'valor': serializer.toJson<String>(valor),
    };
  }

  AppMetaData copyWith({String? chave, String? valor}) =>
      AppMetaData(chave: chave ?? this.chave, valor: valor ?? this.valor);
  AppMetaData copyWithCompanion(AppMetaCompanion data) {
    return AppMetaData(
      chave: data.chave.present ? data.chave.value : this.chave,
      valor: data.valor.present ? data.valor.value : this.valor,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppMetaData(')
          ..write('chave: $chave, ')
          ..write('valor: $valor')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(chave, valor);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppMetaData &&
          other.chave == this.chave &&
          other.valor == this.valor);
}

class AppMetaCompanion extends UpdateCompanion<AppMetaData> {
  final Value<String> chave;
  final Value<String> valor;
  final Value<int> rowid;
  const AppMetaCompanion({
    this.chave = const Value.absent(),
    this.valor = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AppMetaCompanion.insert({
    required String chave,
    required String valor,
    this.rowid = const Value.absent(),
  }) : chave = Value(chave),
       valor = Value(valor);
  static Insertable<AppMetaData> custom({
    Expression<String>? chave,
    Expression<String>? valor,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (chave != null) 'chave': chave,
      if (valor != null) 'valor': valor,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AppMetaCompanion copyWith({
    Value<String>? chave,
    Value<String>? valor,
    Value<int>? rowid,
  }) {
    return AppMetaCompanion(
      chave: chave ?? this.chave,
      valor: valor ?? this.valor,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (chave.present) {
      map['chave'] = Variable<String>(chave.value);
    }
    if (valor.present) {
      map['valor'] = Variable<String>(valor.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppMetaCompanion(')
          ..write('chave: $chave, ')
          ..write('valor: $valor, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AlimentosTable extends Alimentos
    with TableInfo<$AlimentosTable, Alimento> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AlimentosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _criadoEmMeta = const VerificationMeta(
    'criadoEm',
  );
  @override
  late final GeneratedColumn<DateTime> criadoEm = GeneratedColumn<DateTime>(
    'criado_em',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _atualizadoEmMeta = const VerificationMeta(
    'atualizadoEm',
  );
  @override
  late final GeneratedColumn<DateTime> atualizadoEm = GeneratedColumn<DateTime>(
    'atualizado_em',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _excluidoEmMeta = const VerificationMeta(
    'excluidoEm',
  );
  @override
  late final GeneratedColumn<DateTime> excluidoEm = GeneratedColumn<DateTime>(
    'excluido_em',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _versaoMeta = const VerificationMeta('versao');
  @override
  late final GeneratedColumn<int> versao = GeneratedColumn<int>(
    'versao',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _origemMeta = const VerificationMeta('origem');
  @override
  late final GeneratedColumn<String> origem = GeneratedColumn<String>(
    'origem',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _origemIdMeta = const VerificationMeta(
    'origemId',
  );
  @override
  late final GeneratedColumn<String> origemId = GeneratedColumn<String>(
    'origem_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nomeMeta = const VerificationMeta('nome');
  @override
  late final GeneratedColumn<String> nome = GeneratedColumn<String>(
    'nome',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _marcaMeta = const VerificationMeta('marca');
  @override
  late final GeneratedColumn<String> marca = GeneratedColumn<String>(
    'marca',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _grupoMeta = const VerificationMeta('grupo');
  @override
  late final GeneratedColumn<String> grupo = GeneratedColumn<String>(
    'grupo',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _baseMeta = const VerificationMeta('base');
  @override
  late final GeneratedColumn<String> base = GeneratedColumn<String>(
    'base',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kcalMeta = const VerificationMeta('kcal');
  @override
  late final GeneratedColumn<double> kcal = GeneratedColumn<double>(
    'kcal',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _proteinaGMeta = const VerificationMeta(
    'proteinaG',
  );
  @override
  late final GeneratedColumn<double> proteinaG = GeneratedColumn<double>(
    'proteina_g',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _carboidratoGMeta = const VerificationMeta(
    'carboidratoG',
  );
  @override
  late final GeneratedColumn<double> carboidratoG = GeneratedColumn<double>(
    'carboidrato_g',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _gorduraGMeta = const VerificationMeta(
    'gorduraG',
  );
  @override
  late final GeneratedColumn<double> gorduraG = GeneratedColumn<double>(
    'gordura_g',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fibraGMeta = const VerificationMeta('fibraG');
  @override
  late final GeneratedColumn<double> fibraG = GeneratedColumn<double>(
    'fibra_g',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sodioMgMeta = const VerificationMeta(
    'sodioMg',
  );
  @override
  late final GeneratedColumn<double> sodioMg = GeneratedColumn<double>(
    'sodio_mg',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _codigoBarrasMeta = const VerificationMeta(
    'codigoBarras',
  );
  @override
  late final GeneratedColumn<String> codigoBarras = GeneratedColumn<String>(
    'codigo_barras',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _favoritoMeta = const VerificationMeta(
    'favorito',
  );
  @override
  late final GeneratedColumn<bool> favorito = GeneratedColumn<bool>(
    'favorito',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("favorito" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _conferidoMeta = const VerificationMeta(
    'conferido',
  );
  @override
  late final GeneratedColumn<bool> conferido = GeneratedColumn<bool>(
    'conferido',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("conferido" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _versaoCatalogoMeta = const VerificationMeta(
    'versaoCatalogo',
  );
  @override
  late final GeneratedColumn<String> versaoCatalogo = GeneratedColumn<String>(
    'versao_catalogo',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _termosBuscaMeta = const VerificationMeta(
    'termosBusca',
  );
  @override
  late final GeneratedColumn<String> termosBusca = GeneratedColumn<String>(
    'termos_busca',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    criadoEm,
    atualizadoEm,
    excluidoEm,
    versao,
    origem,
    origemId,
    nome,
    marca,
    grupo,
    base,
    kcal,
    proteinaG,
    carboidratoG,
    gorduraG,
    fibraG,
    sodioMg,
    codigoBarras,
    favorito,
    conferido,
    versaoCatalogo,
    termosBusca,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'alimentos';
  @override
  VerificationContext validateIntegrity(
    Insertable<Alimento> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('criado_em')) {
      context.handle(
        _criadoEmMeta,
        criadoEm.isAcceptableOrUnknown(data['criado_em']!, _criadoEmMeta),
      );
    } else if (isInserting) {
      context.missing(_criadoEmMeta);
    }
    if (data.containsKey('atualizado_em')) {
      context.handle(
        _atualizadoEmMeta,
        atualizadoEm.isAcceptableOrUnknown(
          data['atualizado_em']!,
          _atualizadoEmMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_atualizadoEmMeta);
    }
    if (data.containsKey('excluido_em')) {
      context.handle(
        _excluidoEmMeta,
        excluidoEm.isAcceptableOrUnknown(data['excluido_em']!, _excluidoEmMeta),
      );
    }
    if (data.containsKey('versao')) {
      context.handle(
        _versaoMeta,
        versao.isAcceptableOrUnknown(data['versao']!, _versaoMeta),
      );
    }
    if (data.containsKey('origem')) {
      context.handle(
        _origemMeta,
        origem.isAcceptableOrUnknown(data['origem']!, _origemMeta),
      );
    } else if (isInserting) {
      context.missing(_origemMeta);
    }
    if (data.containsKey('origem_id')) {
      context.handle(
        _origemIdMeta,
        origemId.isAcceptableOrUnknown(data['origem_id']!, _origemIdMeta),
      );
    }
    if (data.containsKey('nome')) {
      context.handle(
        _nomeMeta,
        nome.isAcceptableOrUnknown(data['nome']!, _nomeMeta),
      );
    } else if (isInserting) {
      context.missing(_nomeMeta);
    }
    if (data.containsKey('marca')) {
      context.handle(
        _marcaMeta,
        marca.isAcceptableOrUnknown(data['marca']!, _marcaMeta),
      );
    }
    if (data.containsKey('grupo')) {
      context.handle(
        _grupoMeta,
        grupo.isAcceptableOrUnknown(data['grupo']!, _grupoMeta),
      );
    }
    if (data.containsKey('base')) {
      context.handle(
        _baseMeta,
        base.isAcceptableOrUnknown(data['base']!, _baseMeta),
      );
    } else if (isInserting) {
      context.missing(_baseMeta);
    }
    if (data.containsKey('kcal')) {
      context.handle(
        _kcalMeta,
        kcal.isAcceptableOrUnknown(data['kcal']!, _kcalMeta),
      );
    }
    if (data.containsKey('proteina_g')) {
      context.handle(
        _proteinaGMeta,
        proteinaG.isAcceptableOrUnknown(data['proteina_g']!, _proteinaGMeta),
      );
    }
    if (data.containsKey('carboidrato_g')) {
      context.handle(
        _carboidratoGMeta,
        carboidratoG.isAcceptableOrUnknown(
          data['carboidrato_g']!,
          _carboidratoGMeta,
        ),
      );
    }
    if (data.containsKey('gordura_g')) {
      context.handle(
        _gorduraGMeta,
        gorduraG.isAcceptableOrUnknown(data['gordura_g']!, _gorduraGMeta),
      );
    }
    if (data.containsKey('fibra_g')) {
      context.handle(
        _fibraGMeta,
        fibraG.isAcceptableOrUnknown(data['fibra_g']!, _fibraGMeta),
      );
    }
    if (data.containsKey('sodio_mg')) {
      context.handle(
        _sodioMgMeta,
        sodioMg.isAcceptableOrUnknown(data['sodio_mg']!, _sodioMgMeta),
      );
    }
    if (data.containsKey('codigo_barras')) {
      context.handle(
        _codigoBarrasMeta,
        codigoBarras.isAcceptableOrUnknown(
          data['codigo_barras']!,
          _codigoBarrasMeta,
        ),
      );
    }
    if (data.containsKey('favorito')) {
      context.handle(
        _favoritoMeta,
        favorito.isAcceptableOrUnknown(data['favorito']!, _favoritoMeta),
      );
    }
    if (data.containsKey('conferido')) {
      context.handle(
        _conferidoMeta,
        conferido.isAcceptableOrUnknown(data['conferido']!, _conferidoMeta),
      );
    }
    if (data.containsKey('versao_catalogo')) {
      context.handle(
        _versaoCatalogoMeta,
        versaoCatalogo.isAcceptableOrUnknown(
          data['versao_catalogo']!,
          _versaoCatalogoMeta,
        ),
      );
    }
    if (data.containsKey('termos_busca')) {
      context.handle(
        _termosBuscaMeta,
        termosBusca.isAcceptableOrUnknown(
          data['termos_busca']!,
          _termosBuscaMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Alimento map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Alimento(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      criadoEm: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}criado_em'],
      )!,
      atualizadoEm: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}atualizado_em'],
      )!,
      excluidoEm: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}excluido_em'],
      ),
      versao: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}versao'],
      )!,
      origem: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}origem'],
      )!,
      origemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}origem_id'],
      ),
      nome: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nome'],
      )!,
      marca: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}marca'],
      ),
      grupo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}grupo'],
      ),
      base: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}base'],
      )!,
      kcal: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}kcal'],
      ),
      proteinaG: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}proteina_g'],
      ),
      carboidratoG: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}carboidrato_g'],
      ),
      gorduraG: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}gordura_g'],
      ),
      fibraG: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}fibra_g'],
      ),
      sodioMg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}sodio_mg'],
      ),
      codigoBarras: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}codigo_barras'],
      ),
      favorito: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}favorito'],
      )!,
      conferido: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}conferido'],
      )!,
      versaoCatalogo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}versao_catalogo'],
      ),
      termosBusca: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}termos_busca'],
      ),
    );
  }

  @override
  $AlimentosTable createAlias(String alias) {
    return $AlimentosTable(attachedDatabase, alias);
  }
}

class Alimento extends DataClass implements Insertable<Alimento> {
  final String id;
  final DateTime criadoEm;
  final DateTime atualizadoEm;
  final DateTime? excluidoEm;
  final int versao;
  final String origem;
  final String? origemId;
  final String nome;
  final String? marca;
  final String? grupo;
  final String base;
  final double? kcal;
  final double? proteinaG;
  final double? carboidratoG;
  final double? gorduraG;
  final double? fibraG;
  final double? sodioMg;
  final String? codigoBarras;
  final bool favorito;
  final bool conferido;
  final String? versaoCatalogo;
  final String? termosBusca;
  const Alimento({
    required this.id,
    required this.criadoEm,
    required this.atualizadoEm,
    this.excluidoEm,
    required this.versao,
    required this.origem,
    this.origemId,
    required this.nome,
    this.marca,
    this.grupo,
    required this.base,
    this.kcal,
    this.proteinaG,
    this.carboidratoG,
    this.gorduraG,
    this.fibraG,
    this.sodioMg,
    this.codigoBarras,
    required this.favorito,
    required this.conferido,
    this.versaoCatalogo,
    this.termosBusca,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['criado_em'] = Variable<DateTime>(criadoEm);
    map['atualizado_em'] = Variable<DateTime>(atualizadoEm);
    if (!nullToAbsent || excluidoEm != null) {
      map['excluido_em'] = Variable<DateTime>(excluidoEm);
    }
    map['versao'] = Variable<int>(versao);
    map['origem'] = Variable<String>(origem);
    if (!nullToAbsent || origemId != null) {
      map['origem_id'] = Variable<String>(origemId);
    }
    map['nome'] = Variable<String>(nome);
    if (!nullToAbsent || marca != null) {
      map['marca'] = Variable<String>(marca);
    }
    if (!nullToAbsent || grupo != null) {
      map['grupo'] = Variable<String>(grupo);
    }
    map['base'] = Variable<String>(base);
    if (!nullToAbsent || kcal != null) {
      map['kcal'] = Variable<double>(kcal);
    }
    if (!nullToAbsent || proteinaG != null) {
      map['proteina_g'] = Variable<double>(proteinaG);
    }
    if (!nullToAbsent || carboidratoG != null) {
      map['carboidrato_g'] = Variable<double>(carboidratoG);
    }
    if (!nullToAbsent || gorduraG != null) {
      map['gordura_g'] = Variable<double>(gorduraG);
    }
    if (!nullToAbsent || fibraG != null) {
      map['fibra_g'] = Variable<double>(fibraG);
    }
    if (!nullToAbsent || sodioMg != null) {
      map['sodio_mg'] = Variable<double>(sodioMg);
    }
    if (!nullToAbsent || codigoBarras != null) {
      map['codigo_barras'] = Variable<String>(codigoBarras);
    }
    map['favorito'] = Variable<bool>(favorito);
    map['conferido'] = Variable<bool>(conferido);
    if (!nullToAbsent || versaoCatalogo != null) {
      map['versao_catalogo'] = Variable<String>(versaoCatalogo);
    }
    if (!nullToAbsent || termosBusca != null) {
      map['termos_busca'] = Variable<String>(termosBusca);
    }
    return map;
  }

  AlimentosCompanion toCompanion(bool nullToAbsent) {
    return AlimentosCompanion(
      id: Value(id),
      criadoEm: Value(criadoEm),
      atualizadoEm: Value(atualizadoEm),
      excluidoEm: excluidoEm == null && nullToAbsent
          ? const Value.absent()
          : Value(excluidoEm),
      versao: Value(versao),
      origem: Value(origem),
      origemId: origemId == null && nullToAbsent
          ? const Value.absent()
          : Value(origemId),
      nome: Value(nome),
      marca: marca == null && nullToAbsent
          ? const Value.absent()
          : Value(marca),
      grupo: grupo == null && nullToAbsent
          ? const Value.absent()
          : Value(grupo),
      base: Value(base),
      kcal: kcal == null && nullToAbsent ? const Value.absent() : Value(kcal),
      proteinaG: proteinaG == null && nullToAbsent
          ? const Value.absent()
          : Value(proteinaG),
      carboidratoG: carboidratoG == null && nullToAbsent
          ? const Value.absent()
          : Value(carboidratoG),
      gorduraG: gorduraG == null && nullToAbsent
          ? const Value.absent()
          : Value(gorduraG),
      fibraG: fibraG == null && nullToAbsent
          ? const Value.absent()
          : Value(fibraG),
      sodioMg: sodioMg == null && nullToAbsent
          ? const Value.absent()
          : Value(sodioMg),
      codigoBarras: codigoBarras == null && nullToAbsent
          ? const Value.absent()
          : Value(codigoBarras),
      favorito: Value(favorito),
      conferido: Value(conferido),
      versaoCatalogo: versaoCatalogo == null && nullToAbsent
          ? const Value.absent()
          : Value(versaoCatalogo),
      termosBusca: termosBusca == null && nullToAbsent
          ? const Value.absent()
          : Value(termosBusca),
    );
  }

  factory Alimento.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Alimento(
      id: serializer.fromJson<String>(json['id']),
      criadoEm: serializer.fromJson<DateTime>(json['criadoEm']),
      atualizadoEm: serializer.fromJson<DateTime>(json['atualizadoEm']),
      excluidoEm: serializer.fromJson<DateTime?>(json['excluidoEm']),
      versao: serializer.fromJson<int>(json['versao']),
      origem: serializer.fromJson<String>(json['origem']),
      origemId: serializer.fromJson<String?>(json['origemId']),
      nome: serializer.fromJson<String>(json['nome']),
      marca: serializer.fromJson<String?>(json['marca']),
      grupo: serializer.fromJson<String?>(json['grupo']),
      base: serializer.fromJson<String>(json['base']),
      kcal: serializer.fromJson<double?>(json['kcal']),
      proteinaG: serializer.fromJson<double?>(json['proteinaG']),
      carboidratoG: serializer.fromJson<double?>(json['carboidratoG']),
      gorduraG: serializer.fromJson<double?>(json['gorduraG']),
      fibraG: serializer.fromJson<double?>(json['fibraG']),
      sodioMg: serializer.fromJson<double?>(json['sodioMg']),
      codigoBarras: serializer.fromJson<String?>(json['codigoBarras']),
      favorito: serializer.fromJson<bool>(json['favorito']),
      conferido: serializer.fromJson<bool>(json['conferido']),
      versaoCatalogo: serializer.fromJson<String?>(json['versaoCatalogo']),
      termosBusca: serializer.fromJson<String?>(json['termosBusca']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'criadoEm': serializer.toJson<DateTime>(criadoEm),
      'atualizadoEm': serializer.toJson<DateTime>(atualizadoEm),
      'excluidoEm': serializer.toJson<DateTime?>(excluidoEm),
      'versao': serializer.toJson<int>(versao),
      'origem': serializer.toJson<String>(origem),
      'origemId': serializer.toJson<String?>(origemId),
      'nome': serializer.toJson<String>(nome),
      'marca': serializer.toJson<String?>(marca),
      'grupo': serializer.toJson<String?>(grupo),
      'base': serializer.toJson<String>(base),
      'kcal': serializer.toJson<double?>(kcal),
      'proteinaG': serializer.toJson<double?>(proteinaG),
      'carboidratoG': serializer.toJson<double?>(carboidratoG),
      'gorduraG': serializer.toJson<double?>(gorduraG),
      'fibraG': serializer.toJson<double?>(fibraG),
      'sodioMg': serializer.toJson<double?>(sodioMg),
      'codigoBarras': serializer.toJson<String?>(codigoBarras),
      'favorito': serializer.toJson<bool>(favorito),
      'conferido': serializer.toJson<bool>(conferido),
      'versaoCatalogo': serializer.toJson<String?>(versaoCatalogo),
      'termosBusca': serializer.toJson<String?>(termosBusca),
    };
  }

  Alimento copyWith({
    String? id,
    DateTime? criadoEm,
    DateTime? atualizadoEm,
    Value<DateTime?> excluidoEm = const Value.absent(),
    int? versao,
    String? origem,
    Value<String?> origemId = const Value.absent(),
    String? nome,
    Value<String?> marca = const Value.absent(),
    Value<String?> grupo = const Value.absent(),
    String? base,
    Value<double?> kcal = const Value.absent(),
    Value<double?> proteinaG = const Value.absent(),
    Value<double?> carboidratoG = const Value.absent(),
    Value<double?> gorduraG = const Value.absent(),
    Value<double?> fibraG = const Value.absent(),
    Value<double?> sodioMg = const Value.absent(),
    Value<String?> codigoBarras = const Value.absent(),
    bool? favorito,
    bool? conferido,
    Value<String?> versaoCatalogo = const Value.absent(),
    Value<String?> termosBusca = const Value.absent(),
  }) => Alimento(
    id: id ?? this.id,
    criadoEm: criadoEm ?? this.criadoEm,
    atualizadoEm: atualizadoEm ?? this.atualizadoEm,
    excluidoEm: excluidoEm.present ? excluidoEm.value : this.excluidoEm,
    versao: versao ?? this.versao,
    origem: origem ?? this.origem,
    origemId: origemId.present ? origemId.value : this.origemId,
    nome: nome ?? this.nome,
    marca: marca.present ? marca.value : this.marca,
    grupo: grupo.present ? grupo.value : this.grupo,
    base: base ?? this.base,
    kcal: kcal.present ? kcal.value : this.kcal,
    proteinaG: proteinaG.present ? proteinaG.value : this.proteinaG,
    carboidratoG: carboidratoG.present ? carboidratoG.value : this.carboidratoG,
    gorduraG: gorduraG.present ? gorduraG.value : this.gorduraG,
    fibraG: fibraG.present ? fibraG.value : this.fibraG,
    sodioMg: sodioMg.present ? sodioMg.value : this.sodioMg,
    codigoBarras: codigoBarras.present ? codigoBarras.value : this.codigoBarras,
    favorito: favorito ?? this.favorito,
    conferido: conferido ?? this.conferido,
    versaoCatalogo: versaoCatalogo.present
        ? versaoCatalogo.value
        : this.versaoCatalogo,
    termosBusca: termosBusca.present ? termosBusca.value : this.termosBusca,
  );
  Alimento copyWithCompanion(AlimentosCompanion data) {
    return Alimento(
      id: data.id.present ? data.id.value : this.id,
      criadoEm: data.criadoEm.present ? data.criadoEm.value : this.criadoEm,
      atualizadoEm: data.atualizadoEm.present
          ? data.atualizadoEm.value
          : this.atualizadoEm,
      excluidoEm: data.excluidoEm.present
          ? data.excluidoEm.value
          : this.excluidoEm,
      versao: data.versao.present ? data.versao.value : this.versao,
      origem: data.origem.present ? data.origem.value : this.origem,
      origemId: data.origemId.present ? data.origemId.value : this.origemId,
      nome: data.nome.present ? data.nome.value : this.nome,
      marca: data.marca.present ? data.marca.value : this.marca,
      grupo: data.grupo.present ? data.grupo.value : this.grupo,
      base: data.base.present ? data.base.value : this.base,
      kcal: data.kcal.present ? data.kcal.value : this.kcal,
      proteinaG: data.proteinaG.present ? data.proteinaG.value : this.proteinaG,
      carboidratoG: data.carboidratoG.present
          ? data.carboidratoG.value
          : this.carboidratoG,
      gorduraG: data.gorduraG.present ? data.gorduraG.value : this.gorduraG,
      fibraG: data.fibraG.present ? data.fibraG.value : this.fibraG,
      sodioMg: data.sodioMg.present ? data.sodioMg.value : this.sodioMg,
      codigoBarras: data.codigoBarras.present
          ? data.codigoBarras.value
          : this.codigoBarras,
      favorito: data.favorito.present ? data.favorito.value : this.favorito,
      conferido: data.conferido.present ? data.conferido.value : this.conferido,
      versaoCatalogo: data.versaoCatalogo.present
          ? data.versaoCatalogo.value
          : this.versaoCatalogo,
      termosBusca: data.termosBusca.present
          ? data.termosBusca.value
          : this.termosBusca,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Alimento(')
          ..write('id: $id, ')
          ..write('criadoEm: $criadoEm, ')
          ..write('atualizadoEm: $atualizadoEm, ')
          ..write('excluidoEm: $excluidoEm, ')
          ..write('versao: $versao, ')
          ..write('origem: $origem, ')
          ..write('origemId: $origemId, ')
          ..write('nome: $nome, ')
          ..write('marca: $marca, ')
          ..write('grupo: $grupo, ')
          ..write('base: $base, ')
          ..write('kcal: $kcal, ')
          ..write('proteinaG: $proteinaG, ')
          ..write('carboidratoG: $carboidratoG, ')
          ..write('gorduraG: $gorduraG, ')
          ..write('fibraG: $fibraG, ')
          ..write('sodioMg: $sodioMg, ')
          ..write('codigoBarras: $codigoBarras, ')
          ..write('favorito: $favorito, ')
          ..write('conferido: $conferido, ')
          ..write('versaoCatalogo: $versaoCatalogo, ')
          ..write('termosBusca: $termosBusca')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    criadoEm,
    atualizadoEm,
    excluidoEm,
    versao,
    origem,
    origemId,
    nome,
    marca,
    grupo,
    base,
    kcal,
    proteinaG,
    carboidratoG,
    gorduraG,
    fibraG,
    sodioMg,
    codigoBarras,
    favorito,
    conferido,
    versaoCatalogo,
    termosBusca,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Alimento &&
          other.id == this.id &&
          other.criadoEm == this.criadoEm &&
          other.atualizadoEm == this.atualizadoEm &&
          other.excluidoEm == this.excluidoEm &&
          other.versao == this.versao &&
          other.origem == this.origem &&
          other.origemId == this.origemId &&
          other.nome == this.nome &&
          other.marca == this.marca &&
          other.grupo == this.grupo &&
          other.base == this.base &&
          other.kcal == this.kcal &&
          other.proteinaG == this.proteinaG &&
          other.carboidratoG == this.carboidratoG &&
          other.gorduraG == this.gorduraG &&
          other.fibraG == this.fibraG &&
          other.sodioMg == this.sodioMg &&
          other.codigoBarras == this.codigoBarras &&
          other.favorito == this.favorito &&
          other.conferido == this.conferido &&
          other.versaoCatalogo == this.versaoCatalogo &&
          other.termosBusca == this.termosBusca);
}

class AlimentosCompanion extends UpdateCompanion<Alimento> {
  final Value<String> id;
  final Value<DateTime> criadoEm;
  final Value<DateTime> atualizadoEm;
  final Value<DateTime?> excluidoEm;
  final Value<int> versao;
  final Value<String> origem;
  final Value<String?> origemId;
  final Value<String> nome;
  final Value<String?> marca;
  final Value<String?> grupo;
  final Value<String> base;
  final Value<double?> kcal;
  final Value<double?> proteinaG;
  final Value<double?> carboidratoG;
  final Value<double?> gorduraG;
  final Value<double?> fibraG;
  final Value<double?> sodioMg;
  final Value<String?> codigoBarras;
  final Value<bool> favorito;
  final Value<bool> conferido;
  final Value<String?> versaoCatalogo;
  final Value<String?> termosBusca;
  final Value<int> rowid;
  const AlimentosCompanion({
    this.id = const Value.absent(),
    this.criadoEm = const Value.absent(),
    this.atualizadoEm = const Value.absent(),
    this.excluidoEm = const Value.absent(),
    this.versao = const Value.absent(),
    this.origem = const Value.absent(),
    this.origemId = const Value.absent(),
    this.nome = const Value.absent(),
    this.marca = const Value.absent(),
    this.grupo = const Value.absent(),
    this.base = const Value.absent(),
    this.kcal = const Value.absent(),
    this.proteinaG = const Value.absent(),
    this.carboidratoG = const Value.absent(),
    this.gorduraG = const Value.absent(),
    this.fibraG = const Value.absent(),
    this.sodioMg = const Value.absent(),
    this.codigoBarras = const Value.absent(),
    this.favorito = const Value.absent(),
    this.conferido = const Value.absent(),
    this.versaoCatalogo = const Value.absent(),
    this.termosBusca = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AlimentosCompanion.insert({
    required String id,
    required DateTime criadoEm,
    required DateTime atualizadoEm,
    this.excluidoEm = const Value.absent(),
    this.versao = const Value.absent(),
    required String origem,
    this.origemId = const Value.absent(),
    required String nome,
    this.marca = const Value.absent(),
    this.grupo = const Value.absent(),
    required String base,
    this.kcal = const Value.absent(),
    this.proteinaG = const Value.absent(),
    this.carboidratoG = const Value.absent(),
    this.gorduraG = const Value.absent(),
    this.fibraG = const Value.absent(),
    this.sodioMg = const Value.absent(),
    this.codigoBarras = const Value.absent(),
    this.favorito = const Value.absent(),
    this.conferido = const Value.absent(),
    this.versaoCatalogo = const Value.absent(),
    this.termosBusca = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       criadoEm = Value(criadoEm),
       atualizadoEm = Value(atualizadoEm),
       origem = Value(origem),
       nome = Value(nome),
       base = Value(base);
  static Insertable<Alimento> custom({
    Expression<String>? id,
    Expression<DateTime>? criadoEm,
    Expression<DateTime>? atualizadoEm,
    Expression<DateTime>? excluidoEm,
    Expression<int>? versao,
    Expression<String>? origem,
    Expression<String>? origemId,
    Expression<String>? nome,
    Expression<String>? marca,
    Expression<String>? grupo,
    Expression<String>? base,
    Expression<double>? kcal,
    Expression<double>? proteinaG,
    Expression<double>? carboidratoG,
    Expression<double>? gorduraG,
    Expression<double>? fibraG,
    Expression<double>? sodioMg,
    Expression<String>? codigoBarras,
    Expression<bool>? favorito,
    Expression<bool>? conferido,
    Expression<String>? versaoCatalogo,
    Expression<String>? termosBusca,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (criadoEm != null) 'criado_em': criadoEm,
      if (atualizadoEm != null) 'atualizado_em': atualizadoEm,
      if (excluidoEm != null) 'excluido_em': excluidoEm,
      if (versao != null) 'versao': versao,
      if (origem != null) 'origem': origem,
      if (origemId != null) 'origem_id': origemId,
      if (nome != null) 'nome': nome,
      if (marca != null) 'marca': marca,
      if (grupo != null) 'grupo': grupo,
      if (base != null) 'base': base,
      if (kcal != null) 'kcal': kcal,
      if (proteinaG != null) 'proteina_g': proteinaG,
      if (carboidratoG != null) 'carboidrato_g': carboidratoG,
      if (gorduraG != null) 'gordura_g': gorduraG,
      if (fibraG != null) 'fibra_g': fibraG,
      if (sodioMg != null) 'sodio_mg': sodioMg,
      if (codigoBarras != null) 'codigo_barras': codigoBarras,
      if (favorito != null) 'favorito': favorito,
      if (conferido != null) 'conferido': conferido,
      if (versaoCatalogo != null) 'versao_catalogo': versaoCatalogo,
      if (termosBusca != null) 'termos_busca': termosBusca,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AlimentosCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? criadoEm,
    Value<DateTime>? atualizadoEm,
    Value<DateTime?>? excluidoEm,
    Value<int>? versao,
    Value<String>? origem,
    Value<String?>? origemId,
    Value<String>? nome,
    Value<String?>? marca,
    Value<String?>? grupo,
    Value<String>? base,
    Value<double?>? kcal,
    Value<double?>? proteinaG,
    Value<double?>? carboidratoG,
    Value<double?>? gorduraG,
    Value<double?>? fibraG,
    Value<double?>? sodioMg,
    Value<String?>? codigoBarras,
    Value<bool>? favorito,
    Value<bool>? conferido,
    Value<String?>? versaoCatalogo,
    Value<String?>? termosBusca,
    Value<int>? rowid,
  }) {
    return AlimentosCompanion(
      id: id ?? this.id,
      criadoEm: criadoEm ?? this.criadoEm,
      atualizadoEm: atualizadoEm ?? this.atualizadoEm,
      excluidoEm: excluidoEm ?? this.excluidoEm,
      versao: versao ?? this.versao,
      origem: origem ?? this.origem,
      origemId: origemId ?? this.origemId,
      nome: nome ?? this.nome,
      marca: marca ?? this.marca,
      grupo: grupo ?? this.grupo,
      base: base ?? this.base,
      kcal: kcal ?? this.kcal,
      proteinaG: proteinaG ?? this.proteinaG,
      carboidratoG: carboidratoG ?? this.carboidratoG,
      gorduraG: gorduraG ?? this.gorduraG,
      fibraG: fibraG ?? this.fibraG,
      sodioMg: sodioMg ?? this.sodioMg,
      codigoBarras: codigoBarras ?? this.codigoBarras,
      favorito: favorito ?? this.favorito,
      conferido: conferido ?? this.conferido,
      versaoCatalogo: versaoCatalogo ?? this.versaoCatalogo,
      termosBusca: termosBusca ?? this.termosBusca,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (criadoEm.present) {
      map['criado_em'] = Variable<DateTime>(criadoEm.value);
    }
    if (atualizadoEm.present) {
      map['atualizado_em'] = Variable<DateTime>(atualizadoEm.value);
    }
    if (excluidoEm.present) {
      map['excluido_em'] = Variable<DateTime>(excluidoEm.value);
    }
    if (versao.present) {
      map['versao'] = Variable<int>(versao.value);
    }
    if (origem.present) {
      map['origem'] = Variable<String>(origem.value);
    }
    if (origemId.present) {
      map['origem_id'] = Variable<String>(origemId.value);
    }
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    if (marca.present) {
      map['marca'] = Variable<String>(marca.value);
    }
    if (grupo.present) {
      map['grupo'] = Variable<String>(grupo.value);
    }
    if (base.present) {
      map['base'] = Variable<String>(base.value);
    }
    if (kcal.present) {
      map['kcal'] = Variable<double>(kcal.value);
    }
    if (proteinaG.present) {
      map['proteina_g'] = Variable<double>(proteinaG.value);
    }
    if (carboidratoG.present) {
      map['carboidrato_g'] = Variable<double>(carboidratoG.value);
    }
    if (gorduraG.present) {
      map['gordura_g'] = Variable<double>(gorduraG.value);
    }
    if (fibraG.present) {
      map['fibra_g'] = Variable<double>(fibraG.value);
    }
    if (sodioMg.present) {
      map['sodio_mg'] = Variable<double>(sodioMg.value);
    }
    if (codigoBarras.present) {
      map['codigo_barras'] = Variable<String>(codigoBarras.value);
    }
    if (favorito.present) {
      map['favorito'] = Variable<bool>(favorito.value);
    }
    if (conferido.present) {
      map['conferido'] = Variable<bool>(conferido.value);
    }
    if (versaoCatalogo.present) {
      map['versao_catalogo'] = Variable<String>(versaoCatalogo.value);
    }
    if (termosBusca.present) {
      map['termos_busca'] = Variable<String>(termosBusca.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AlimentosCompanion(')
          ..write('id: $id, ')
          ..write('criadoEm: $criadoEm, ')
          ..write('atualizadoEm: $atualizadoEm, ')
          ..write('excluidoEm: $excluidoEm, ')
          ..write('versao: $versao, ')
          ..write('origem: $origem, ')
          ..write('origemId: $origemId, ')
          ..write('nome: $nome, ')
          ..write('marca: $marca, ')
          ..write('grupo: $grupo, ')
          ..write('base: $base, ')
          ..write('kcal: $kcal, ')
          ..write('proteinaG: $proteinaG, ')
          ..write('carboidratoG: $carboidratoG, ')
          ..write('gorduraG: $gorduraG, ')
          ..write('fibraG: $fibraG, ')
          ..write('sodioMg: $sodioMg, ')
          ..write('codigoBarras: $codigoBarras, ')
          ..write('favorito: $favorito, ')
          ..write('conferido: $conferido, ')
          ..write('versaoCatalogo: $versaoCatalogo, ')
          ..write('termosBusca: $termosBusca, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PorcoesTable extends Porcoes with TableInfo<$PorcoesTable, Porcao> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PorcoesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _criadoEmMeta = const VerificationMeta(
    'criadoEm',
  );
  @override
  late final GeneratedColumn<DateTime> criadoEm = GeneratedColumn<DateTime>(
    'criado_em',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _atualizadoEmMeta = const VerificationMeta(
    'atualizadoEm',
  );
  @override
  late final GeneratedColumn<DateTime> atualizadoEm = GeneratedColumn<DateTime>(
    'atualizado_em',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _excluidoEmMeta = const VerificationMeta(
    'excluidoEm',
  );
  @override
  late final GeneratedColumn<DateTime> excluidoEm = GeneratedColumn<DateTime>(
    'excluido_em',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _versaoMeta = const VerificationMeta('versao');
  @override
  late final GeneratedColumn<int> versao = GeneratedColumn<int>(
    'versao',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _alimentoIdMeta = const VerificationMeta(
    'alimentoId',
  );
  @override
  late final GeneratedColumn<String> alimentoId = GeneratedColumn<String>(
    'alimento_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES alimentos (id)',
    ),
  );
  static const VerificationMeta _nomeMeta = const VerificationMeta('nome');
  @override
  late final GeneratedColumn<String> nome = GeneratedColumn<String>(
    'nome',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gramasMeta = const VerificationMeta('gramas');
  @override
  late final GeneratedColumn<double> gramas = GeneratedColumn<double>(
    'gramas',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    criadoEm,
    atualizadoEm,
    excluidoEm,
    versao,
    alimentoId,
    nome,
    gramas,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'porcoes';
  @override
  VerificationContext validateIntegrity(
    Insertable<Porcao> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('criado_em')) {
      context.handle(
        _criadoEmMeta,
        criadoEm.isAcceptableOrUnknown(data['criado_em']!, _criadoEmMeta),
      );
    } else if (isInserting) {
      context.missing(_criadoEmMeta);
    }
    if (data.containsKey('atualizado_em')) {
      context.handle(
        _atualizadoEmMeta,
        atualizadoEm.isAcceptableOrUnknown(
          data['atualizado_em']!,
          _atualizadoEmMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_atualizadoEmMeta);
    }
    if (data.containsKey('excluido_em')) {
      context.handle(
        _excluidoEmMeta,
        excluidoEm.isAcceptableOrUnknown(data['excluido_em']!, _excluidoEmMeta),
      );
    }
    if (data.containsKey('versao')) {
      context.handle(
        _versaoMeta,
        versao.isAcceptableOrUnknown(data['versao']!, _versaoMeta),
      );
    }
    if (data.containsKey('alimento_id')) {
      context.handle(
        _alimentoIdMeta,
        alimentoId.isAcceptableOrUnknown(data['alimento_id']!, _alimentoIdMeta),
      );
    } else if (isInserting) {
      context.missing(_alimentoIdMeta);
    }
    if (data.containsKey('nome')) {
      context.handle(
        _nomeMeta,
        nome.isAcceptableOrUnknown(data['nome']!, _nomeMeta),
      );
    } else if (isInserting) {
      context.missing(_nomeMeta);
    }
    if (data.containsKey('gramas')) {
      context.handle(
        _gramasMeta,
        gramas.isAcceptableOrUnknown(data['gramas']!, _gramasMeta),
      );
    } else if (isInserting) {
      context.missing(_gramasMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Porcao map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Porcao(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      criadoEm: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}criado_em'],
      )!,
      atualizadoEm: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}atualizado_em'],
      )!,
      excluidoEm: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}excluido_em'],
      ),
      versao: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}versao'],
      )!,
      alimentoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}alimento_id'],
      )!,
      nome: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nome'],
      )!,
      gramas: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}gramas'],
      )!,
    );
  }

  @override
  $PorcoesTable createAlias(String alias) {
    return $PorcoesTable(attachedDatabase, alias);
  }
}

class Porcao extends DataClass implements Insertable<Porcao> {
  final String id;
  final DateTime criadoEm;
  final DateTime atualizadoEm;
  final DateTime? excluidoEm;
  final int versao;
  final String alimentoId;
  final String nome;
  final double gramas;
  const Porcao({
    required this.id,
    required this.criadoEm,
    required this.atualizadoEm,
    this.excluidoEm,
    required this.versao,
    required this.alimentoId,
    required this.nome,
    required this.gramas,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['criado_em'] = Variable<DateTime>(criadoEm);
    map['atualizado_em'] = Variable<DateTime>(atualizadoEm);
    if (!nullToAbsent || excluidoEm != null) {
      map['excluido_em'] = Variable<DateTime>(excluidoEm);
    }
    map['versao'] = Variable<int>(versao);
    map['alimento_id'] = Variable<String>(alimentoId);
    map['nome'] = Variable<String>(nome);
    map['gramas'] = Variable<double>(gramas);
    return map;
  }

  PorcoesCompanion toCompanion(bool nullToAbsent) {
    return PorcoesCompanion(
      id: Value(id),
      criadoEm: Value(criadoEm),
      atualizadoEm: Value(atualizadoEm),
      excluidoEm: excluidoEm == null && nullToAbsent
          ? const Value.absent()
          : Value(excluidoEm),
      versao: Value(versao),
      alimentoId: Value(alimentoId),
      nome: Value(nome),
      gramas: Value(gramas),
    );
  }

  factory Porcao.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Porcao(
      id: serializer.fromJson<String>(json['id']),
      criadoEm: serializer.fromJson<DateTime>(json['criadoEm']),
      atualizadoEm: serializer.fromJson<DateTime>(json['atualizadoEm']),
      excluidoEm: serializer.fromJson<DateTime?>(json['excluidoEm']),
      versao: serializer.fromJson<int>(json['versao']),
      alimentoId: serializer.fromJson<String>(json['alimentoId']),
      nome: serializer.fromJson<String>(json['nome']),
      gramas: serializer.fromJson<double>(json['gramas']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'criadoEm': serializer.toJson<DateTime>(criadoEm),
      'atualizadoEm': serializer.toJson<DateTime>(atualizadoEm),
      'excluidoEm': serializer.toJson<DateTime?>(excluidoEm),
      'versao': serializer.toJson<int>(versao),
      'alimentoId': serializer.toJson<String>(alimentoId),
      'nome': serializer.toJson<String>(nome),
      'gramas': serializer.toJson<double>(gramas),
    };
  }

  Porcao copyWith({
    String? id,
    DateTime? criadoEm,
    DateTime? atualizadoEm,
    Value<DateTime?> excluidoEm = const Value.absent(),
    int? versao,
    String? alimentoId,
    String? nome,
    double? gramas,
  }) => Porcao(
    id: id ?? this.id,
    criadoEm: criadoEm ?? this.criadoEm,
    atualizadoEm: atualizadoEm ?? this.atualizadoEm,
    excluidoEm: excluidoEm.present ? excluidoEm.value : this.excluidoEm,
    versao: versao ?? this.versao,
    alimentoId: alimentoId ?? this.alimentoId,
    nome: nome ?? this.nome,
    gramas: gramas ?? this.gramas,
  );
  Porcao copyWithCompanion(PorcoesCompanion data) {
    return Porcao(
      id: data.id.present ? data.id.value : this.id,
      criadoEm: data.criadoEm.present ? data.criadoEm.value : this.criadoEm,
      atualizadoEm: data.atualizadoEm.present
          ? data.atualizadoEm.value
          : this.atualizadoEm,
      excluidoEm: data.excluidoEm.present
          ? data.excluidoEm.value
          : this.excluidoEm,
      versao: data.versao.present ? data.versao.value : this.versao,
      alimentoId: data.alimentoId.present
          ? data.alimentoId.value
          : this.alimentoId,
      nome: data.nome.present ? data.nome.value : this.nome,
      gramas: data.gramas.present ? data.gramas.value : this.gramas,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Porcao(')
          ..write('id: $id, ')
          ..write('criadoEm: $criadoEm, ')
          ..write('atualizadoEm: $atualizadoEm, ')
          ..write('excluidoEm: $excluidoEm, ')
          ..write('versao: $versao, ')
          ..write('alimentoId: $alimentoId, ')
          ..write('nome: $nome, ')
          ..write('gramas: $gramas')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    criadoEm,
    atualizadoEm,
    excluidoEm,
    versao,
    alimentoId,
    nome,
    gramas,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Porcao &&
          other.id == this.id &&
          other.criadoEm == this.criadoEm &&
          other.atualizadoEm == this.atualizadoEm &&
          other.excluidoEm == this.excluidoEm &&
          other.versao == this.versao &&
          other.alimentoId == this.alimentoId &&
          other.nome == this.nome &&
          other.gramas == this.gramas);
}

class PorcoesCompanion extends UpdateCompanion<Porcao> {
  final Value<String> id;
  final Value<DateTime> criadoEm;
  final Value<DateTime> atualizadoEm;
  final Value<DateTime?> excluidoEm;
  final Value<int> versao;
  final Value<String> alimentoId;
  final Value<String> nome;
  final Value<double> gramas;
  final Value<int> rowid;
  const PorcoesCompanion({
    this.id = const Value.absent(),
    this.criadoEm = const Value.absent(),
    this.atualizadoEm = const Value.absent(),
    this.excluidoEm = const Value.absent(),
    this.versao = const Value.absent(),
    this.alimentoId = const Value.absent(),
    this.nome = const Value.absent(),
    this.gramas = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PorcoesCompanion.insert({
    required String id,
    required DateTime criadoEm,
    required DateTime atualizadoEm,
    this.excluidoEm = const Value.absent(),
    this.versao = const Value.absent(),
    required String alimentoId,
    required String nome,
    required double gramas,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       criadoEm = Value(criadoEm),
       atualizadoEm = Value(atualizadoEm),
       alimentoId = Value(alimentoId),
       nome = Value(nome),
       gramas = Value(gramas);
  static Insertable<Porcao> custom({
    Expression<String>? id,
    Expression<DateTime>? criadoEm,
    Expression<DateTime>? atualizadoEm,
    Expression<DateTime>? excluidoEm,
    Expression<int>? versao,
    Expression<String>? alimentoId,
    Expression<String>? nome,
    Expression<double>? gramas,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (criadoEm != null) 'criado_em': criadoEm,
      if (atualizadoEm != null) 'atualizado_em': atualizadoEm,
      if (excluidoEm != null) 'excluido_em': excluidoEm,
      if (versao != null) 'versao': versao,
      if (alimentoId != null) 'alimento_id': alimentoId,
      if (nome != null) 'nome': nome,
      if (gramas != null) 'gramas': gramas,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PorcoesCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? criadoEm,
    Value<DateTime>? atualizadoEm,
    Value<DateTime?>? excluidoEm,
    Value<int>? versao,
    Value<String>? alimentoId,
    Value<String>? nome,
    Value<double>? gramas,
    Value<int>? rowid,
  }) {
    return PorcoesCompanion(
      id: id ?? this.id,
      criadoEm: criadoEm ?? this.criadoEm,
      atualizadoEm: atualizadoEm ?? this.atualizadoEm,
      excluidoEm: excluidoEm ?? this.excluidoEm,
      versao: versao ?? this.versao,
      alimentoId: alimentoId ?? this.alimentoId,
      nome: nome ?? this.nome,
      gramas: gramas ?? this.gramas,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (criadoEm.present) {
      map['criado_em'] = Variable<DateTime>(criadoEm.value);
    }
    if (atualizadoEm.present) {
      map['atualizado_em'] = Variable<DateTime>(atualizadoEm.value);
    }
    if (excluidoEm.present) {
      map['excluido_em'] = Variable<DateTime>(excluidoEm.value);
    }
    if (versao.present) {
      map['versao'] = Variable<int>(versao.value);
    }
    if (alimentoId.present) {
      map['alimento_id'] = Variable<String>(alimentoId.value);
    }
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    if (gramas.present) {
      map['gramas'] = Variable<double>(gramas.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PorcoesCompanion(')
          ..write('id: $id, ')
          ..write('criadoEm: $criadoEm, ')
          ..write('atualizadoEm: $atualizadoEm, ')
          ..write('excluidoEm: $excluidoEm, ')
          ..write('versao: $versao, ')
          ..write('alimentoId: $alimentoId, ')
          ..write('nome: $nome, ')
          ..write('gramas: $gramas, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MetasTable extends Metas with TableInfo<$MetasTable, MetaSalva> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MetasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _criadoEmMeta = const VerificationMeta(
    'criadoEm',
  );
  @override
  late final GeneratedColumn<DateTime> criadoEm = GeneratedColumn<DateTime>(
    'criado_em',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _atualizadoEmMeta = const VerificationMeta(
    'atualizadoEm',
  );
  @override
  late final GeneratedColumn<DateTime> atualizadoEm = GeneratedColumn<DateTime>(
    'atualizado_em',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _excluidoEmMeta = const VerificationMeta(
    'excluidoEm',
  );
  @override
  late final GeneratedColumn<DateTime> excluidoEm = GeneratedColumn<DateTime>(
    'excluido_em',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _versaoMeta = const VerificationMeta('versao');
  @override
  late final GeneratedColumn<int> versao = GeneratedColumn<int>(
    'versao',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _vigenteDesdeMeta = const VerificationMeta(
    'vigenteDesde',
  );
  @override
  late final GeneratedColumn<String> vigenteDesde = GeneratedColumn<String>(
    'vigente_desde',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kcalMeta = const VerificationMeta('kcal');
  @override
  late final GeneratedColumn<double> kcal = GeneratedColumn<double>(
    'kcal',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _proteinaGMeta = const VerificationMeta(
    'proteinaG',
  );
  @override
  late final GeneratedColumn<double> proteinaG = GeneratedColumn<double>(
    'proteina_g',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _carboidratoGMeta = const VerificationMeta(
    'carboidratoG',
  );
  @override
  late final GeneratedColumn<double> carboidratoG = GeneratedColumn<double>(
    'carboidrato_g',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gorduraGMeta = const VerificationMeta(
    'gorduraG',
  );
  @override
  late final GeneratedColumn<double> gorduraG = GeneratedColumn<double>(
    'gordura_g',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _toleranciaPctMeta = const VerificationMeta(
    'toleranciaPct',
  );
  @override
  late final GeneratedColumn<double> toleranciaPct = GeneratedColumn<double>(
    'tolerancia_pct',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(10),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    criadoEm,
    atualizadoEm,
    excluidoEm,
    versao,
    vigenteDesde,
    kcal,
    proteinaG,
    carboidratoG,
    gorduraG,
    toleranciaPct,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'metas';
  @override
  VerificationContext validateIntegrity(
    Insertable<MetaSalva> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('criado_em')) {
      context.handle(
        _criadoEmMeta,
        criadoEm.isAcceptableOrUnknown(data['criado_em']!, _criadoEmMeta),
      );
    } else if (isInserting) {
      context.missing(_criadoEmMeta);
    }
    if (data.containsKey('atualizado_em')) {
      context.handle(
        _atualizadoEmMeta,
        atualizadoEm.isAcceptableOrUnknown(
          data['atualizado_em']!,
          _atualizadoEmMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_atualizadoEmMeta);
    }
    if (data.containsKey('excluido_em')) {
      context.handle(
        _excluidoEmMeta,
        excluidoEm.isAcceptableOrUnknown(data['excluido_em']!, _excluidoEmMeta),
      );
    }
    if (data.containsKey('versao')) {
      context.handle(
        _versaoMeta,
        versao.isAcceptableOrUnknown(data['versao']!, _versaoMeta),
      );
    }
    if (data.containsKey('vigente_desde')) {
      context.handle(
        _vigenteDesdeMeta,
        vigenteDesde.isAcceptableOrUnknown(
          data['vigente_desde']!,
          _vigenteDesdeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_vigenteDesdeMeta);
    }
    if (data.containsKey('kcal')) {
      context.handle(
        _kcalMeta,
        kcal.isAcceptableOrUnknown(data['kcal']!, _kcalMeta),
      );
    } else if (isInserting) {
      context.missing(_kcalMeta);
    }
    if (data.containsKey('proteina_g')) {
      context.handle(
        _proteinaGMeta,
        proteinaG.isAcceptableOrUnknown(data['proteina_g']!, _proteinaGMeta),
      );
    } else if (isInserting) {
      context.missing(_proteinaGMeta);
    }
    if (data.containsKey('carboidrato_g')) {
      context.handle(
        _carboidratoGMeta,
        carboidratoG.isAcceptableOrUnknown(
          data['carboidrato_g']!,
          _carboidratoGMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_carboidratoGMeta);
    }
    if (data.containsKey('gordura_g')) {
      context.handle(
        _gorduraGMeta,
        gorduraG.isAcceptableOrUnknown(data['gordura_g']!, _gorduraGMeta),
      );
    } else if (isInserting) {
      context.missing(_gorduraGMeta);
    }
    if (data.containsKey('tolerancia_pct')) {
      context.handle(
        _toleranciaPctMeta,
        toleranciaPct.isAcceptableOrUnknown(
          data['tolerancia_pct']!,
          _toleranciaPctMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MetaSalva map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MetaSalva(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      criadoEm: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}criado_em'],
      )!,
      atualizadoEm: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}atualizado_em'],
      )!,
      excluidoEm: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}excluido_em'],
      ),
      versao: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}versao'],
      )!,
      vigenteDesde: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vigente_desde'],
      )!,
      kcal: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}kcal'],
      )!,
      proteinaG: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}proteina_g'],
      )!,
      carboidratoG: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}carboidrato_g'],
      )!,
      gorduraG: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}gordura_g'],
      )!,
      toleranciaPct: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}tolerancia_pct'],
      )!,
    );
  }

  @override
  $MetasTable createAlias(String alias) {
    return $MetasTable(attachedDatabase, alias);
  }
}

class MetaSalva extends DataClass implements Insertable<MetaSalva> {
  final String id;
  final DateTime criadoEm;
  final DateTime atualizadoEm;
  final DateTime? excluidoEm;
  final int versao;
  final String vigenteDesde;
  final double kcal;
  final double proteinaG;
  final double carboidratoG;
  final double gorduraG;
  final double toleranciaPct;
  const MetaSalva({
    required this.id,
    required this.criadoEm,
    required this.atualizadoEm,
    this.excluidoEm,
    required this.versao,
    required this.vigenteDesde,
    required this.kcal,
    required this.proteinaG,
    required this.carboidratoG,
    required this.gorduraG,
    required this.toleranciaPct,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['criado_em'] = Variable<DateTime>(criadoEm);
    map['atualizado_em'] = Variable<DateTime>(atualizadoEm);
    if (!nullToAbsent || excluidoEm != null) {
      map['excluido_em'] = Variable<DateTime>(excluidoEm);
    }
    map['versao'] = Variable<int>(versao);
    map['vigente_desde'] = Variable<String>(vigenteDesde);
    map['kcal'] = Variable<double>(kcal);
    map['proteina_g'] = Variable<double>(proteinaG);
    map['carboidrato_g'] = Variable<double>(carboidratoG);
    map['gordura_g'] = Variable<double>(gorduraG);
    map['tolerancia_pct'] = Variable<double>(toleranciaPct);
    return map;
  }

  MetasCompanion toCompanion(bool nullToAbsent) {
    return MetasCompanion(
      id: Value(id),
      criadoEm: Value(criadoEm),
      atualizadoEm: Value(atualizadoEm),
      excluidoEm: excluidoEm == null && nullToAbsent
          ? const Value.absent()
          : Value(excluidoEm),
      versao: Value(versao),
      vigenteDesde: Value(vigenteDesde),
      kcal: Value(kcal),
      proteinaG: Value(proteinaG),
      carboidratoG: Value(carboidratoG),
      gorduraG: Value(gorduraG),
      toleranciaPct: Value(toleranciaPct),
    );
  }

  factory MetaSalva.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MetaSalva(
      id: serializer.fromJson<String>(json['id']),
      criadoEm: serializer.fromJson<DateTime>(json['criadoEm']),
      atualizadoEm: serializer.fromJson<DateTime>(json['atualizadoEm']),
      excluidoEm: serializer.fromJson<DateTime?>(json['excluidoEm']),
      versao: serializer.fromJson<int>(json['versao']),
      vigenteDesde: serializer.fromJson<String>(json['vigenteDesde']),
      kcal: serializer.fromJson<double>(json['kcal']),
      proteinaG: serializer.fromJson<double>(json['proteinaG']),
      carboidratoG: serializer.fromJson<double>(json['carboidratoG']),
      gorduraG: serializer.fromJson<double>(json['gorduraG']),
      toleranciaPct: serializer.fromJson<double>(json['toleranciaPct']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'criadoEm': serializer.toJson<DateTime>(criadoEm),
      'atualizadoEm': serializer.toJson<DateTime>(atualizadoEm),
      'excluidoEm': serializer.toJson<DateTime?>(excluidoEm),
      'versao': serializer.toJson<int>(versao),
      'vigenteDesde': serializer.toJson<String>(vigenteDesde),
      'kcal': serializer.toJson<double>(kcal),
      'proteinaG': serializer.toJson<double>(proteinaG),
      'carboidratoG': serializer.toJson<double>(carboidratoG),
      'gorduraG': serializer.toJson<double>(gorduraG),
      'toleranciaPct': serializer.toJson<double>(toleranciaPct),
    };
  }

  MetaSalva copyWith({
    String? id,
    DateTime? criadoEm,
    DateTime? atualizadoEm,
    Value<DateTime?> excluidoEm = const Value.absent(),
    int? versao,
    String? vigenteDesde,
    double? kcal,
    double? proteinaG,
    double? carboidratoG,
    double? gorduraG,
    double? toleranciaPct,
  }) => MetaSalva(
    id: id ?? this.id,
    criadoEm: criadoEm ?? this.criadoEm,
    atualizadoEm: atualizadoEm ?? this.atualizadoEm,
    excluidoEm: excluidoEm.present ? excluidoEm.value : this.excluidoEm,
    versao: versao ?? this.versao,
    vigenteDesde: vigenteDesde ?? this.vigenteDesde,
    kcal: kcal ?? this.kcal,
    proteinaG: proteinaG ?? this.proteinaG,
    carboidratoG: carboidratoG ?? this.carboidratoG,
    gorduraG: gorduraG ?? this.gorduraG,
    toleranciaPct: toleranciaPct ?? this.toleranciaPct,
  );
  MetaSalva copyWithCompanion(MetasCompanion data) {
    return MetaSalva(
      id: data.id.present ? data.id.value : this.id,
      criadoEm: data.criadoEm.present ? data.criadoEm.value : this.criadoEm,
      atualizadoEm: data.atualizadoEm.present
          ? data.atualizadoEm.value
          : this.atualizadoEm,
      excluidoEm: data.excluidoEm.present
          ? data.excluidoEm.value
          : this.excluidoEm,
      versao: data.versao.present ? data.versao.value : this.versao,
      vigenteDesde: data.vigenteDesde.present
          ? data.vigenteDesde.value
          : this.vigenteDesde,
      kcal: data.kcal.present ? data.kcal.value : this.kcal,
      proteinaG: data.proteinaG.present ? data.proteinaG.value : this.proteinaG,
      carboidratoG: data.carboidratoG.present
          ? data.carboidratoG.value
          : this.carboidratoG,
      gorduraG: data.gorduraG.present ? data.gorduraG.value : this.gorduraG,
      toleranciaPct: data.toleranciaPct.present
          ? data.toleranciaPct.value
          : this.toleranciaPct,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MetaSalva(')
          ..write('id: $id, ')
          ..write('criadoEm: $criadoEm, ')
          ..write('atualizadoEm: $atualizadoEm, ')
          ..write('excluidoEm: $excluidoEm, ')
          ..write('versao: $versao, ')
          ..write('vigenteDesde: $vigenteDesde, ')
          ..write('kcal: $kcal, ')
          ..write('proteinaG: $proteinaG, ')
          ..write('carboidratoG: $carboidratoG, ')
          ..write('gorduraG: $gorduraG, ')
          ..write('toleranciaPct: $toleranciaPct')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    criadoEm,
    atualizadoEm,
    excluidoEm,
    versao,
    vigenteDesde,
    kcal,
    proteinaG,
    carboidratoG,
    gorduraG,
    toleranciaPct,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MetaSalva &&
          other.id == this.id &&
          other.criadoEm == this.criadoEm &&
          other.atualizadoEm == this.atualizadoEm &&
          other.excluidoEm == this.excluidoEm &&
          other.versao == this.versao &&
          other.vigenteDesde == this.vigenteDesde &&
          other.kcal == this.kcal &&
          other.proteinaG == this.proteinaG &&
          other.carboidratoG == this.carboidratoG &&
          other.gorduraG == this.gorduraG &&
          other.toleranciaPct == this.toleranciaPct);
}

class MetasCompanion extends UpdateCompanion<MetaSalva> {
  final Value<String> id;
  final Value<DateTime> criadoEm;
  final Value<DateTime> atualizadoEm;
  final Value<DateTime?> excluidoEm;
  final Value<int> versao;
  final Value<String> vigenteDesde;
  final Value<double> kcal;
  final Value<double> proteinaG;
  final Value<double> carboidratoG;
  final Value<double> gorduraG;
  final Value<double> toleranciaPct;
  final Value<int> rowid;
  const MetasCompanion({
    this.id = const Value.absent(),
    this.criadoEm = const Value.absent(),
    this.atualizadoEm = const Value.absent(),
    this.excluidoEm = const Value.absent(),
    this.versao = const Value.absent(),
    this.vigenteDesde = const Value.absent(),
    this.kcal = const Value.absent(),
    this.proteinaG = const Value.absent(),
    this.carboidratoG = const Value.absent(),
    this.gorduraG = const Value.absent(),
    this.toleranciaPct = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MetasCompanion.insert({
    required String id,
    required DateTime criadoEm,
    required DateTime atualizadoEm,
    this.excluidoEm = const Value.absent(),
    this.versao = const Value.absent(),
    required String vigenteDesde,
    required double kcal,
    required double proteinaG,
    required double carboidratoG,
    required double gorduraG,
    this.toleranciaPct = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       criadoEm = Value(criadoEm),
       atualizadoEm = Value(atualizadoEm),
       vigenteDesde = Value(vigenteDesde),
       kcal = Value(kcal),
       proteinaG = Value(proteinaG),
       carboidratoG = Value(carboidratoG),
       gorduraG = Value(gorduraG);
  static Insertable<MetaSalva> custom({
    Expression<String>? id,
    Expression<DateTime>? criadoEm,
    Expression<DateTime>? atualizadoEm,
    Expression<DateTime>? excluidoEm,
    Expression<int>? versao,
    Expression<String>? vigenteDesde,
    Expression<double>? kcal,
    Expression<double>? proteinaG,
    Expression<double>? carboidratoG,
    Expression<double>? gorduraG,
    Expression<double>? toleranciaPct,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (criadoEm != null) 'criado_em': criadoEm,
      if (atualizadoEm != null) 'atualizado_em': atualizadoEm,
      if (excluidoEm != null) 'excluido_em': excluidoEm,
      if (versao != null) 'versao': versao,
      if (vigenteDesde != null) 'vigente_desde': vigenteDesde,
      if (kcal != null) 'kcal': kcal,
      if (proteinaG != null) 'proteina_g': proteinaG,
      if (carboidratoG != null) 'carboidrato_g': carboidratoG,
      if (gorduraG != null) 'gordura_g': gorduraG,
      if (toleranciaPct != null) 'tolerancia_pct': toleranciaPct,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MetasCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? criadoEm,
    Value<DateTime>? atualizadoEm,
    Value<DateTime?>? excluidoEm,
    Value<int>? versao,
    Value<String>? vigenteDesde,
    Value<double>? kcal,
    Value<double>? proteinaG,
    Value<double>? carboidratoG,
    Value<double>? gorduraG,
    Value<double>? toleranciaPct,
    Value<int>? rowid,
  }) {
    return MetasCompanion(
      id: id ?? this.id,
      criadoEm: criadoEm ?? this.criadoEm,
      atualizadoEm: atualizadoEm ?? this.atualizadoEm,
      excluidoEm: excluidoEm ?? this.excluidoEm,
      versao: versao ?? this.versao,
      vigenteDesde: vigenteDesde ?? this.vigenteDesde,
      kcal: kcal ?? this.kcal,
      proteinaG: proteinaG ?? this.proteinaG,
      carboidratoG: carboidratoG ?? this.carboidratoG,
      gorduraG: gorduraG ?? this.gorduraG,
      toleranciaPct: toleranciaPct ?? this.toleranciaPct,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (criadoEm.present) {
      map['criado_em'] = Variable<DateTime>(criadoEm.value);
    }
    if (atualizadoEm.present) {
      map['atualizado_em'] = Variable<DateTime>(atualizadoEm.value);
    }
    if (excluidoEm.present) {
      map['excluido_em'] = Variable<DateTime>(excluidoEm.value);
    }
    if (versao.present) {
      map['versao'] = Variable<int>(versao.value);
    }
    if (vigenteDesde.present) {
      map['vigente_desde'] = Variable<String>(vigenteDesde.value);
    }
    if (kcal.present) {
      map['kcal'] = Variable<double>(kcal.value);
    }
    if (proteinaG.present) {
      map['proteina_g'] = Variable<double>(proteinaG.value);
    }
    if (carboidratoG.present) {
      map['carboidrato_g'] = Variable<double>(carboidratoG.value);
    }
    if (gorduraG.present) {
      map['gordura_g'] = Variable<double>(gorduraG.value);
    }
    if (toleranciaPct.present) {
      map['tolerancia_pct'] = Variable<double>(toleranciaPct.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MetasCompanion(')
          ..write('id: $id, ')
          ..write('criadoEm: $criadoEm, ')
          ..write('atualizadoEm: $atualizadoEm, ')
          ..write('excluidoEm: $excluidoEm, ')
          ..write('versao: $versao, ')
          ..write('vigenteDesde: $vigenteDesde, ')
          ..write('kcal: $kcal, ')
          ..write('proteinaG: $proteinaG, ')
          ..write('carboidratoG: $carboidratoG, ')
          ..write('gorduraG: $gorduraG, ')
          ..write('toleranciaPct: $toleranciaPct, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RefeicoesTable extends Refeicoes
    with TableInfo<$RefeicoesTable, Refeicao> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RefeicoesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _criadoEmMeta = const VerificationMeta(
    'criadoEm',
  );
  @override
  late final GeneratedColumn<DateTime> criadoEm = GeneratedColumn<DateTime>(
    'criado_em',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _atualizadoEmMeta = const VerificationMeta(
    'atualizadoEm',
  );
  @override
  late final GeneratedColumn<DateTime> atualizadoEm = GeneratedColumn<DateTime>(
    'atualizado_em',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _excluidoEmMeta = const VerificationMeta(
    'excluidoEm',
  );
  @override
  late final GeneratedColumn<DateTime> excluidoEm = GeneratedColumn<DateTime>(
    'excluido_em',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _versaoMeta = const VerificationMeta('versao');
  @override
  late final GeneratedColumn<int> versao = GeneratedColumn<int>(
    'versao',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _tipoMeta = const VerificationMeta('tipo');
  @override
  late final GeneratedColumn<String> tipo = GeneratedColumn<String>(
    'tipo',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _instanteMeta = const VerificationMeta(
    'instante',
  );
  @override
  late final GeneratedColumn<DateTime> instante = GeneratedColumn<DateTime>(
    'instante',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dataLocalMeta = const VerificationMeta(
    'dataLocal',
  );
  @override
  late final GeneratedColumn<String> dataLocal = GeneratedColumn<String>(
    'data_local',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fusoMeta = const VerificationMeta('fuso');
  @override
  late final GeneratedColumn<String> fuso = GeneratedColumn<String>(
    'fuso',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _observacaoMeta = const VerificationMeta(
    'observacao',
  );
  @override
  late final GeneratedColumn<String> observacao = GeneratedColumn<String>(
    'observacao',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    criadoEm,
    atualizadoEm,
    excluidoEm,
    versao,
    tipo,
    instante,
    dataLocal,
    fuso,
    observacao,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'refeicoes';
  @override
  VerificationContext validateIntegrity(
    Insertable<Refeicao> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('criado_em')) {
      context.handle(
        _criadoEmMeta,
        criadoEm.isAcceptableOrUnknown(data['criado_em']!, _criadoEmMeta),
      );
    } else if (isInserting) {
      context.missing(_criadoEmMeta);
    }
    if (data.containsKey('atualizado_em')) {
      context.handle(
        _atualizadoEmMeta,
        atualizadoEm.isAcceptableOrUnknown(
          data['atualizado_em']!,
          _atualizadoEmMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_atualizadoEmMeta);
    }
    if (data.containsKey('excluido_em')) {
      context.handle(
        _excluidoEmMeta,
        excluidoEm.isAcceptableOrUnknown(data['excluido_em']!, _excluidoEmMeta),
      );
    }
    if (data.containsKey('versao')) {
      context.handle(
        _versaoMeta,
        versao.isAcceptableOrUnknown(data['versao']!, _versaoMeta),
      );
    }
    if (data.containsKey('tipo')) {
      context.handle(
        _tipoMeta,
        tipo.isAcceptableOrUnknown(data['tipo']!, _tipoMeta),
      );
    } else if (isInserting) {
      context.missing(_tipoMeta);
    }
    if (data.containsKey('instante')) {
      context.handle(
        _instanteMeta,
        instante.isAcceptableOrUnknown(data['instante']!, _instanteMeta),
      );
    } else if (isInserting) {
      context.missing(_instanteMeta);
    }
    if (data.containsKey('data_local')) {
      context.handle(
        _dataLocalMeta,
        dataLocal.isAcceptableOrUnknown(data['data_local']!, _dataLocalMeta),
      );
    } else if (isInserting) {
      context.missing(_dataLocalMeta);
    }
    if (data.containsKey('fuso')) {
      context.handle(
        _fusoMeta,
        fuso.isAcceptableOrUnknown(data['fuso']!, _fusoMeta),
      );
    } else if (isInserting) {
      context.missing(_fusoMeta);
    }
    if (data.containsKey('observacao')) {
      context.handle(
        _observacaoMeta,
        observacao.isAcceptableOrUnknown(data['observacao']!, _observacaoMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Refeicao map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Refeicao(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      criadoEm: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}criado_em'],
      )!,
      atualizadoEm: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}atualizado_em'],
      )!,
      excluidoEm: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}excluido_em'],
      ),
      versao: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}versao'],
      )!,
      tipo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tipo'],
      )!,
      instante: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}instante'],
      )!,
      dataLocal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}data_local'],
      )!,
      fuso: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fuso'],
      )!,
      observacao: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}observacao'],
      ),
    );
  }

  @override
  $RefeicoesTable createAlias(String alias) {
    return $RefeicoesTable(attachedDatabase, alias);
  }
}

class Refeicao extends DataClass implements Insertable<Refeicao> {
  final String id;
  final DateTime criadoEm;
  final DateTime atualizadoEm;
  final DateTime? excluidoEm;
  final int versao;
  final String tipo;
  final DateTime instante;
  final String dataLocal;
  final String fuso;
  final String? observacao;
  const Refeicao({
    required this.id,
    required this.criadoEm,
    required this.atualizadoEm,
    this.excluidoEm,
    required this.versao,
    required this.tipo,
    required this.instante,
    required this.dataLocal,
    required this.fuso,
    this.observacao,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['criado_em'] = Variable<DateTime>(criadoEm);
    map['atualizado_em'] = Variable<DateTime>(atualizadoEm);
    if (!nullToAbsent || excluidoEm != null) {
      map['excluido_em'] = Variable<DateTime>(excluidoEm);
    }
    map['versao'] = Variable<int>(versao);
    map['tipo'] = Variable<String>(tipo);
    map['instante'] = Variable<DateTime>(instante);
    map['data_local'] = Variable<String>(dataLocal);
    map['fuso'] = Variable<String>(fuso);
    if (!nullToAbsent || observacao != null) {
      map['observacao'] = Variable<String>(observacao);
    }
    return map;
  }

  RefeicoesCompanion toCompanion(bool nullToAbsent) {
    return RefeicoesCompanion(
      id: Value(id),
      criadoEm: Value(criadoEm),
      atualizadoEm: Value(atualizadoEm),
      excluidoEm: excluidoEm == null && nullToAbsent
          ? const Value.absent()
          : Value(excluidoEm),
      versao: Value(versao),
      tipo: Value(tipo),
      instante: Value(instante),
      dataLocal: Value(dataLocal),
      fuso: Value(fuso),
      observacao: observacao == null && nullToAbsent
          ? const Value.absent()
          : Value(observacao),
    );
  }

  factory Refeicao.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Refeicao(
      id: serializer.fromJson<String>(json['id']),
      criadoEm: serializer.fromJson<DateTime>(json['criadoEm']),
      atualizadoEm: serializer.fromJson<DateTime>(json['atualizadoEm']),
      excluidoEm: serializer.fromJson<DateTime?>(json['excluidoEm']),
      versao: serializer.fromJson<int>(json['versao']),
      tipo: serializer.fromJson<String>(json['tipo']),
      instante: serializer.fromJson<DateTime>(json['instante']),
      dataLocal: serializer.fromJson<String>(json['dataLocal']),
      fuso: serializer.fromJson<String>(json['fuso']),
      observacao: serializer.fromJson<String?>(json['observacao']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'criadoEm': serializer.toJson<DateTime>(criadoEm),
      'atualizadoEm': serializer.toJson<DateTime>(atualizadoEm),
      'excluidoEm': serializer.toJson<DateTime?>(excluidoEm),
      'versao': serializer.toJson<int>(versao),
      'tipo': serializer.toJson<String>(tipo),
      'instante': serializer.toJson<DateTime>(instante),
      'dataLocal': serializer.toJson<String>(dataLocal),
      'fuso': serializer.toJson<String>(fuso),
      'observacao': serializer.toJson<String?>(observacao),
    };
  }

  Refeicao copyWith({
    String? id,
    DateTime? criadoEm,
    DateTime? atualizadoEm,
    Value<DateTime?> excluidoEm = const Value.absent(),
    int? versao,
    String? tipo,
    DateTime? instante,
    String? dataLocal,
    String? fuso,
    Value<String?> observacao = const Value.absent(),
  }) => Refeicao(
    id: id ?? this.id,
    criadoEm: criadoEm ?? this.criadoEm,
    atualizadoEm: atualizadoEm ?? this.atualizadoEm,
    excluidoEm: excluidoEm.present ? excluidoEm.value : this.excluidoEm,
    versao: versao ?? this.versao,
    tipo: tipo ?? this.tipo,
    instante: instante ?? this.instante,
    dataLocal: dataLocal ?? this.dataLocal,
    fuso: fuso ?? this.fuso,
    observacao: observacao.present ? observacao.value : this.observacao,
  );
  Refeicao copyWithCompanion(RefeicoesCompanion data) {
    return Refeicao(
      id: data.id.present ? data.id.value : this.id,
      criadoEm: data.criadoEm.present ? data.criadoEm.value : this.criadoEm,
      atualizadoEm: data.atualizadoEm.present
          ? data.atualizadoEm.value
          : this.atualizadoEm,
      excluidoEm: data.excluidoEm.present
          ? data.excluidoEm.value
          : this.excluidoEm,
      versao: data.versao.present ? data.versao.value : this.versao,
      tipo: data.tipo.present ? data.tipo.value : this.tipo,
      instante: data.instante.present ? data.instante.value : this.instante,
      dataLocal: data.dataLocal.present ? data.dataLocal.value : this.dataLocal,
      fuso: data.fuso.present ? data.fuso.value : this.fuso,
      observacao: data.observacao.present
          ? data.observacao.value
          : this.observacao,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Refeicao(')
          ..write('id: $id, ')
          ..write('criadoEm: $criadoEm, ')
          ..write('atualizadoEm: $atualizadoEm, ')
          ..write('excluidoEm: $excluidoEm, ')
          ..write('versao: $versao, ')
          ..write('tipo: $tipo, ')
          ..write('instante: $instante, ')
          ..write('dataLocal: $dataLocal, ')
          ..write('fuso: $fuso, ')
          ..write('observacao: $observacao')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    criadoEm,
    atualizadoEm,
    excluidoEm,
    versao,
    tipo,
    instante,
    dataLocal,
    fuso,
    observacao,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Refeicao &&
          other.id == this.id &&
          other.criadoEm == this.criadoEm &&
          other.atualizadoEm == this.atualizadoEm &&
          other.excluidoEm == this.excluidoEm &&
          other.versao == this.versao &&
          other.tipo == this.tipo &&
          other.instante == this.instante &&
          other.dataLocal == this.dataLocal &&
          other.fuso == this.fuso &&
          other.observacao == this.observacao);
}

class RefeicoesCompanion extends UpdateCompanion<Refeicao> {
  final Value<String> id;
  final Value<DateTime> criadoEm;
  final Value<DateTime> atualizadoEm;
  final Value<DateTime?> excluidoEm;
  final Value<int> versao;
  final Value<String> tipo;
  final Value<DateTime> instante;
  final Value<String> dataLocal;
  final Value<String> fuso;
  final Value<String?> observacao;
  final Value<int> rowid;
  const RefeicoesCompanion({
    this.id = const Value.absent(),
    this.criadoEm = const Value.absent(),
    this.atualizadoEm = const Value.absent(),
    this.excluidoEm = const Value.absent(),
    this.versao = const Value.absent(),
    this.tipo = const Value.absent(),
    this.instante = const Value.absent(),
    this.dataLocal = const Value.absent(),
    this.fuso = const Value.absent(),
    this.observacao = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RefeicoesCompanion.insert({
    required String id,
    required DateTime criadoEm,
    required DateTime atualizadoEm,
    this.excluidoEm = const Value.absent(),
    this.versao = const Value.absent(),
    required String tipo,
    required DateTime instante,
    required String dataLocal,
    required String fuso,
    this.observacao = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       criadoEm = Value(criadoEm),
       atualizadoEm = Value(atualizadoEm),
       tipo = Value(tipo),
       instante = Value(instante),
       dataLocal = Value(dataLocal),
       fuso = Value(fuso);
  static Insertable<Refeicao> custom({
    Expression<String>? id,
    Expression<DateTime>? criadoEm,
    Expression<DateTime>? atualizadoEm,
    Expression<DateTime>? excluidoEm,
    Expression<int>? versao,
    Expression<String>? tipo,
    Expression<DateTime>? instante,
    Expression<String>? dataLocal,
    Expression<String>? fuso,
    Expression<String>? observacao,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (criadoEm != null) 'criado_em': criadoEm,
      if (atualizadoEm != null) 'atualizado_em': atualizadoEm,
      if (excluidoEm != null) 'excluido_em': excluidoEm,
      if (versao != null) 'versao': versao,
      if (tipo != null) 'tipo': tipo,
      if (instante != null) 'instante': instante,
      if (dataLocal != null) 'data_local': dataLocal,
      if (fuso != null) 'fuso': fuso,
      if (observacao != null) 'observacao': observacao,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RefeicoesCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? criadoEm,
    Value<DateTime>? atualizadoEm,
    Value<DateTime?>? excluidoEm,
    Value<int>? versao,
    Value<String>? tipo,
    Value<DateTime>? instante,
    Value<String>? dataLocal,
    Value<String>? fuso,
    Value<String?>? observacao,
    Value<int>? rowid,
  }) {
    return RefeicoesCompanion(
      id: id ?? this.id,
      criadoEm: criadoEm ?? this.criadoEm,
      atualizadoEm: atualizadoEm ?? this.atualizadoEm,
      excluidoEm: excluidoEm ?? this.excluidoEm,
      versao: versao ?? this.versao,
      tipo: tipo ?? this.tipo,
      instante: instante ?? this.instante,
      dataLocal: dataLocal ?? this.dataLocal,
      fuso: fuso ?? this.fuso,
      observacao: observacao ?? this.observacao,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (criadoEm.present) {
      map['criado_em'] = Variable<DateTime>(criadoEm.value);
    }
    if (atualizadoEm.present) {
      map['atualizado_em'] = Variable<DateTime>(atualizadoEm.value);
    }
    if (excluidoEm.present) {
      map['excluido_em'] = Variable<DateTime>(excluidoEm.value);
    }
    if (versao.present) {
      map['versao'] = Variable<int>(versao.value);
    }
    if (tipo.present) {
      map['tipo'] = Variable<String>(tipo.value);
    }
    if (instante.present) {
      map['instante'] = Variable<DateTime>(instante.value);
    }
    if (dataLocal.present) {
      map['data_local'] = Variable<String>(dataLocal.value);
    }
    if (fuso.present) {
      map['fuso'] = Variable<String>(fuso.value);
    }
    if (observacao.present) {
      map['observacao'] = Variable<String>(observacao.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RefeicoesCompanion(')
          ..write('id: $id, ')
          ..write('criadoEm: $criadoEm, ')
          ..write('atualizadoEm: $atualizadoEm, ')
          ..write('excluidoEm: $excluidoEm, ')
          ..write('versao: $versao, ')
          ..write('tipo: $tipo, ')
          ..write('instante: $instante, ')
          ..write('dataLocal: $dataLocal, ')
          ..write('fuso: $fuso, ')
          ..write('observacao: $observacao, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RegistrosAlimentoTable extends RegistrosAlimento
    with TableInfo<$RegistrosAlimentoTable, RegistroAlimento> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RegistrosAlimentoTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _criadoEmMeta = const VerificationMeta(
    'criadoEm',
  );
  @override
  late final GeneratedColumn<DateTime> criadoEm = GeneratedColumn<DateTime>(
    'criado_em',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _atualizadoEmMeta = const VerificationMeta(
    'atualizadoEm',
  );
  @override
  late final GeneratedColumn<DateTime> atualizadoEm = GeneratedColumn<DateTime>(
    'atualizado_em',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _excluidoEmMeta = const VerificationMeta(
    'excluidoEm',
  );
  @override
  late final GeneratedColumn<DateTime> excluidoEm = GeneratedColumn<DateTime>(
    'excluido_em',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _versaoMeta = const VerificationMeta('versao');
  @override
  late final GeneratedColumn<int> versao = GeneratedColumn<int>(
    'versao',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _refeicaoIdMeta = const VerificationMeta(
    'refeicaoId',
  );
  @override
  late final GeneratedColumn<String> refeicaoId = GeneratedColumn<String>(
    'refeicao_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES refeicoes (id)',
    ),
  );
  static const VerificationMeta _alimentoIdMeta = const VerificationMeta(
    'alimentoId',
  );
  @override
  late final GeneratedColumn<String> alimentoId = GeneratedColumn<String>(
    'alimento_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES alimentos (id)',
    ),
  );
  static const VerificationMeta _nomeMeta = const VerificationMeta('nome');
  @override
  late final GeneratedColumn<String> nome = GeneratedColumn<String>(
    'nome',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quantidadeMeta = const VerificationMeta(
    'quantidade',
  );
  @override
  late final GeneratedColumn<double> quantidade = GeneratedColumn<double>(
    'quantidade',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unidadeMeta = const VerificationMeta(
    'unidade',
  );
  @override
  late final GeneratedColumn<String> unidade = GeneratedColumn<String>(
    'unidade',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _porcaoIdMeta = const VerificationMeta(
    'porcaoId',
  );
  @override
  late final GeneratedColumn<String> porcaoId = GeneratedColumn<String>(
    'porcao_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _gramasMeta = const VerificationMeta('gramas');
  @override
  late final GeneratedColumn<double> gramas = GeneratedColumn<double>(
    'gramas',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _snapKcalMeta = const VerificationMeta(
    'snapKcal',
  );
  @override
  late final GeneratedColumn<double> snapKcal = GeneratedColumn<double>(
    'snap_kcal',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _snapProteinaGMeta = const VerificationMeta(
    'snapProteinaG',
  );
  @override
  late final GeneratedColumn<double> snapProteinaG = GeneratedColumn<double>(
    'snap_proteina_g',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _snapCarboidratoGMeta = const VerificationMeta(
    'snapCarboidratoG',
  );
  @override
  late final GeneratedColumn<double> snapCarboidratoG = GeneratedColumn<double>(
    'snap_carboidrato_g',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _snapGorduraGMeta = const VerificationMeta(
    'snapGorduraG',
  );
  @override
  late final GeneratedColumn<double> snapGorduraG = GeneratedColumn<double>(
    'snap_gordura_g',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _energiaEstimadaMeta = const VerificationMeta(
    'energiaEstimada',
  );
  @override
  late final GeneratedColumn<bool> energiaEstimada = GeneratedColumn<bool>(
    'energia_estimada',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("energia_estimada" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    criadoEm,
    atualizadoEm,
    excluidoEm,
    versao,
    refeicaoId,
    alimentoId,
    nome,
    quantidade,
    unidade,
    porcaoId,
    gramas,
    snapKcal,
    snapProteinaG,
    snapCarboidratoG,
    snapGorduraG,
    energiaEstimada,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'registros_alimento';
  @override
  VerificationContext validateIntegrity(
    Insertable<RegistroAlimento> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('criado_em')) {
      context.handle(
        _criadoEmMeta,
        criadoEm.isAcceptableOrUnknown(data['criado_em']!, _criadoEmMeta),
      );
    } else if (isInserting) {
      context.missing(_criadoEmMeta);
    }
    if (data.containsKey('atualizado_em')) {
      context.handle(
        _atualizadoEmMeta,
        atualizadoEm.isAcceptableOrUnknown(
          data['atualizado_em']!,
          _atualizadoEmMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_atualizadoEmMeta);
    }
    if (data.containsKey('excluido_em')) {
      context.handle(
        _excluidoEmMeta,
        excluidoEm.isAcceptableOrUnknown(data['excluido_em']!, _excluidoEmMeta),
      );
    }
    if (data.containsKey('versao')) {
      context.handle(
        _versaoMeta,
        versao.isAcceptableOrUnknown(data['versao']!, _versaoMeta),
      );
    }
    if (data.containsKey('refeicao_id')) {
      context.handle(
        _refeicaoIdMeta,
        refeicaoId.isAcceptableOrUnknown(data['refeicao_id']!, _refeicaoIdMeta),
      );
    } else if (isInserting) {
      context.missing(_refeicaoIdMeta);
    }
    if (data.containsKey('alimento_id')) {
      context.handle(
        _alimentoIdMeta,
        alimentoId.isAcceptableOrUnknown(data['alimento_id']!, _alimentoIdMeta),
      );
    }
    if (data.containsKey('nome')) {
      context.handle(
        _nomeMeta,
        nome.isAcceptableOrUnknown(data['nome']!, _nomeMeta),
      );
    } else if (isInserting) {
      context.missing(_nomeMeta);
    }
    if (data.containsKey('quantidade')) {
      context.handle(
        _quantidadeMeta,
        quantidade.isAcceptableOrUnknown(data['quantidade']!, _quantidadeMeta),
      );
    } else if (isInserting) {
      context.missing(_quantidadeMeta);
    }
    if (data.containsKey('unidade')) {
      context.handle(
        _unidadeMeta,
        unidade.isAcceptableOrUnknown(data['unidade']!, _unidadeMeta),
      );
    } else if (isInserting) {
      context.missing(_unidadeMeta);
    }
    if (data.containsKey('porcao_id')) {
      context.handle(
        _porcaoIdMeta,
        porcaoId.isAcceptableOrUnknown(data['porcao_id']!, _porcaoIdMeta),
      );
    }
    if (data.containsKey('gramas')) {
      context.handle(
        _gramasMeta,
        gramas.isAcceptableOrUnknown(data['gramas']!, _gramasMeta),
      );
    } else if (isInserting) {
      context.missing(_gramasMeta);
    }
    if (data.containsKey('snap_kcal')) {
      context.handle(
        _snapKcalMeta,
        snapKcal.isAcceptableOrUnknown(data['snap_kcal']!, _snapKcalMeta),
      );
    }
    if (data.containsKey('snap_proteina_g')) {
      context.handle(
        _snapProteinaGMeta,
        snapProteinaG.isAcceptableOrUnknown(
          data['snap_proteina_g']!,
          _snapProteinaGMeta,
        ),
      );
    }
    if (data.containsKey('snap_carboidrato_g')) {
      context.handle(
        _snapCarboidratoGMeta,
        snapCarboidratoG.isAcceptableOrUnknown(
          data['snap_carboidrato_g']!,
          _snapCarboidratoGMeta,
        ),
      );
    }
    if (data.containsKey('snap_gordura_g')) {
      context.handle(
        _snapGorduraGMeta,
        snapGorduraG.isAcceptableOrUnknown(
          data['snap_gordura_g']!,
          _snapGorduraGMeta,
        ),
      );
    }
    if (data.containsKey('energia_estimada')) {
      context.handle(
        _energiaEstimadaMeta,
        energiaEstimada.isAcceptableOrUnknown(
          data['energia_estimada']!,
          _energiaEstimadaMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RegistroAlimento map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RegistroAlimento(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      criadoEm: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}criado_em'],
      )!,
      atualizadoEm: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}atualizado_em'],
      )!,
      excluidoEm: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}excluido_em'],
      ),
      versao: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}versao'],
      )!,
      refeicaoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}refeicao_id'],
      )!,
      alimentoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}alimento_id'],
      ),
      nome: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nome'],
      )!,
      quantidade: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}quantidade'],
      )!,
      unidade: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unidade'],
      )!,
      porcaoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}porcao_id'],
      ),
      gramas: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}gramas'],
      )!,
      snapKcal: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}snap_kcal'],
      ),
      snapProteinaG: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}snap_proteina_g'],
      ),
      snapCarboidratoG: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}snap_carboidrato_g'],
      ),
      snapGorduraG: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}snap_gordura_g'],
      ),
      energiaEstimada: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}energia_estimada'],
      )!,
    );
  }

  @override
  $RegistrosAlimentoTable createAlias(String alias) {
    return $RegistrosAlimentoTable(attachedDatabase, alias);
  }
}

class RegistroAlimento extends DataClass
    implements Insertable<RegistroAlimento> {
  final String id;
  final DateTime criadoEm;
  final DateTime atualizadoEm;
  final DateTime? excluidoEm;
  final int versao;
  final String refeicaoId;
  final String? alimentoId;
  final String nome;
  final double quantidade;
  final String unidade;
  final String? porcaoId;
  final double gramas;
  final double? snapKcal;
  final double? snapProteinaG;
  final double? snapCarboidratoG;
  final double? snapGorduraG;
  final bool energiaEstimada;
  const RegistroAlimento({
    required this.id,
    required this.criadoEm,
    required this.atualizadoEm,
    this.excluidoEm,
    required this.versao,
    required this.refeicaoId,
    this.alimentoId,
    required this.nome,
    required this.quantidade,
    required this.unidade,
    this.porcaoId,
    required this.gramas,
    this.snapKcal,
    this.snapProteinaG,
    this.snapCarboidratoG,
    this.snapGorduraG,
    required this.energiaEstimada,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['criado_em'] = Variable<DateTime>(criadoEm);
    map['atualizado_em'] = Variable<DateTime>(atualizadoEm);
    if (!nullToAbsent || excluidoEm != null) {
      map['excluido_em'] = Variable<DateTime>(excluidoEm);
    }
    map['versao'] = Variable<int>(versao);
    map['refeicao_id'] = Variable<String>(refeicaoId);
    if (!nullToAbsent || alimentoId != null) {
      map['alimento_id'] = Variable<String>(alimentoId);
    }
    map['nome'] = Variable<String>(nome);
    map['quantidade'] = Variable<double>(quantidade);
    map['unidade'] = Variable<String>(unidade);
    if (!nullToAbsent || porcaoId != null) {
      map['porcao_id'] = Variable<String>(porcaoId);
    }
    map['gramas'] = Variable<double>(gramas);
    if (!nullToAbsent || snapKcal != null) {
      map['snap_kcal'] = Variable<double>(snapKcal);
    }
    if (!nullToAbsent || snapProteinaG != null) {
      map['snap_proteina_g'] = Variable<double>(snapProteinaG);
    }
    if (!nullToAbsent || snapCarboidratoG != null) {
      map['snap_carboidrato_g'] = Variable<double>(snapCarboidratoG);
    }
    if (!nullToAbsent || snapGorduraG != null) {
      map['snap_gordura_g'] = Variable<double>(snapGorduraG);
    }
    map['energia_estimada'] = Variable<bool>(energiaEstimada);
    return map;
  }

  RegistrosAlimentoCompanion toCompanion(bool nullToAbsent) {
    return RegistrosAlimentoCompanion(
      id: Value(id),
      criadoEm: Value(criadoEm),
      atualizadoEm: Value(atualizadoEm),
      excluidoEm: excluidoEm == null && nullToAbsent
          ? const Value.absent()
          : Value(excluidoEm),
      versao: Value(versao),
      refeicaoId: Value(refeicaoId),
      alimentoId: alimentoId == null && nullToAbsent
          ? const Value.absent()
          : Value(alimentoId),
      nome: Value(nome),
      quantidade: Value(quantidade),
      unidade: Value(unidade),
      porcaoId: porcaoId == null && nullToAbsent
          ? const Value.absent()
          : Value(porcaoId),
      gramas: Value(gramas),
      snapKcal: snapKcal == null && nullToAbsent
          ? const Value.absent()
          : Value(snapKcal),
      snapProteinaG: snapProteinaG == null && nullToAbsent
          ? const Value.absent()
          : Value(snapProteinaG),
      snapCarboidratoG: snapCarboidratoG == null && nullToAbsent
          ? const Value.absent()
          : Value(snapCarboidratoG),
      snapGorduraG: snapGorduraG == null && nullToAbsent
          ? const Value.absent()
          : Value(snapGorduraG),
      energiaEstimada: Value(energiaEstimada),
    );
  }

  factory RegistroAlimento.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RegistroAlimento(
      id: serializer.fromJson<String>(json['id']),
      criadoEm: serializer.fromJson<DateTime>(json['criadoEm']),
      atualizadoEm: serializer.fromJson<DateTime>(json['atualizadoEm']),
      excluidoEm: serializer.fromJson<DateTime?>(json['excluidoEm']),
      versao: serializer.fromJson<int>(json['versao']),
      refeicaoId: serializer.fromJson<String>(json['refeicaoId']),
      alimentoId: serializer.fromJson<String?>(json['alimentoId']),
      nome: serializer.fromJson<String>(json['nome']),
      quantidade: serializer.fromJson<double>(json['quantidade']),
      unidade: serializer.fromJson<String>(json['unidade']),
      porcaoId: serializer.fromJson<String?>(json['porcaoId']),
      gramas: serializer.fromJson<double>(json['gramas']),
      snapKcal: serializer.fromJson<double?>(json['snapKcal']),
      snapProteinaG: serializer.fromJson<double?>(json['snapProteinaG']),
      snapCarboidratoG: serializer.fromJson<double?>(json['snapCarboidratoG']),
      snapGorduraG: serializer.fromJson<double?>(json['snapGorduraG']),
      energiaEstimada: serializer.fromJson<bool>(json['energiaEstimada']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'criadoEm': serializer.toJson<DateTime>(criadoEm),
      'atualizadoEm': serializer.toJson<DateTime>(atualizadoEm),
      'excluidoEm': serializer.toJson<DateTime?>(excluidoEm),
      'versao': serializer.toJson<int>(versao),
      'refeicaoId': serializer.toJson<String>(refeicaoId),
      'alimentoId': serializer.toJson<String?>(alimentoId),
      'nome': serializer.toJson<String>(nome),
      'quantidade': serializer.toJson<double>(quantidade),
      'unidade': serializer.toJson<String>(unidade),
      'porcaoId': serializer.toJson<String?>(porcaoId),
      'gramas': serializer.toJson<double>(gramas),
      'snapKcal': serializer.toJson<double?>(snapKcal),
      'snapProteinaG': serializer.toJson<double?>(snapProteinaG),
      'snapCarboidratoG': serializer.toJson<double?>(snapCarboidratoG),
      'snapGorduraG': serializer.toJson<double?>(snapGorduraG),
      'energiaEstimada': serializer.toJson<bool>(energiaEstimada),
    };
  }

  RegistroAlimento copyWith({
    String? id,
    DateTime? criadoEm,
    DateTime? atualizadoEm,
    Value<DateTime?> excluidoEm = const Value.absent(),
    int? versao,
    String? refeicaoId,
    Value<String?> alimentoId = const Value.absent(),
    String? nome,
    double? quantidade,
    String? unidade,
    Value<String?> porcaoId = const Value.absent(),
    double? gramas,
    Value<double?> snapKcal = const Value.absent(),
    Value<double?> snapProteinaG = const Value.absent(),
    Value<double?> snapCarboidratoG = const Value.absent(),
    Value<double?> snapGorduraG = const Value.absent(),
    bool? energiaEstimada,
  }) => RegistroAlimento(
    id: id ?? this.id,
    criadoEm: criadoEm ?? this.criadoEm,
    atualizadoEm: atualizadoEm ?? this.atualizadoEm,
    excluidoEm: excluidoEm.present ? excluidoEm.value : this.excluidoEm,
    versao: versao ?? this.versao,
    refeicaoId: refeicaoId ?? this.refeicaoId,
    alimentoId: alimentoId.present ? alimentoId.value : this.alimentoId,
    nome: nome ?? this.nome,
    quantidade: quantidade ?? this.quantidade,
    unidade: unidade ?? this.unidade,
    porcaoId: porcaoId.present ? porcaoId.value : this.porcaoId,
    gramas: gramas ?? this.gramas,
    snapKcal: snapKcal.present ? snapKcal.value : this.snapKcal,
    snapProteinaG: snapProteinaG.present
        ? snapProteinaG.value
        : this.snapProteinaG,
    snapCarboidratoG: snapCarboidratoG.present
        ? snapCarboidratoG.value
        : this.snapCarboidratoG,
    snapGorduraG: snapGorduraG.present ? snapGorduraG.value : this.snapGorduraG,
    energiaEstimada: energiaEstimada ?? this.energiaEstimada,
  );
  RegistroAlimento copyWithCompanion(RegistrosAlimentoCompanion data) {
    return RegistroAlimento(
      id: data.id.present ? data.id.value : this.id,
      criadoEm: data.criadoEm.present ? data.criadoEm.value : this.criadoEm,
      atualizadoEm: data.atualizadoEm.present
          ? data.atualizadoEm.value
          : this.atualizadoEm,
      excluidoEm: data.excluidoEm.present
          ? data.excluidoEm.value
          : this.excluidoEm,
      versao: data.versao.present ? data.versao.value : this.versao,
      refeicaoId: data.refeicaoId.present
          ? data.refeicaoId.value
          : this.refeicaoId,
      alimentoId: data.alimentoId.present
          ? data.alimentoId.value
          : this.alimentoId,
      nome: data.nome.present ? data.nome.value : this.nome,
      quantidade: data.quantidade.present
          ? data.quantidade.value
          : this.quantidade,
      unidade: data.unidade.present ? data.unidade.value : this.unidade,
      porcaoId: data.porcaoId.present ? data.porcaoId.value : this.porcaoId,
      gramas: data.gramas.present ? data.gramas.value : this.gramas,
      snapKcal: data.snapKcal.present ? data.snapKcal.value : this.snapKcal,
      snapProteinaG: data.snapProteinaG.present
          ? data.snapProteinaG.value
          : this.snapProteinaG,
      snapCarboidratoG: data.snapCarboidratoG.present
          ? data.snapCarboidratoG.value
          : this.snapCarboidratoG,
      snapGorduraG: data.snapGorduraG.present
          ? data.snapGorduraG.value
          : this.snapGorduraG,
      energiaEstimada: data.energiaEstimada.present
          ? data.energiaEstimada.value
          : this.energiaEstimada,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RegistroAlimento(')
          ..write('id: $id, ')
          ..write('criadoEm: $criadoEm, ')
          ..write('atualizadoEm: $atualizadoEm, ')
          ..write('excluidoEm: $excluidoEm, ')
          ..write('versao: $versao, ')
          ..write('refeicaoId: $refeicaoId, ')
          ..write('alimentoId: $alimentoId, ')
          ..write('nome: $nome, ')
          ..write('quantidade: $quantidade, ')
          ..write('unidade: $unidade, ')
          ..write('porcaoId: $porcaoId, ')
          ..write('gramas: $gramas, ')
          ..write('snapKcal: $snapKcal, ')
          ..write('snapProteinaG: $snapProteinaG, ')
          ..write('snapCarboidratoG: $snapCarboidratoG, ')
          ..write('snapGorduraG: $snapGorduraG, ')
          ..write('energiaEstimada: $energiaEstimada')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    criadoEm,
    atualizadoEm,
    excluidoEm,
    versao,
    refeicaoId,
    alimentoId,
    nome,
    quantidade,
    unidade,
    porcaoId,
    gramas,
    snapKcal,
    snapProteinaG,
    snapCarboidratoG,
    snapGorduraG,
    energiaEstimada,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RegistroAlimento &&
          other.id == this.id &&
          other.criadoEm == this.criadoEm &&
          other.atualizadoEm == this.atualizadoEm &&
          other.excluidoEm == this.excluidoEm &&
          other.versao == this.versao &&
          other.refeicaoId == this.refeicaoId &&
          other.alimentoId == this.alimentoId &&
          other.nome == this.nome &&
          other.quantidade == this.quantidade &&
          other.unidade == this.unidade &&
          other.porcaoId == this.porcaoId &&
          other.gramas == this.gramas &&
          other.snapKcal == this.snapKcal &&
          other.snapProteinaG == this.snapProteinaG &&
          other.snapCarboidratoG == this.snapCarboidratoG &&
          other.snapGorduraG == this.snapGorduraG &&
          other.energiaEstimada == this.energiaEstimada);
}

class RegistrosAlimentoCompanion extends UpdateCompanion<RegistroAlimento> {
  final Value<String> id;
  final Value<DateTime> criadoEm;
  final Value<DateTime> atualizadoEm;
  final Value<DateTime?> excluidoEm;
  final Value<int> versao;
  final Value<String> refeicaoId;
  final Value<String?> alimentoId;
  final Value<String> nome;
  final Value<double> quantidade;
  final Value<String> unidade;
  final Value<String?> porcaoId;
  final Value<double> gramas;
  final Value<double?> snapKcal;
  final Value<double?> snapProteinaG;
  final Value<double?> snapCarboidratoG;
  final Value<double?> snapGorduraG;
  final Value<bool> energiaEstimada;
  final Value<int> rowid;
  const RegistrosAlimentoCompanion({
    this.id = const Value.absent(),
    this.criadoEm = const Value.absent(),
    this.atualizadoEm = const Value.absent(),
    this.excluidoEm = const Value.absent(),
    this.versao = const Value.absent(),
    this.refeicaoId = const Value.absent(),
    this.alimentoId = const Value.absent(),
    this.nome = const Value.absent(),
    this.quantidade = const Value.absent(),
    this.unidade = const Value.absent(),
    this.porcaoId = const Value.absent(),
    this.gramas = const Value.absent(),
    this.snapKcal = const Value.absent(),
    this.snapProteinaG = const Value.absent(),
    this.snapCarboidratoG = const Value.absent(),
    this.snapGorduraG = const Value.absent(),
    this.energiaEstimada = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RegistrosAlimentoCompanion.insert({
    required String id,
    required DateTime criadoEm,
    required DateTime atualizadoEm,
    this.excluidoEm = const Value.absent(),
    this.versao = const Value.absent(),
    required String refeicaoId,
    this.alimentoId = const Value.absent(),
    required String nome,
    required double quantidade,
    required String unidade,
    this.porcaoId = const Value.absent(),
    required double gramas,
    this.snapKcal = const Value.absent(),
    this.snapProteinaG = const Value.absent(),
    this.snapCarboidratoG = const Value.absent(),
    this.snapGorduraG = const Value.absent(),
    this.energiaEstimada = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       criadoEm = Value(criadoEm),
       atualizadoEm = Value(atualizadoEm),
       refeicaoId = Value(refeicaoId),
       nome = Value(nome),
       quantidade = Value(quantidade),
       unidade = Value(unidade),
       gramas = Value(gramas);
  static Insertable<RegistroAlimento> custom({
    Expression<String>? id,
    Expression<DateTime>? criadoEm,
    Expression<DateTime>? atualizadoEm,
    Expression<DateTime>? excluidoEm,
    Expression<int>? versao,
    Expression<String>? refeicaoId,
    Expression<String>? alimentoId,
    Expression<String>? nome,
    Expression<double>? quantidade,
    Expression<String>? unidade,
    Expression<String>? porcaoId,
    Expression<double>? gramas,
    Expression<double>? snapKcal,
    Expression<double>? snapProteinaG,
    Expression<double>? snapCarboidratoG,
    Expression<double>? snapGorduraG,
    Expression<bool>? energiaEstimada,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (criadoEm != null) 'criado_em': criadoEm,
      if (atualizadoEm != null) 'atualizado_em': atualizadoEm,
      if (excluidoEm != null) 'excluido_em': excluidoEm,
      if (versao != null) 'versao': versao,
      if (refeicaoId != null) 'refeicao_id': refeicaoId,
      if (alimentoId != null) 'alimento_id': alimentoId,
      if (nome != null) 'nome': nome,
      if (quantidade != null) 'quantidade': quantidade,
      if (unidade != null) 'unidade': unidade,
      if (porcaoId != null) 'porcao_id': porcaoId,
      if (gramas != null) 'gramas': gramas,
      if (snapKcal != null) 'snap_kcal': snapKcal,
      if (snapProteinaG != null) 'snap_proteina_g': snapProteinaG,
      if (snapCarboidratoG != null) 'snap_carboidrato_g': snapCarboidratoG,
      if (snapGorduraG != null) 'snap_gordura_g': snapGorduraG,
      if (energiaEstimada != null) 'energia_estimada': energiaEstimada,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RegistrosAlimentoCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? criadoEm,
    Value<DateTime>? atualizadoEm,
    Value<DateTime?>? excluidoEm,
    Value<int>? versao,
    Value<String>? refeicaoId,
    Value<String?>? alimentoId,
    Value<String>? nome,
    Value<double>? quantidade,
    Value<String>? unidade,
    Value<String?>? porcaoId,
    Value<double>? gramas,
    Value<double?>? snapKcal,
    Value<double?>? snapProteinaG,
    Value<double?>? snapCarboidratoG,
    Value<double?>? snapGorduraG,
    Value<bool>? energiaEstimada,
    Value<int>? rowid,
  }) {
    return RegistrosAlimentoCompanion(
      id: id ?? this.id,
      criadoEm: criadoEm ?? this.criadoEm,
      atualizadoEm: atualizadoEm ?? this.atualizadoEm,
      excluidoEm: excluidoEm ?? this.excluidoEm,
      versao: versao ?? this.versao,
      refeicaoId: refeicaoId ?? this.refeicaoId,
      alimentoId: alimentoId ?? this.alimentoId,
      nome: nome ?? this.nome,
      quantidade: quantidade ?? this.quantidade,
      unidade: unidade ?? this.unidade,
      porcaoId: porcaoId ?? this.porcaoId,
      gramas: gramas ?? this.gramas,
      snapKcal: snapKcal ?? this.snapKcal,
      snapProteinaG: snapProteinaG ?? this.snapProteinaG,
      snapCarboidratoG: snapCarboidratoG ?? this.snapCarboidratoG,
      snapGorduraG: snapGorduraG ?? this.snapGorduraG,
      energiaEstimada: energiaEstimada ?? this.energiaEstimada,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (criadoEm.present) {
      map['criado_em'] = Variable<DateTime>(criadoEm.value);
    }
    if (atualizadoEm.present) {
      map['atualizado_em'] = Variable<DateTime>(atualizadoEm.value);
    }
    if (excluidoEm.present) {
      map['excluido_em'] = Variable<DateTime>(excluidoEm.value);
    }
    if (versao.present) {
      map['versao'] = Variable<int>(versao.value);
    }
    if (refeicaoId.present) {
      map['refeicao_id'] = Variable<String>(refeicaoId.value);
    }
    if (alimentoId.present) {
      map['alimento_id'] = Variable<String>(alimentoId.value);
    }
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    if (quantidade.present) {
      map['quantidade'] = Variable<double>(quantidade.value);
    }
    if (unidade.present) {
      map['unidade'] = Variable<String>(unidade.value);
    }
    if (porcaoId.present) {
      map['porcao_id'] = Variable<String>(porcaoId.value);
    }
    if (gramas.present) {
      map['gramas'] = Variable<double>(gramas.value);
    }
    if (snapKcal.present) {
      map['snap_kcal'] = Variable<double>(snapKcal.value);
    }
    if (snapProteinaG.present) {
      map['snap_proteina_g'] = Variable<double>(snapProteinaG.value);
    }
    if (snapCarboidratoG.present) {
      map['snap_carboidrato_g'] = Variable<double>(snapCarboidratoG.value);
    }
    if (snapGorduraG.present) {
      map['snap_gordura_g'] = Variable<double>(snapGorduraG.value);
    }
    if (energiaEstimada.present) {
      map['energia_estimada'] = Variable<bool>(energiaEstimada.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RegistrosAlimentoCompanion(')
          ..write('id: $id, ')
          ..write('criadoEm: $criadoEm, ')
          ..write('atualizadoEm: $atualizadoEm, ')
          ..write('excluidoEm: $excluidoEm, ')
          ..write('versao: $versao, ')
          ..write('refeicaoId: $refeicaoId, ')
          ..write('alimentoId: $alimentoId, ')
          ..write('nome: $nome, ')
          ..write('quantidade: $quantidade, ')
          ..write('unidade: $unidade, ')
          ..write('porcaoId: $porcaoId, ')
          ..write('gramas: $gramas, ')
          ..write('snapKcal: $snapKcal, ')
          ..write('snapProteinaG: $snapProteinaG, ')
          ..write('snapCarboidratoG: $snapCarboidratoG, ')
          ..write('snapGorduraG: $snapGorduraG, ')
          ..write('energiaEstimada: $energiaEstimada, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$Banco extends GeneratedDatabase {
  _$Banco(QueryExecutor e) : super(e);
  $BancoManager get managers => $BancoManager(this);
  late final $MedidasTable medidas = $MedidasTable(this);
  late final $VinculosHcTable vinculosHc = $VinculosHcTable(this);
  late final $AppMetaTable appMeta = $AppMetaTable(this);
  late final $AlimentosTable alimentos = $AlimentosTable(this);
  late final $PorcoesTable porcoes = $PorcoesTable(this);
  late final $MetasTable metas = $MetasTable(this);
  late final $RefeicoesTable refeicoes = $RefeicoesTable(this);
  late final $RegistrosAlimentoTable registrosAlimento =
      $RegistrosAlimentoTable(this);
  late final Index vinculoHcId = Index(
    'vinculo_hc_id',
    'CREATE UNIQUE INDEX vinculo_hc_id ON vinculos_hc (hc_id)',
  );
  late final Index alimentoCodigoBarras = Index(
    'alimento_codigo_barras',
    'CREATE INDEX alimento_codigo_barras ON alimentos (codigo_barras)',
  );
  late final Index alimentoNome = Index(
    'alimento_nome',
    'CREATE INDEX alimento_nome ON alimentos (nome)',
  );
  late final Index porcaoAlimento = Index(
    'porcao_alimento',
    'CREATE INDEX porcao_alimento ON porcoes (alimento_id)',
  );
  late final Index metaVigenteDesde = Index(
    'meta_vigente_desde',
    'CREATE INDEX meta_vigente_desde ON metas (vigente_desde)',
  );
  late final Index refeicaoDataLocal = Index(
    'refeicao_data_local',
    'CREATE INDEX refeicao_data_local ON refeicoes (data_local)',
  );
  late final Index registroRefeicao = Index(
    'registro_refeicao',
    'CREATE INDEX registro_refeicao ON registros_alimento (refeicao_id)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    medidas,
    vinculosHc,
    appMeta,
    alimentos,
    porcoes,
    metas,
    refeicoes,
    registrosAlimento,
    vinculoHcId,
    alimentoCodigoBarras,
    alimentoNome,
    porcaoAlimento,
    metaVigenteDesde,
    refeicaoDataLocal,
    registroRefeicao,
  ];
  @override
  DriftDatabaseOptions get options =>
      const DriftDatabaseOptions(storeDateTimeAsText: true);
}

typedef $$MedidasTableCreateCompanionBuilder = MedidasCompanion Function({
  required String id,
  required DateTime criadoEm,
  required DateTime atualizadoEm,
  Value<DateTime?> excluidoEm,
  Value<int> versao,
  required String tipo,
  required double valor,
  required String unidade,
  required DateTime instante,
  required String dataLocal,
  required String fuso,
  required String origem,
  Value<String?> origemApp,
  Value<int> rowid,
});
typedef $$MedidasTableUpdateCompanionBuilder = MedidasCompanion Function({
  Value<String> id,
  Value<DateTime> criadoEm,
  Value<DateTime> atualizadoEm,
  Value<DateTime?> excluidoEm,
  Value<int> versao,
  Value<String> tipo,
  Value<double> valor,
  Value<String> unidade,
  Value<DateTime> instante,
  Value<String> dataLocal,
  Value<String> fuso,
  Value<String> origem,
  Value<String?> origemApp,
  Value<int> rowid,
});

class $$MedidasTableFilterComposer extends Composer<_$Banco, $MedidasTable> {
  $$MedidasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get criadoEm => $composableBuilder(
    column: $table.criadoEm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get atualizadoEm => $composableBuilder(
    column: $table.atualizadoEm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get excluidoEm => $composableBuilder(
    column: $table.excluidoEm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get versao => $composableBuilder(
    column: $table.versao,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get valor => $composableBuilder(
    column: $table.valor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unidade => $composableBuilder(
    column: $table.unidade,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get instante => $composableBuilder(
    column: $table.instante,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dataLocal => $composableBuilder(
    column: $table.dataLocal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fuso => $composableBuilder(
    column: $table.fuso,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get origem => $composableBuilder(
    column: $table.origem,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get origemApp => $composableBuilder(
    column: $table.origemApp,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MedidasTableOrderingComposer extends Composer<_$Banco, $MedidasTable> {
  $$MedidasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get criadoEm => $composableBuilder(
    column: $table.criadoEm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get atualizadoEm => $composableBuilder(
    column: $table.atualizadoEm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get excluidoEm => $composableBuilder(
    column: $table.excluidoEm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get versao => $composableBuilder(
    column: $table.versao,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get valor => $composableBuilder(
    column: $table.valor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unidade => $composableBuilder(
    column: $table.unidade,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get instante => $composableBuilder(
    column: $table.instante,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dataLocal => $composableBuilder(
    column: $table.dataLocal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fuso => $composableBuilder(
    column: $table.fuso,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get origem => $composableBuilder(
    column: $table.origem,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get origemApp => $composableBuilder(
    column: $table.origemApp,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MedidasTableAnnotationComposer
    extends Composer<_$Banco, $MedidasTable> {
  $$MedidasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get criadoEm =>
      $composableBuilder(column: $table.criadoEm, builder: (column) => column);

  GeneratedColumn<DateTime> get atualizadoEm => $composableBuilder(
    column: $table.atualizadoEm,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get excluidoEm => $composableBuilder(
    column: $table.excluidoEm,
    builder: (column) => column,
  );

  GeneratedColumn<int> get versao =>
      $composableBuilder(column: $table.versao, builder: (column) => column);

  GeneratedColumn<String> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => column);

  GeneratedColumn<double> get valor =>
      $composableBuilder(column: $table.valor, builder: (column) => column);

  GeneratedColumn<String> get unidade =>
      $composableBuilder(column: $table.unidade, builder: (column) => column);

  GeneratedColumn<DateTime> get instante =>
      $composableBuilder(column: $table.instante, builder: (column) => column);

  GeneratedColumn<String> get dataLocal =>
      $composableBuilder(column: $table.dataLocal, builder: (column) => column);

  GeneratedColumn<String> get fuso =>
      $composableBuilder(column: $table.fuso, builder: (column) => column);

  GeneratedColumn<String> get origem =>
      $composableBuilder(column: $table.origem, builder: (column) => column);

  GeneratedColumn<String> get origemApp =>
      $composableBuilder(column: $table.origemApp, builder: (column) => column);
}

class $$MedidasTableTableManager
    extends
        RootTableManager<
          _$Banco,
          $MedidasTable,
          Medida,
          $$MedidasTableFilterComposer,
          $$MedidasTableOrderingComposer,
          $$MedidasTableAnnotationComposer,
          $$MedidasTableCreateCompanionBuilder,
          $$MedidasTableUpdateCompanionBuilder,
          (Medida, BaseReferences<_$Banco, $MedidasTable, Medida>),
          Medida,
          PrefetchHooks Function()
        > {
  $$MedidasTableTableManager(_$Banco db, $MedidasTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MedidasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MedidasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MedidasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> criadoEm = const Value.absent(),
                Value<DateTime> atualizadoEm = const Value.absent(),
                Value<DateTime?> excluidoEm = const Value.absent(),
                Value<int> versao = const Value.absent(),
                Value<String> tipo = const Value.absent(),
                Value<double> valor = const Value.absent(),
                Value<String> unidade = const Value.absent(),
                Value<DateTime> instante = const Value.absent(),
                Value<String> dataLocal = const Value.absent(),
                Value<String> fuso = const Value.absent(),
                Value<String> origem = const Value.absent(),
                Value<String?> origemApp = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MedidasCompanion(
                id: id,
                criadoEm: criadoEm,
                atualizadoEm: atualizadoEm,
                excluidoEm: excluidoEm,
                versao: versao,
                tipo: tipo,
                valor: valor,
                unidade: unidade,
                instante: instante,
                dataLocal: dataLocal,
                fuso: fuso,
                origem: origem,
                origemApp: origemApp,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime criadoEm,
                required DateTime atualizadoEm,
                Value<DateTime?> excluidoEm = const Value.absent(),
                Value<int> versao = const Value.absent(),
                required String tipo,
                required double valor,
                required String unidade,
                required DateTime instante,
                required String dataLocal,
                required String fuso,
                required String origem,
                Value<String?> origemApp = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MedidasCompanion.insert(
                id: id,
                criadoEm: criadoEm,
                atualizadoEm: atualizadoEm,
                excluidoEm: excluidoEm,
                versao: versao,
                tipo: tipo,
                valor: valor,
                unidade: unidade,
                instante: instante,
                dataLocal: dataLocal,
                fuso: fuso,
                origem: origem,
                origemApp: origemApp,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MedidasTable, Medida>(table),
                  BaseReferences<_$Banco, $MedidasTable, Medida>(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MedidasTableProcessedTableManager =
    ProcessedTableManager<
      _$Banco,
      $MedidasTable,
      Medida,
      $$MedidasTableFilterComposer,
      $$MedidasTableOrderingComposer,
      $$MedidasTableAnnotationComposer,
      $$MedidasTableCreateCompanionBuilder,
      $$MedidasTableUpdateCompanionBuilder,
      (Medida, BaseReferences<_$Banco, $MedidasTable, Medida>),
      Medida,
      PrefetchHooks Function()
    >;
typedef $$VinculosHcTableCreateCompanionBuilder = VinculosHcCompanion Function({
  required String entidade,
  required String registroId,
  Value<String?> hcId,
  Value<int?> versaoEnviada,
  required String estado,
  Value<String?> ultimoErro,
  required DateTime atualizadoEm,
  Value<int> rowid,
});
typedef $$VinculosHcTableUpdateCompanionBuilder = VinculosHcCompanion Function({
  Value<String> entidade,
  Value<String> registroId,
  Value<String?> hcId,
  Value<int?> versaoEnviada,
  Value<String> estado,
  Value<String?> ultimoErro,
  Value<DateTime> atualizadoEm,
  Value<int> rowid,
});

class $$VinculosHcTableFilterComposer
    extends Composer<_$Banco, $VinculosHcTable> {
  $$VinculosHcTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get entidade => $composableBuilder(
    column: $table.entidade,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get registroId => $composableBuilder(
    column: $table.registroId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hcId => $composableBuilder(
    column: $table.hcId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get versaoEnviada => $composableBuilder(
    column: $table.versaoEnviada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ultimoErro => $composableBuilder(
    column: $table.ultimoErro,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get atualizadoEm => $composableBuilder(
    column: $table.atualizadoEm,
    builder: (column) => ColumnFilters(column),
  );
}

class $$VinculosHcTableOrderingComposer
    extends Composer<_$Banco, $VinculosHcTable> {
  $$VinculosHcTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get entidade => $composableBuilder(
    column: $table.entidade,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get registroId => $composableBuilder(
    column: $table.registroId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hcId => $composableBuilder(
    column: $table.hcId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get versaoEnviada => $composableBuilder(
    column: $table.versaoEnviada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ultimoErro => $composableBuilder(
    column: $table.ultimoErro,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get atualizadoEm => $composableBuilder(
    column: $table.atualizadoEm,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$VinculosHcTableAnnotationComposer
    extends Composer<_$Banco, $VinculosHcTable> {
  $$VinculosHcTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get entidade =>
      $composableBuilder(column: $table.entidade, builder: (column) => column);

  GeneratedColumn<String> get registroId => $composableBuilder(
    column: $table.registroId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get hcId =>
      $composableBuilder(column: $table.hcId, builder: (column) => column);

  GeneratedColumn<int> get versaoEnviada => $composableBuilder(
    column: $table.versaoEnviada,
    builder: (column) => column,
  );

  GeneratedColumn<String> get estado =>
      $composableBuilder(column: $table.estado, builder: (column) => column);

  GeneratedColumn<String> get ultimoErro => $composableBuilder(
    column: $table.ultimoErro,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get atualizadoEm => $composableBuilder(
    column: $table.atualizadoEm,
    builder: (column) => column,
  );
}

class $$VinculosHcTableTableManager
    extends
        RootTableManager<
          _$Banco,
          $VinculosHcTable,
          VinculosHcData,
          $$VinculosHcTableFilterComposer,
          $$VinculosHcTableOrderingComposer,
          $$VinculosHcTableAnnotationComposer,
          $$VinculosHcTableCreateCompanionBuilder,
          $$VinculosHcTableUpdateCompanionBuilder,
          (
            VinculosHcData,
            BaseReferences<_$Banco, $VinculosHcTable, VinculosHcData>,
          ),
          VinculosHcData,
          PrefetchHooks Function()
        > {
  $$VinculosHcTableTableManager(_$Banco db, $VinculosHcTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VinculosHcTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VinculosHcTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VinculosHcTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> entidade = const Value.absent(),
                Value<String> registroId = const Value.absent(),
                Value<String?> hcId = const Value.absent(),
                Value<int?> versaoEnviada = const Value.absent(),
                Value<String> estado = const Value.absent(),
                Value<String?> ultimoErro = const Value.absent(),
                Value<DateTime> atualizadoEm = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VinculosHcCompanion(
                entidade: entidade,
                registroId: registroId,
                hcId: hcId,
                versaoEnviada: versaoEnviada,
                estado: estado,
                ultimoErro: ultimoErro,
                atualizadoEm: atualizadoEm,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String entidade,
                required String registroId,
                Value<String?> hcId = const Value.absent(),
                Value<int?> versaoEnviada = const Value.absent(),
                required String estado,
                Value<String?> ultimoErro = const Value.absent(),
                required DateTime atualizadoEm,
                Value<int> rowid = const Value.absent(),
              }) => VinculosHcCompanion.insert(
                entidade: entidade,
                registroId: registroId,
                hcId: hcId,
                versaoEnviada: versaoEnviada,
                estado: estado,
                ultimoErro: ultimoErro,
                atualizadoEm: atualizadoEm,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$VinculosHcTable, VinculosHcData>(table),
                  BaseReferences<_$Banco, $VinculosHcTable, VinculosHcData>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$VinculosHcTableProcessedTableManager =
    ProcessedTableManager<
      _$Banco,
      $VinculosHcTable,
      VinculosHcData,
      $$VinculosHcTableFilterComposer,
      $$VinculosHcTableOrderingComposer,
      $$VinculosHcTableAnnotationComposer,
      $$VinculosHcTableCreateCompanionBuilder,
      $$VinculosHcTableUpdateCompanionBuilder,
      (
        VinculosHcData,
        BaseReferences<_$Banco, $VinculosHcTable, VinculosHcData>,
      ),
      VinculosHcData,
      PrefetchHooks Function()
    >;
typedef $$AppMetaTableCreateCompanionBuilder = AppMetaCompanion Function({
  required String chave,
  required String valor,
  Value<int> rowid,
});
typedef $$AppMetaTableUpdateCompanionBuilder = AppMetaCompanion Function({
  Value<String> chave,
  Value<String> valor,
  Value<int> rowid,
});

class $$AppMetaTableFilterComposer extends Composer<_$Banco, $AppMetaTable> {
  $$AppMetaTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get chave => $composableBuilder(
    column: $table.chave,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get valor => $composableBuilder(
    column: $table.valor,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppMetaTableOrderingComposer extends Composer<_$Banco, $AppMetaTable> {
  $$AppMetaTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get chave => $composableBuilder(
    column: $table.chave,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get valor => $composableBuilder(
    column: $table.valor,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppMetaTableAnnotationComposer
    extends Composer<_$Banco, $AppMetaTable> {
  $$AppMetaTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get chave =>
      $composableBuilder(column: $table.chave, builder: (column) => column);

  GeneratedColumn<String> get valor =>
      $composableBuilder(column: $table.valor, builder: (column) => column);
}

class $$AppMetaTableTableManager
    extends
        RootTableManager<
          _$Banco,
          $AppMetaTable,
          AppMetaData,
          $$AppMetaTableFilterComposer,
          $$AppMetaTableOrderingComposer,
          $$AppMetaTableAnnotationComposer,
          $$AppMetaTableCreateCompanionBuilder,
          $$AppMetaTableUpdateCompanionBuilder,
          (AppMetaData, BaseReferences<_$Banco, $AppMetaTable, AppMetaData>),
          AppMetaData,
          PrefetchHooks Function()
        > {
  $$AppMetaTableTableManager(_$Banco db, $AppMetaTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppMetaTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppMetaTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppMetaTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> chave = const Value.absent(),
            Value<String> valor = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) => AppMetaCompanion(chave: chave, valor: valor, rowid: rowid),
          createCompanionCallback:
              ({
                required String chave,
                required String valor,
                Value<int> rowid = const Value.absent(),
              }) => AppMetaCompanion.insert(
                chave: chave,
                valor: valor,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AppMetaTable, AppMetaData>(table),
                  BaseReferences<_$Banco, $AppMetaTable, AppMetaData>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppMetaTableProcessedTableManager =
    ProcessedTableManager<
      _$Banco,
      $AppMetaTable,
      AppMetaData,
      $$AppMetaTableFilterComposer,
      $$AppMetaTableOrderingComposer,
      $$AppMetaTableAnnotationComposer,
      $$AppMetaTableCreateCompanionBuilder,
      $$AppMetaTableUpdateCompanionBuilder,
      (AppMetaData, BaseReferences<_$Banco, $AppMetaTable, AppMetaData>),
      AppMetaData,
      PrefetchHooks Function()
    >;
typedef $$AlimentosTableCreateCompanionBuilder = AlimentosCompanion Function({
  required String id,
  required DateTime criadoEm,
  required DateTime atualizadoEm,
  Value<DateTime?> excluidoEm,
  Value<int> versao,
  required String origem,
  Value<String?> origemId,
  required String nome,
  Value<String?> marca,
  Value<String?> grupo,
  required String base,
  Value<double?> kcal,
  Value<double?> proteinaG,
  Value<double?> carboidratoG,
  Value<double?> gorduraG,
  Value<double?> fibraG,
  Value<double?> sodioMg,
  Value<String?> codigoBarras,
  Value<bool> favorito,
  Value<bool> conferido,
  Value<String?> versaoCatalogo,
  Value<String?> termosBusca,
  Value<int> rowid,
});
typedef $$AlimentosTableUpdateCompanionBuilder = AlimentosCompanion Function({
  Value<String> id,
  Value<DateTime> criadoEm,
  Value<DateTime> atualizadoEm,
  Value<DateTime?> excluidoEm,
  Value<int> versao,
  Value<String> origem,
  Value<String?> origemId,
  Value<String> nome,
  Value<String?> marca,
  Value<String?> grupo,
  Value<String> base,
  Value<double?> kcal,
  Value<double?> proteinaG,
  Value<double?> carboidratoG,
  Value<double?> gorduraG,
  Value<double?> fibraG,
  Value<double?> sodioMg,
  Value<String?> codigoBarras,
  Value<bool> favorito,
  Value<bool> conferido,
  Value<String?> versaoCatalogo,
  Value<String?> termosBusca,
  Value<int> rowid,
});

final class $$AlimentosTableReferences
    extends BaseReferences<_$Banco, $AlimentosTable, Alimento> {
  $$AlimentosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$PorcoesTable, List<Porcao>> _porcoesRefsTable(
    _$Banco db,
  ) => MultiTypedResultKey.fromTable(
    db.porcoes,
    aliasName: 'alimentos__id__porcoes__alimento_id',
  );

  $$PorcoesTableProcessedTableManager get porcoesRefs {
    final manager = $$PorcoesTableTableManager(
      $_db,
      $_db.porcoes,
    ).filter((f) => f.alimentoId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_porcoesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$RegistrosAlimentoTable, List<RegistroAlimento>>
  _registrosAlimentoRefsTable(_$Banco db) => MultiTypedResultKey.fromTable(
    db.registrosAlimento,
    aliasName: 'alimentos__id__registros_alimento__alimento_id',
  );

  $$RegistrosAlimentoTableProcessedTableManager get registrosAlimentoRefs {
    final manager = $$RegistrosAlimentoTableTableManager(
      $_db,
      $_db.registrosAlimento,
    ).filter((f) => f.alimentoId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _registrosAlimentoRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$AlimentosTableFilterComposer
    extends Composer<_$Banco, $AlimentosTable> {
  $$AlimentosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get criadoEm => $composableBuilder(
    column: $table.criadoEm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get atualizadoEm => $composableBuilder(
    column: $table.atualizadoEm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get excluidoEm => $composableBuilder(
    column: $table.excluidoEm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get versao => $composableBuilder(
    column: $table.versao,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get origem => $composableBuilder(
    column: $table.origem,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get origemId => $composableBuilder(
    column: $table.origemId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get marca => $composableBuilder(
    column: $table.marca,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get grupo => $composableBuilder(
    column: $table.grupo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get base => $composableBuilder(
    column: $table.base,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get kcal => $composableBuilder(
    column: $table.kcal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get proteinaG => $composableBuilder(
    column: $table.proteinaG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get carboidratoG => $composableBuilder(
    column: $table.carboidratoG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get gorduraG => $composableBuilder(
    column: $table.gorduraG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get fibraG => $composableBuilder(
    column: $table.fibraG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get sodioMg => $composableBuilder(
    column: $table.sodioMg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get codigoBarras => $composableBuilder(
    column: $table.codigoBarras,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get favorito => $composableBuilder(
    column: $table.favorito,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get conferido => $composableBuilder(
    column: $table.conferido,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get versaoCatalogo => $composableBuilder(
    column: $table.versaoCatalogo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get termosBusca => $composableBuilder(
    column: $table.termosBusca,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> porcoesRefs(
    Expression<bool> Function($$PorcoesTableFilterComposer f) f,
  ) {
    final $$PorcoesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.porcoes,
      getReferencedColumn: (t) => t.alimentoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PorcoesTableFilterComposer(
            $db: $db,
            $table: $db.porcoes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> registrosAlimentoRefs(
    Expression<bool> Function($$RegistrosAlimentoTableFilterComposer f) f,
  ) {
    final $$RegistrosAlimentoTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.registrosAlimento,
      getReferencedColumn: (t) => t.alimentoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RegistrosAlimentoTableFilterComposer(
            $db: $db,
            $table: $db.registrosAlimento,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$AlimentosTableOrderingComposer
    extends Composer<_$Banco, $AlimentosTable> {
  $$AlimentosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get criadoEm => $composableBuilder(
    column: $table.criadoEm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get atualizadoEm => $composableBuilder(
    column: $table.atualizadoEm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get excluidoEm => $composableBuilder(
    column: $table.excluidoEm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get versao => $composableBuilder(
    column: $table.versao,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get origem => $composableBuilder(
    column: $table.origem,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get origemId => $composableBuilder(
    column: $table.origemId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get marca => $composableBuilder(
    column: $table.marca,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get grupo => $composableBuilder(
    column: $table.grupo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get base => $composableBuilder(
    column: $table.base,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get kcal => $composableBuilder(
    column: $table.kcal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get proteinaG => $composableBuilder(
    column: $table.proteinaG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get carboidratoG => $composableBuilder(
    column: $table.carboidratoG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get gorduraG => $composableBuilder(
    column: $table.gorduraG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get fibraG => $composableBuilder(
    column: $table.fibraG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get sodioMg => $composableBuilder(
    column: $table.sodioMg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get codigoBarras => $composableBuilder(
    column: $table.codigoBarras,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get favorito => $composableBuilder(
    column: $table.favorito,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get conferido => $composableBuilder(
    column: $table.conferido,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get versaoCatalogo => $composableBuilder(
    column: $table.versaoCatalogo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get termosBusca => $composableBuilder(
    column: $table.termosBusca,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AlimentosTableAnnotationComposer
    extends Composer<_$Banco, $AlimentosTable> {
  $$AlimentosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get criadoEm =>
      $composableBuilder(column: $table.criadoEm, builder: (column) => column);

  GeneratedColumn<DateTime> get atualizadoEm => $composableBuilder(
    column: $table.atualizadoEm,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get excluidoEm => $composableBuilder(
    column: $table.excluidoEm,
    builder: (column) => column,
  );

  GeneratedColumn<int> get versao =>
      $composableBuilder(column: $table.versao, builder: (column) => column);

  GeneratedColumn<String> get origem =>
      $composableBuilder(column: $table.origem, builder: (column) => column);

  GeneratedColumn<String> get origemId =>
      $composableBuilder(column: $table.origemId, builder: (column) => column);

  GeneratedColumn<String> get nome =>
      $composableBuilder(column: $table.nome, builder: (column) => column);

  GeneratedColumn<String> get marca =>
      $composableBuilder(column: $table.marca, builder: (column) => column);

  GeneratedColumn<String> get grupo =>
      $composableBuilder(column: $table.grupo, builder: (column) => column);

  GeneratedColumn<String> get base =>
      $composableBuilder(column: $table.base, builder: (column) => column);

  GeneratedColumn<double> get kcal =>
      $composableBuilder(column: $table.kcal, builder: (column) => column);

  GeneratedColumn<double> get proteinaG =>
      $composableBuilder(column: $table.proteinaG, builder: (column) => column);

  GeneratedColumn<double> get carboidratoG => $composableBuilder(
    column: $table.carboidratoG,
    builder: (column) => column,
  );

  GeneratedColumn<double> get gorduraG =>
      $composableBuilder(column: $table.gorduraG, builder: (column) => column);

  GeneratedColumn<double> get fibraG =>
      $composableBuilder(column: $table.fibraG, builder: (column) => column);

  GeneratedColumn<double> get sodioMg =>
      $composableBuilder(column: $table.sodioMg, builder: (column) => column);

  GeneratedColumn<String> get codigoBarras => $composableBuilder(
    column: $table.codigoBarras,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get favorito =>
      $composableBuilder(column: $table.favorito, builder: (column) => column);

  GeneratedColumn<bool> get conferido =>
      $composableBuilder(column: $table.conferido, builder: (column) => column);

  GeneratedColumn<String> get versaoCatalogo => $composableBuilder(
    column: $table.versaoCatalogo,
    builder: (column) => column,
  );

  GeneratedColumn<String> get termosBusca => $composableBuilder(
    column: $table.termosBusca,
    builder: (column) => column,
  );

  Expression<T> porcoesRefs<T extends Object>(
    Expression<T> Function($$PorcoesTableAnnotationComposer a) f,
  ) {
    final $$PorcoesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.porcoes,
      getReferencedColumn: (t) => t.alimentoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PorcoesTableAnnotationComposer(
            $db: $db,
            $table: $db.porcoes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> registrosAlimentoRefs<T extends Object>(
    Expression<T> Function($$RegistrosAlimentoTableAnnotationComposer a) f,
  ) {
    final $$RegistrosAlimentoTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.registrosAlimento,
          getReferencedColumn: (t) => t.alimentoId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$RegistrosAlimentoTableAnnotationComposer(
                $db: $db,
                $table: $db.registrosAlimento,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$AlimentosTableTableManager
    extends
        RootTableManager<
          _$Banco,
          $AlimentosTable,
          Alimento,
          $$AlimentosTableFilterComposer,
          $$AlimentosTableOrderingComposer,
          $$AlimentosTableAnnotationComposer,
          $$AlimentosTableCreateCompanionBuilder,
          $$AlimentosTableUpdateCompanionBuilder,
          (Alimento, $$AlimentosTableReferences),
          Alimento,
          PrefetchHooks Function({bool porcoesRefs, bool registrosAlimentoRefs})
        > {
  $$AlimentosTableTableManager(_$Banco db, $AlimentosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AlimentosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AlimentosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AlimentosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> criadoEm = const Value.absent(),
                Value<DateTime> atualizadoEm = const Value.absent(),
                Value<DateTime?> excluidoEm = const Value.absent(),
                Value<int> versao = const Value.absent(),
                Value<String> origem = const Value.absent(),
                Value<String?> origemId = const Value.absent(),
                Value<String> nome = const Value.absent(),
                Value<String?> marca = const Value.absent(),
                Value<String?> grupo = const Value.absent(),
                Value<String> base = const Value.absent(),
                Value<double?> kcal = const Value.absent(),
                Value<double?> proteinaG = const Value.absent(),
                Value<double?> carboidratoG = const Value.absent(),
                Value<double?> gorduraG = const Value.absent(),
                Value<double?> fibraG = const Value.absent(),
                Value<double?> sodioMg = const Value.absent(),
                Value<String?> codigoBarras = const Value.absent(),
                Value<bool> favorito = const Value.absent(),
                Value<bool> conferido = const Value.absent(),
                Value<String?> versaoCatalogo = const Value.absent(),
                Value<String?> termosBusca = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AlimentosCompanion(
                id: id,
                criadoEm: criadoEm,
                atualizadoEm: atualizadoEm,
                excluidoEm: excluidoEm,
                versao: versao,
                origem: origem,
                origemId: origemId,
                nome: nome,
                marca: marca,
                grupo: grupo,
                base: base,
                kcal: kcal,
                proteinaG: proteinaG,
                carboidratoG: carboidratoG,
                gorduraG: gorduraG,
                fibraG: fibraG,
                sodioMg: sodioMg,
                codigoBarras: codigoBarras,
                favorito: favorito,
                conferido: conferido,
                versaoCatalogo: versaoCatalogo,
                termosBusca: termosBusca,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime criadoEm,
                required DateTime atualizadoEm,
                Value<DateTime?> excluidoEm = const Value.absent(),
                Value<int> versao = const Value.absent(),
                required String origem,
                Value<String?> origemId = const Value.absent(),
                required String nome,
                Value<String?> marca = const Value.absent(),
                Value<String?> grupo = const Value.absent(),
                required String base,
                Value<double?> kcal = const Value.absent(),
                Value<double?> proteinaG = const Value.absent(),
                Value<double?> carboidratoG = const Value.absent(),
                Value<double?> gorduraG = const Value.absent(),
                Value<double?> fibraG = const Value.absent(),
                Value<double?> sodioMg = const Value.absent(),
                Value<String?> codigoBarras = const Value.absent(),
                Value<bool> favorito = const Value.absent(),
                Value<bool> conferido = const Value.absent(),
                Value<String?> versaoCatalogo = const Value.absent(),
                Value<String?> termosBusca = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AlimentosCompanion.insert(
                id: id,
                criadoEm: criadoEm,
                atualizadoEm: atualizadoEm,
                excluidoEm: excluidoEm,
                versao: versao,
                origem: origem,
                origemId: origemId,
                nome: nome,
                marca: marca,
                grupo: grupo,
                base: base,
                kcal: kcal,
                proteinaG: proteinaG,
                carboidratoG: carboidratoG,
                gorduraG: gorduraG,
                fibraG: fibraG,
                sodioMg: sodioMg,
                codigoBarras: codigoBarras,
                favorito: favorito,
                conferido: conferido,
                versaoCatalogo: versaoCatalogo,
                termosBusca: termosBusca,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AlimentosTable, Alimento>(table),
                  $$AlimentosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({porcoesRefs = false, registrosAlimentoRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (porcoesRefs) db.porcoes,
                    if (registrosAlimentoRefs) db.registrosAlimento,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (porcoesRefs)
                        await $_getPrefetchedDataByColumns<
                          Alimento,
                          $AlimentosTable,
                          Porcao,
                          $PorcoesTable
                        >(
                          currentTable: table,
                          referencedTable: $$AlimentosTableReferences
                              ._porcoesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AlimentosTableReferences(
                                db,
                                table,
                                p0,
                              ).porcoesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'alimento_id',
                          typedResults: items,
                        ),
                      if (registrosAlimentoRefs)
                        await $_getPrefetchedDataByColumns<
                          Alimento,
                          $AlimentosTable,
                          RegistroAlimento,
                          $RegistrosAlimentoTable
                        >(
                          currentTable: table,
                          referencedTable: $$AlimentosTableReferences
                              ._registrosAlimentoRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AlimentosTableReferences(
                                db,
                                table,
                                p0,
                              ).registrosAlimentoRefs,
                          currentColumn: 'id',
                          referencedColumn: 'alimento_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$AlimentosTableProcessedTableManager =
    ProcessedTableManager<
      _$Banco,
      $AlimentosTable,
      Alimento,
      $$AlimentosTableFilterComposer,
      $$AlimentosTableOrderingComposer,
      $$AlimentosTableAnnotationComposer,
      $$AlimentosTableCreateCompanionBuilder,
      $$AlimentosTableUpdateCompanionBuilder,
      (Alimento, $$AlimentosTableReferences),
      Alimento,
      PrefetchHooks Function({bool porcoesRefs, bool registrosAlimentoRefs})
    >;
typedef $$PorcoesTableCreateCompanionBuilder = PorcoesCompanion Function({
  required String id,
  required DateTime criadoEm,
  required DateTime atualizadoEm,
  Value<DateTime?> excluidoEm,
  Value<int> versao,
  required String alimentoId,
  required String nome,
  required double gramas,
  Value<int> rowid,
});
typedef $$PorcoesTableUpdateCompanionBuilder = PorcoesCompanion Function({
  Value<String> id,
  Value<DateTime> criadoEm,
  Value<DateTime> atualizadoEm,
  Value<DateTime?> excluidoEm,
  Value<int> versao,
  Value<String> alimentoId,
  Value<String> nome,
  Value<double> gramas,
  Value<int> rowid,
});

final class $$PorcoesTableReferences
    extends BaseReferences<_$Banco, $PorcoesTable, Porcao> {
  $$PorcoesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $AlimentosTable _alimentoIdTable(_$Banco db) =>
      db.alimentos.createAlias('porcoes__alimento_id__alimentos__id');

  $$AlimentosTableProcessedTableManager get alimentoId {
    final $_column = $_itemColumn<String>('alimento_id')!;

    final manager = $$AlimentosTableTableManager(
      $_db,
      $_db.alimentos,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_alimentoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PorcoesTableFilterComposer extends Composer<_$Banco, $PorcoesTable> {
  $$PorcoesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get criadoEm => $composableBuilder(
    column: $table.criadoEm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get atualizadoEm => $composableBuilder(
    column: $table.atualizadoEm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get excluidoEm => $composableBuilder(
    column: $table.excluidoEm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get versao => $composableBuilder(
    column: $table.versao,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get gramas => $composableBuilder(
    column: $table.gramas,
    builder: (column) => ColumnFilters(column),
  );

  $$AlimentosTableFilterComposer get alimentoId {
    final $$AlimentosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.alimentoId,
      referencedTable: $db.alimentos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AlimentosTableFilterComposer(
            $db: $db,
            $table: $db.alimentos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PorcoesTableOrderingComposer extends Composer<_$Banco, $PorcoesTable> {
  $$PorcoesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get criadoEm => $composableBuilder(
    column: $table.criadoEm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get atualizadoEm => $composableBuilder(
    column: $table.atualizadoEm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get excluidoEm => $composableBuilder(
    column: $table.excluidoEm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get versao => $composableBuilder(
    column: $table.versao,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get gramas => $composableBuilder(
    column: $table.gramas,
    builder: (column) => ColumnOrderings(column),
  );

  $$AlimentosTableOrderingComposer get alimentoId {
    final $$AlimentosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.alimentoId,
      referencedTable: $db.alimentos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AlimentosTableOrderingComposer(
            $db: $db,
            $table: $db.alimentos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PorcoesTableAnnotationComposer
    extends Composer<_$Banco, $PorcoesTable> {
  $$PorcoesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get criadoEm =>
      $composableBuilder(column: $table.criadoEm, builder: (column) => column);

  GeneratedColumn<DateTime> get atualizadoEm => $composableBuilder(
    column: $table.atualizadoEm,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get excluidoEm => $composableBuilder(
    column: $table.excluidoEm,
    builder: (column) => column,
  );

  GeneratedColumn<int> get versao =>
      $composableBuilder(column: $table.versao, builder: (column) => column);

  GeneratedColumn<String> get nome =>
      $composableBuilder(column: $table.nome, builder: (column) => column);

  GeneratedColumn<double> get gramas =>
      $composableBuilder(column: $table.gramas, builder: (column) => column);

  $$AlimentosTableAnnotationComposer get alimentoId {
    final $$AlimentosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.alimentoId,
      referencedTable: $db.alimentos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AlimentosTableAnnotationComposer(
            $db: $db,
            $table: $db.alimentos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PorcoesTableTableManager
    extends
        RootTableManager<
          _$Banco,
          $PorcoesTable,
          Porcao,
          $$PorcoesTableFilterComposer,
          $$PorcoesTableOrderingComposer,
          $$PorcoesTableAnnotationComposer,
          $$PorcoesTableCreateCompanionBuilder,
          $$PorcoesTableUpdateCompanionBuilder,
          (Porcao, $$PorcoesTableReferences),
          Porcao,
          PrefetchHooks Function({bool alimentoId})
        > {
  $$PorcoesTableTableManager(_$Banco db, $PorcoesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PorcoesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PorcoesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PorcoesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> criadoEm = const Value.absent(),
                Value<DateTime> atualizadoEm = const Value.absent(),
                Value<DateTime?> excluidoEm = const Value.absent(),
                Value<int> versao = const Value.absent(),
                Value<String> alimentoId = const Value.absent(),
                Value<String> nome = const Value.absent(),
                Value<double> gramas = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PorcoesCompanion(
                id: id,
                criadoEm: criadoEm,
                atualizadoEm: atualizadoEm,
                excluidoEm: excluidoEm,
                versao: versao,
                alimentoId: alimentoId,
                nome: nome,
                gramas: gramas,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime criadoEm,
                required DateTime atualizadoEm,
                Value<DateTime?> excluidoEm = const Value.absent(),
                Value<int> versao = const Value.absent(),
                required String alimentoId,
                required String nome,
                required double gramas,
                Value<int> rowid = const Value.absent(),
              }) => PorcoesCompanion.insert(
                id: id,
                criadoEm: criadoEm,
                atualizadoEm: atualizadoEm,
                excluidoEm: excluidoEm,
                versao: versao,
                alimentoId: alimentoId,
                nome: nome,
                gramas: gramas,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PorcoesTable, Porcao>(table),
                  $$PorcoesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({alimentoId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (alimentoId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.alimentoId,
                        referencedTable: $$PorcoesTableReferences
                            ._alimentoIdTable(db),
                        referencedColumn: $$PorcoesTableReferences
                            ._alimentoIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$PorcoesTableProcessedTableManager =
    ProcessedTableManager<
      _$Banco,
      $PorcoesTable,
      Porcao,
      $$PorcoesTableFilterComposer,
      $$PorcoesTableOrderingComposer,
      $$PorcoesTableAnnotationComposer,
      $$PorcoesTableCreateCompanionBuilder,
      $$PorcoesTableUpdateCompanionBuilder,
      (Porcao, $$PorcoesTableReferences),
      Porcao,
      PrefetchHooks Function({bool alimentoId})
    >;
typedef $$MetasTableCreateCompanionBuilder = MetasCompanion Function({
  required String id,
  required DateTime criadoEm,
  required DateTime atualizadoEm,
  Value<DateTime?> excluidoEm,
  Value<int> versao,
  required String vigenteDesde,
  required double kcal,
  required double proteinaG,
  required double carboidratoG,
  required double gorduraG,
  Value<double> toleranciaPct,
  Value<int> rowid,
});
typedef $$MetasTableUpdateCompanionBuilder = MetasCompanion Function({
  Value<String> id,
  Value<DateTime> criadoEm,
  Value<DateTime> atualizadoEm,
  Value<DateTime?> excluidoEm,
  Value<int> versao,
  Value<String> vigenteDesde,
  Value<double> kcal,
  Value<double> proteinaG,
  Value<double> carboidratoG,
  Value<double> gorduraG,
  Value<double> toleranciaPct,
  Value<int> rowid,
});

class $$MetasTableFilterComposer extends Composer<_$Banco, $MetasTable> {
  $$MetasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get criadoEm => $composableBuilder(
    column: $table.criadoEm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get atualizadoEm => $composableBuilder(
    column: $table.atualizadoEm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get excluidoEm => $composableBuilder(
    column: $table.excluidoEm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get versao => $composableBuilder(
    column: $table.versao,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get vigenteDesde => $composableBuilder(
    column: $table.vigenteDesde,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get kcal => $composableBuilder(
    column: $table.kcal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get proteinaG => $composableBuilder(
    column: $table.proteinaG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get carboidratoG => $composableBuilder(
    column: $table.carboidratoG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get gorduraG => $composableBuilder(
    column: $table.gorduraG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get toleranciaPct => $composableBuilder(
    column: $table.toleranciaPct,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MetasTableOrderingComposer extends Composer<_$Banco, $MetasTable> {
  $$MetasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get criadoEm => $composableBuilder(
    column: $table.criadoEm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get atualizadoEm => $composableBuilder(
    column: $table.atualizadoEm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get excluidoEm => $composableBuilder(
    column: $table.excluidoEm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get versao => $composableBuilder(
    column: $table.versao,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get vigenteDesde => $composableBuilder(
    column: $table.vigenteDesde,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get kcal => $composableBuilder(
    column: $table.kcal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get proteinaG => $composableBuilder(
    column: $table.proteinaG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get carboidratoG => $composableBuilder(
    column: $table.carboidratoG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get gorduraG => $composableBuilder(
    column: $table.gorduraG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get toleranciaPct => $composableBuilder(
    column: $table.toleranciaPct,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MetasTableAnnotationComposer extends Composer<_$Banco, $MetasTable> {
  $$MetasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get criadoEm =>
      $composableBuilder(column: $table.criadoEm, builder: (column) => column);

  GeneratedColumn<DateTime> get atualizadoEm => $composableBuilder(
    column: $table.atualizadoEm,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get excluidoEm => $composableBuilder(
    column: $table.excluidoEm,
    builder: (column) => column,
  );

  GeneratedColumn<int> get versao =>
      $composableBuilder(column: $table.versao, builder: (column) => column);

  GeneratedColumn<String> get vigenteDesde => $composableBuilder(
    column: $table.vigenteDesde,
    builder: (column) => column,
  );

  GeneratedColumn<double> get kcal =>
      $composableBuilder(column: $table.kcal, builder: (column) => column);

  GeneratedColumn<double> get proteinaG =>
      $composableBuilder(column: $table.proteinaG, builder: (column) => column);

  GeneratedColumn<double> get carboidratoG => $composableBuilder(
    column: $table.carboidratoG,
    builder: (column) => column,
  );

  GeneratedColumn<double> get gorduraG =>
      $composableBuilder(column: $table.gorduraG, builder: (column) => column);

  GeneratedColumn<double> get toleranciaPct => $composableBuilder(
    column: $table.toleranciaPct,
    builder: (column) => column,
  );
}

class $$MetasTableTableManager
    extends
        RootTableManager<
          _$Banco,
          $MetasTable,
          MetaSalva,
          $$MetasTableFilterComposer,
          $$MetasTableOrderingComposer,
          $$MetasTableAnnotationComposer,
          $$MetasTableCreateCompanionBuilder,
          $$MetasTableUpdateCompanionBuilder,
          (MetaSalva, BaseReferences<_$Banco, $MetasTable, MetaSalva>),
          MetaSalva,
          PrefetchHooks Function()
        > {
  $$MetasTableTableManager(_$Banco db, $MetasTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MetasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MetasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MetasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> criadoEm = const Value.absent(),
                Value<DateTime> atualizadoEm = const Value.absent(),
                Value<DateTime?> excluidoEm = const Value.absent(),
                Value<int> versao = const Value.absent(),
                Value<String> vigenteDesde = const Value.absent(),
                Value<double> kcal = const Value.absent(),
                Value<double> proteinaG = const Value.absent(),
                Value<double> carboidratoG = const Value.absent(),
                Value<double> gorduraG = const Value.absent(),
                Value<double> toleranciaPct = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MetasCompanion(
                id: id,
                criadoEm: criadoEm,
                atualizadoEm: atualizadoEm,
                excluidoEm: excluidoEm,
                versao: versao,
                vigenteDesde: vigenteDesde,
                kcal: kcal,
                proteinaG: proteinaG,
                carboidratoG: carboidratoG,
                gorduraG: gorduraG,
                toleranciaPct: toleranciaPct,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime criadoEm,
                required DateTime atualizadoEm,
                Value<DateTime?> excluidoEm = const Value.absent(),
                Value<int> versao = const Value.absent(),
                required String vigenteDesde,
                required double kcal,
                required double proteinaG,
                required double carboidratoG,
                required double gorduraG,
                Value<double> toleranciaPct = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MetasCompanion.insert(
                id: id,
                criadoEm: criadoEm,
                atualizadoEm: atualizadoEm,
                excluidoEm: excluidoEm,
                versao: versao,
                vigenteDesde: vigenteDesde,
                kcal: kcal,
                proteinaG: proteinaG,
                carboidratoG: carboidratoG,
                gorduraG: gorduraG,
                toleranciaPct: toleranciaPct,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MetasTable, MetaSalva>(table),
                  BaseReferences<_$Banco, $MetasTable, MetaSalva>(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MetasTableProcessedTableManager =
    ProcessedTableManager<
      _$Banco,
      $MetasTable,
      MetaSalva,
      $$MetasTableFilterComposer,
      $$MetasTableOrderingComposer,
      $$MetasTableAnnotationComposer,
      $$MetasTableCreateCompanionBuilder,
      $$MetasTableUpdateCompanionBuilder,
      (MetaSalva, BaseReferences<_$Banco, $MetasTable, MetaSalva>),
      MetaSalva,
      PrefetchHooks Function()
    >;
typedef $$RefeicoesTableCreateCompanionBuilder = RefeicoesCompanion Function({
  required String id,
  required DateTime criadoEm,
  required DateTime atualizadoEm,
  Value<DateTime?> excluidoEm,
  Value<int> versao,
  required String tipo,
  required DateTime instante,
  required String dataLocal,
  required String fuso,
  Value<String?> observacao,
  Value<int> rowid,
});
typedef $$RefeicoesTableUpdateCompanionBuilder = RefeicoesCompanion Function({
  Value<String> id,
  Value<DateTime> criadoEm,
  Value<DateTime> atualizadoEm,
  Value<DateTime?> excluidoEm,
  Value<int> versao,
  Value<String> tipo,
  Value<DateTime> instante,
  Value<String> dataLocal,
  Value<String> fuso,
  Value<String?> observacao,
  Value<int> rowid,
});

final class $$RefeicoesTableReferences
    extends BaseReferences<_$Banco, $RefeicoesTable, Refeicao> {
  $$RefeicoesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$RegistrosAlimentoTable, List<RegistroAlimento>>
  _registrosAlimentoRefsTable(_$Banco db) => MultiTypedResultKey.fromTable(
    db.registrosAlimento,
    aliasName: 'refeicoes__id__registros_alimento__refeicao_id',
  );

  $$RegistrosAlimentoTableProcessedTableManager get registrosAlimentoRefs {
    final manager = $$RegistrosAlimentoTableTableManager(
      $_db,
      $_db.registrosAlimento,
    ).filter((f) => f.refeicaoId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _registrosAlimentoRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$RefeicoesTableFilterComposer
    extends Composer<_$Banco, $RefeicoesTable> {
  $$RefeicoesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get criadoEm => $composableBuilder(
    column: $table.criadoEm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get atualizadoEm => $composableBuilder(
    column: $table.atualizadoEm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get excluidoEm => $composableBuilder(
    column: $table.excluidoEm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get versao => $composableBuilder(
    column: $table.versao,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get instante => $composableBuilder(
    column: $table.instante,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dataLocal => $composableBuilder(
    column: $table.dataLocal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fuso => $composableBuilder(
    column: $table.fuso,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get observacao => $composableBuilder(
    column: $table.observacao,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> registrosAlimentoRefs(
    Expression<bool> Function($$RegistrosAlimentoTableFilterComposer f) f,
  ) {
    final $$RegistrosAlimentoTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.registrosAlimento,
      getReferencedColumn: (t) => t.refeicaoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RegistrosAlimentoTableFilterComposer(
            $db: $db,
            $table: $db.registrosAlimento,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RefeicoesTableOrderingComposer
    extends Composer<_$Banco, $RefeicoesTable> {
  $$RefeicoesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get criadoEm => $composableBuilder(
    column: $table.criadoEm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get atualizadoEm => $composableBuilder(
    column: $table.atualizadoEm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get excluidoEm => $composableBuilder(
    column: $table.excluidoEm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get versao => $composableBuilder(
    column: $table.versao,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get instante => $composableBuilder(
    column: $table.instante,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dataLocal => $composableBuilder(
    column: $table.dataLocal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fuso => $composableBuilder(
    column: $table.fuso,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get observacao => $composableBuilder(
    column: $table.observacao,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RefeicoesTableAnnotationComposer
    extends Composer<_$Banco, $RefeicoesTable> {
  $$RefeicoesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get criadoEm =>
      $composableBuilder(column: $table.criadoEm, builder: (column) => column);

  GeneratedColumn<DateTime> get atualizadoEm => $composableBuilder(
    column: $table.atualizadoEm,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get excluidoEm => $composableBuilder(
    column: $table.excluidoEm,
    builder: (column) => column,
  );

  GeneratedColumn<int> get versao =>
      $composableBuilder(column: $table.versao, builder: (column) => column);

  GeneratedColumn<String> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => column);

  GeneratedColumn<DateTime> get instante =>
      $composableBuilder(column: $table.instante, builder: (column) => column);

  GeneratedColumn<String> get dataLocal =>
      $composableBuilder(column: $table.dataLocal, builder: (column) => column);

  GeneratedColumn<String> get fuso =>
      $composableBuilder(column: $table.fuso, builder: (column) => column);

  GeneratedColumn<String> get observacao => $composableBuilder(
    column: $table.observacao,
    builder: (column) => column,
  );

  Expression<T> registrosAlimentoRefs<T extends Object>(
    Expression<T> Function($$RegistrosAlimentoTableAnnotationComposer a) f,
  ) {
    final $$RegistrosAlimentoTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.registrosAlimento,
          getReferencedColumn: (t) => t.refeicaoId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$RegistrosAlimentoTableAnnotationComposer(
                $db: $db,
                $table: $db.registrosAlimento,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$RefeicoesTableTableManager
    extends
        RootTableManager<
          _$Banco,
          $RefeicoesTable,
          Refeicao,
          $$RefeicoesTableFilterComposer,
          $$RefeicoesTableOrderingComposer,
          $$RefeicoesTableAnnotationComposer,
          $$RefeicoesTableCreateCompanionBuilder,
          $$RefeicoesTableUpdateCompanionBuilder,
          (Refeicao, $$RefeicoesTableReferences),
          Refeicao,
          PrefetchHooks Function({bool registrosAlimentoRefs})
        > {
  $$RefeicoesTableTableManager(_$Banco db, $RefeicoesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RefeicoesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RefeicoesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RefeicoesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> criadoEm = const Value.absent(),
                Value<DateTime> atualizadoEm = const Value.absent(),
                Value<DateTime?> excluidoEm = const Value.absent(),
                Value<int> versao = const Value.absent(),
                Value<String> tipo = const Value.absent(),
                Value<DateTime> instante = const Value.absent(),
                Value<String> dataLocal = const Value.absent(),
                Value<String> fuso = const Value.absent(),
                Value<String?> observacao = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RefeicoesCompanion(
                id: id,
                criadoEm: criadoEm,
                atualizadoEm: atualizadoEm,
                excluidoEm: excluidoEm,
                versao: versao,
                tipo: tipo,
                instante: instante,
                dataLocal: dataLocal,
                fuso: fuso,
                observacao: observacao,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime criadoEm,
                required DateTime atualizadoEm,
                Value<DateTime?> excluidoEm = const Value.absent(),
                Value<int> versao = const Value.absent(),
                required String tipo,
                required DateTime instante,
                required String dataLocal,
                required String fuso,
                Value<String?> observacao = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RefeicoesCompanion.insert(
                id: id,
                criadoEm: criadoEm,
                atualizadoEm: atualizadoEm,
                excluidoEm: excluidoEm,
                versao: versao,
                tipo: tipo,
                instante: instante,
                dataLocal: dataLocal,
                fuso: fuso,
                observacao: observacao,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RefeicoesTable, Refeicao>(table),
                  $$RefeicoesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({registrosAlimentoRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (registrosAlimentoRefs) db.registrosAlimento,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (registrosAlimentoRefs)
                    await $_getPrefetchedDataByColumns<
                      Refeicao,
                      $RefeicoesTable,
                      RegistroAlimento,
                      $RegistrosAlimentoTable
                    >(
                      currentTable: table,
                      referencedTable: $$RefeicoesTableReferences
                          ._registrosAlimentoRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$RefeicoesTableReferences(
                            db,
                            table,
                            p0,
                          ).registrosAlimentoRefs,
                      currentColumn: 'id',
                      referencedColumn: 'refeicao_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$RefeicoesTableProcessedTableManager =
    ProcessedTableManager<
      _$Banco,
      $RefeicoesTable,
      Refeicao,
      $$RefeicoesTableFilterComposer,
      $$RefeicoesTableOrderingComposer,
      $$RefeicoesTableAnnotationComposer,
      $$RefeicoesTableCreateCompanionBuilder,
      $$RefeicoesTableUpdateCompanionBuilder,
      (Refeicao, $$RefeicoesTableReferences),
      Refeicao,
      PrefetchHooks Function({bool registrosAlimentoRefs})
    >;
typedef $$RegistrosAlimentoTableCreateCompanionBuilder =
    RegistrosAlimentoCompanion Function({
      required String id,
      required DateTime criadoEm,
      required DateTime atualizadoEm,
      Value<DateTime?> excluidoEm,
      Value<int> versao,
      required String refeicaoId,
      Value<String?> alimentoId,
      required String nome,
      required double quantidade,
      required String unidade,
      Value<String?> porcaoId,
      required double gramas,
      Value<double?> snapKcal,
      Value<double?> snapProteinaG,
      Value<double?> snapCarboidratoG,
      Value<double?> snapGorduraG,
      Value<bool> energiaEstimada,
      Value<int> rowid,
    });
typedef $$RegistrosAlimentoTableUpdateCompanionBuilder =
    RegistrosAlimentoCompanion Function({
      Value<String> id,
      Value<DateTime> criadoEm,
      Value<DateTime> atualizadoEm,
      Value<DateTime?> excluidoEm,
      Value<int> versao,
      Value<String> refeicaoId,
      Value<String?> alimentoId,
      Value<String> nome,
      Value<double> quantidade,
      Value<String> unidade,
      Value<String?> porcaoId,
      Value<double> gramas,
      Value<double?> snapKcal,
      Value<double?> snapProteinaG,
      Value<double?> snapCarboidratoG,
      Value<double?> snapGorduraG,
      Value<bool> energiaEstimada,
      Value<int> rowid,
    });

final class $$RegistrosAlimentoTableReferences
    extends BaseReferences<_$Banco, $RegistrosAlimentoTable, RegistroAlimento> {
  $$RegistrosAlimentoTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $RefeicoesTable _refeicaoIdTable(_$Banco db) => db.refeicoes
      .createAlias('registros_alimento__refeicao_id__refeicoes__id');

  $$RefeicoesTableProcessedTableManager get refeicaoId {
    final $_column = $_itemColumn<String>('refeicao_id')!;

    final manager = $$RefeicoesTableTableManager(
      $_db,
      $_db.refeicoes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_refeicaoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $AlimentosTable _alimentoIdTable(_$Banco db) => db.alimentos
      .createAlias('registros_alimento__alimento_id__alimentos__id');

  $$AlimentosTableProcessedTableManager? get alimentoId {
    final $_column = $_itemColumn<String>('alimento_id');
    if ($_column == null) return null;
    final manager = $$AlimentosTableTableManager(
      $_db,
      $_db.alimentos,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_alimentoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$RegistrosAlimentoTableFilterComposer
    extends Composer<_$Banco, $RegistrosAlimentoTable> {
  $$RegistrosAlimentoTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get criadoEm => $composableBuilder(
    column: $table.criadoEm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get atualizadoEm => $composableBuilder(
    column: $table.atualizadoEm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get excluidoEm => $composableBuilder(
    column: $table.excluidoEm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get versao => $composableBuilder(
    column: $table.versao,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get quantidade => $composableBuilder(
    column: $table.quantidade,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unidade => $composableBuilder(
    column: $table.unidade,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get porcaoId => $composableBuilder(
    column: $table.porcaoId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get gramas => $composableBuilder(
    column: $table.gramas,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get snapKcal => $composableBuilder(
    column: $table.snapKcal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get snapProteinaG => $composableBuilder(
    column: $table.snapProteinaG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get snapCarboidratoG => $composableBuilder(
    column: $table.snapCarboidratoG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get snapGorduraG => $composableBuilder(
    column: $table.snapGorduraG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get energiaEstimada => $composableBuilder(
    column: $table.energiaEstimada,
    builder: (column) => ColumnFilters(column),
  );

  $$RefeicoesTableFilterComposer get refeicaoId {
    final $$RefeicoesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.refeicaoId,
      referencedTable: $db.refeicoes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RefeicoesTableFilterComposer(
            $db: $db,
            $table: $db.refeicoes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AlimentosTableFilterComposer get alimentoId {
    final $$AlimentosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.alimentoId,
      referencedTable: $db.alimentos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AlimentosTableFilterComposer(
            $db: $db,
            $table: $db.alimentos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RegistrosAlimentoTableOrderingComposer
    extends Composer<_$Banco, $RegistrosAlimentoTable> {
  $$RegistrosAlimentoTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get criadoEm => $composableBuilder(
    column: $table.criadoEm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get atualizadoEm => $composableBuilder(
    column: $table.atualizadoEm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get excluidoEm => $composableBuilder(
    column: $table.excluidoEm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get versao => $composableBuilder(
    column: $table.versao,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get quantidade => $composableBuilder(
    column: $table.quantidade,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unidade => $composableBuilder(
    column: $table.unidade,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get porcaoId => $composableBuilder(
    column: $table.porcaoId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get gramas => $composableBuilder(
    column: $table.gramas,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get snapKcal => $composableBuilder(
    column: $table.snapKcal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get snapProteinaG => $composableBuilder(
    column: $table.snapProteinaG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get snapCarboidratoG => $composableBuilder(
    column: $table.snapCarboidratoG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get snapGorduraG => $composableBuilder(
    column: $table.snapGorduraG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get energiaEstimada => $composableBuilder(
    column: $table.energiaEstimada,
    builder: (column) => ColumnOrderings(column),
  );

  $$RefeicoesTableOrderingComposer get refeicaoId {
    final $$RefeicoesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.refeicaoId,
      referencedTable: $db.refeicoes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RefeicoesTableOrderingComposer(
            $db: $db,
            $table: $db.refeicoes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AlimentosTableOrderingComposer get alimentoId {
    final $$AlimentosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.alimentoId,
      referencedTable: $db.alimentos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AlimentosTableOrderingComposer(
            $db: $db,
            $table: $db.alimentos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RegistrosAlimentoTableAnnotationComposer
    extends Composer<_$Banco, $RegistrosAlimentoTable> {
  $$RegistrosAlimentoTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get criadoEm =>
      $composableBuilder(column: $table.criadoEm, builder: (column) => column);

  GeneratedColumn<DateTime> get atualizadoEm => $composableBuilder(
    column: $table.atualizadoEm,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get excluidoEm => $composableBuilder(
    column: $table.excluidoEm,
    builder: (column) => column,
  );

  GeneratedColumn<int> get versao =>
      $composableBuilder(column: $table.versao, builder: (column) => column);

  GeneratedColumn<String> get nome =>
      $composableBuilder(column: $table.nome, builder: (column) => column);

  GeneratedColumn<double> get quantidade => $composableBuilder(
    column: $table.quantidade,
    builder: (column) => column,
  );

  GeneratedColumn<String> get unidade =>
      $composableBuilder(column: $table.unidade, builder: (column) => column);

  GeneratedColumn<String> get porcaoId =>
      $composableBuilder(column: $table.porcaoId, builder: (column) => column);

  GeneratedColumn<double> get gramas =>
      $composableBuilder(column: $table.gramas, builder: (column) => column);

  GeneratedColumn<double> get snapKcal =>
      $composableBuilder(column: $table.snapKcal, builder: (column) => column);

  GeneratedColumn<double> get snapProteinaG => $composableBuilder(
    column: $table.snapProteinaG,
    builder: (column) => column,
  );

  GeneratedColumn<double> get snapCarboidratoG => $composableBuilder(
    column: $table.snapCarboidratoG,
    builder: (column) => column,
  );

  GeneratedColumn<double> get snapGorduraG => $composableBuilder(
    column: $table.snapGorduraG,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get energiaEstimada => $composableBuilder(
    column: $table.energiaEstimada,
    builder: (column) => column,
  );

  $$RefeicoesTableAnnotationComposer get refeicaoId {
    final $$RefeicoesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.refeicaoId,
      referencedTable: $db.refeicoes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RefeicoesTableAnnotationComposer(
            $db: $db,
            $table: $db.refeicoes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AlimentosTableAnnotationComposer get alimentoId {
    final $$AlimentosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.alimentoId,
      referencedTable: $db.alimentos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AlimentosTableAnnotationComposer(
            $db: $db,
            $table: $db.alimentos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RegistrosAlimentoTableTableManager
    extends
        RootTableManager<
          _$Banco,
          $RegistrosAlimentoTable,
          RegistroAlimento,
          $$RegistrosAlimentoTableFilterComposer,
          $$RegistrosAlimentoTableOrderingComposer,
          $$RegistrosAlimentoTableAnnotationComposer,
          $$RegistrosAlimentoTableCreateCompanionBuilder,
          $$RegistrosAlimentoTableUpdateCompanionBuilder,
          (RegistroAlimento, $$RegistrosAlimentoTableReferences),
          RegistroAlimento,
          PrefetchHooks Function({bool refeicaoId, bool alimentoId})
        > {
  $$RegistrosAlimentoTableTableManager(
    _$Banco db,
    $RegistrosAlimentoTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RegistrosAlimentoTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RegistrosAlimentoTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RegistrosAlimentoTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> criadoEm = const Value.absent(),
                Value<DateTime> atualizadoEm = const Value.absent(),
                Value<DateTime?> excluidoEm = const Value.absent(),
                Value<int> versao = const Value.absent(),
                Value<String> refeicaoId = const Value.absent(),
                Value<String?> alimentoId = const Value.absent(),
                Value<String> nome = const Value.absent(),
                Value<double> quantidade = const Value.absent(),
                Value<String> unidade = const Value.absent(),
                Value<String?> porcaoId = const Value.absent(),
                Value<double> gramas = const Value.absent(),
                Value<double?> snapKcal = const Value.absent(),
                Value<double?> snapProteinaG = const Value.absent(),
                Value<double?> snapCarboidratoG = const Value.absent(),
                Value<double?> snapGorduraG = const Value.absent(),
                Value<bool> energiaEstimada = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RegistrosAlimentoCompanion(
                id: id,
                criadoEm: criadoEm,
                atualizadoEm: atualizadoEm,
                excluidoEm: excluidoEm,
                versao: versao,
                refeicaoId: refeicaoId,
                alimentoId: alimentoId,
                nome: nome,
                quantidade: quantidade,
                unidade: unidade,
                porcaoId: porcaoId,
                gramas: gramas,
                snapKcal: snapKcal,
                snapProteinaG: snapProteinaG,
                snapCarboidratoG: snapCarboidratoG,
                snapGorduraG: snapGorduraG,
                energiaEstimada: energiaEstimada,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime criadoEm,
                required DateTime atualizadoEm,
                Value<DateTime?> excluidoEm = const Value.absent(),
                Value<int> versao = const Value.absent(),
                required String refeicaoId,
                Value<String?> alimentoId = const Value.absent(),
                required String nome,
                required double quantidade,
                required String unidade,
                Value<String?> porcaoId = const Value.absent(),
                required double gramas,
                Value<double?> snapKcal = const Value.absent(),
                Value<double?> snapProteinaG = const Value.absent(),
                Value<double?> snapCarboidratoG = const Value.absent(),
                Value<double?> snapGorduraG = const Value.absent(),
                Value<bool> energiaEstimada = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RegistrosAlimentoCompanion.insert(
                id: id,
                criadoEm: criadoEm,
                atualizadoEm: atualizadoEm,
                excluidoEm: excluidoEm,
                versao: versao,
                refeicaoId: refeicaoId,
                alimentoId: alimentoId,
                nome: nome,
                quantidade: quantidade,
                unidade: unidade,
                porcaoId: porcaoId,
                gramas: gramas,
                snapKcal: snapKcal,
                snapProteinaG: snapProteinaG,
                snapCarboidratoG: snapCarboidratoG,
                snapGorduraG: snapGorduraG,
                energiaEstimada: energiaEstimada,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RegistrosAlimentoTable, RegistroAlimento>(table),
                  $$RegistrosAlimentoTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({refeicaoId = false, alimentoId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (refeicaoId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.refeicaoId,
                        referencedTable: $$RegistrosAlimentoTableReferences
                            ._refeicaoIdTable(db),
                        referencedColumn: $$RegistrosAlimentoTableReferences
                            ._refeicaoIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (alimentoId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.alimentoId,
                        referencedTable: $$RegistrosAlimentoTableReferences
                            ._alimentoIdTable(db),
                        referencedColumn: $$RegistrosAlimentoTableReferences
                            ._alimentoIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$RegistrosAlimentoTableProcessedTableManager =
    ProcessedTableManager<
      _$Banco,
      $RegistrosAlimentoTable,
      RegistroAlimento,
      $$RegistrosAlimentoTableFilterComposer,
      $$RegistrosAlimentoTableOrderingComposer,
      $$RegistrosAlimentoTableAnnotationComposer,
      $$RegistrosAlimentoTableCreateCompanionBuilder,
      $$RegistrosAlimentoTableUpdateCompanionBuilder,
      (RegistroAlimento, $$RegistrosAlimentoTableReferences),
      RegistroAlimento,
      PrefetchHooks Function({bool refeicaoId, bool alimentoId})
    >;

class $BancoManager {
  final _$Banco _db;
  $BancoManager(this._db);
  $$MedidasTableTableManager get medidas =>
      $$MedidasTableTableManager(_db, _db.medidas);
  $$VinculosHcTableTableManager get vinculosHc =>
      $$VinculosHcTableTableManager(_db, _db.vinculosHc);
  $$AppMetaTableTableManager get appMeta =>
      $$AppMetaTableTableManager(_db, _db.appMeta);
  $$AlimentosTableTableManager get alimentos =>
      $$AlimentosTableTableManager(_db, _db.alimentos);
  $$PorcoesTableTableManager get porcoes =>
      $$PorcoesTableTableManager(_db, _db.porcoes);
  $$MetasTableTableManager get metas =>
      $$MetasTableTableManager(_db, _db.metas);
  $$RefeicoesTableTableManager get refeicoes =>
      $$RefeicoesTableTableManager(_db, _db.refeicoes);
  $$RegistrosAlimentoTableTableManager get registrosAlimento =>
      $$RegistrosAlimentoTableTableManager(_db, _db.registrosAlimento);
}
