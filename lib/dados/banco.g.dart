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

abstract class _$Banco extends GeneratedDatabase {
  _$Banco(QueryExecutor e) : super(e);
  $BancoManager get managers => $BancoManager(this);
  late final $MedidasTable medidas = $MedidasTable(this);
  late final $VinculosHcTable vinculosHc = $VinculosHcTable(this);
  late final $AppMetaTable appMeta = $AppMetaTable(this);
  late final Index vinculoHcId = Index(
    'vinculo_hc_id',
    'CREATE UNIQUE INDEX vinculo_hc_id ON vinculos_hc (hc_id)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    medidas,
    vinculosHc,
    appMeta,
    vinculoHcId,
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

class $BancoManager {
  final _$Banco _db;
  $BancoManager(this._db);
  $$MedidasTableTableManager get medidas =>
      $$MedidasTableTableManager(_db, _db.medidas);
  $$VinculosHcTableTableManager get vinculosHc =>
      $$VinculosHcTableTableManager(_db, _db.vinculosHc);
  $$AppMetaTableTableManager get appMeta =>
      $$AppMetaTableTableManager(_db, _db.appMeta);
}
