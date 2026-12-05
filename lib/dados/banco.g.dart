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
  static const VerificationMeta _nomeCurtoMeta = const VerificationMeta(
    'nomeCurto',
  );
  @override
  late final GeneratedColumn<String> nomeCurto = GeneratedColumn<String>(
    'nome_curto',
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
    nomeCurto,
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
    if (data.containsKey('nome_curto')) {
      context.handle(
        _nomeCurtoMeta,
        nomeCurto.isAcceptableOrUnknown(data['nome_curto']!, _nomeCurtoMeta),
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
      nomeCurto: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nome_curto'],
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
  final String? nomeCurto;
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
    this.nomeCurto,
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
    if (!nullToAbsent || nomeCurto != null) {
      map['nome_curto'] = Variable<String>(nomeCurto);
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
      nomeCurto: nomeCurto == null && nullToAbsent
          ? const Value.absent()
          : Value(nomeCurto),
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
      nomeCurto: serializer.fromJson<String?>(json['nomeCurto']),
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
      'nomeCurto': serializer.toJson<String?>(nomeCurto),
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
    Value<String?> nomeCurto = const Value.absent(),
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
    nomeCurto: nomeCurto.present ? nomeCurto.value : this.nomeCurto,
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
      nomeCurto: data.nomeCurto.present ? data.nomeCurto.value : this.nomeCurto,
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
          ..write('termosBusca: $termosBusca, ')
          ..write('nomeCurto: $nomeCurto')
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
    nomeCurto,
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
          other.termosBusca == this.termosBusca &&
          other.nomeCurto == this.nomeCurto);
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
  final Value<String?> nomeCurto;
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
    this.nomeCurto = const Value.absent(),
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
    this.nomeCurto = const Value.absent(),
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
    Expression<String>? nomeCurto,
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
      if (nomeCurto != null) 'nome_curto': nomeCurto,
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
    Value<String?>? nomeCurto,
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
      nomeCurto: nomeCurto ?? this.nomeCurto,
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
    if (nomeCurto.present) {
      map['nome_curto'] = Variable<String>(nomeCurto.value);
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
          ..write('nomeCurto: $nomeCurto, ')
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

class $ExerciciosTable extends Exercicios
    with TableInfo<$ExerciciosTable, Exercicio> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExerciciosTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nomeOriginalMeta = const VerificationMeta(
    'nomeOriginal',
  );
  @override
  late final GeneratedColumn<String> nomeOriginal = GeneratedColumn<String>(
    'nome_original',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
  static const VerificationMeta _equipamentoMeta = const VerificationMeta(
    'equipamento',
  );
  @override
  late final GeneratedColumn<String> equipamento = GeneratedColumn<String>(
    'equipamento',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _musculosPrimariosMeta = const VerificationMeta(
    'musculosPrimarios',
  );
  @override
  late final GeneratedColumn<String> musculosPrimarios =
      GeneratedColumn<String>(
        'musculos_primarios',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant(''),
      );
  static const VerificationMeta _musculosSecundariosMeta =
      const VerificationMeta('musculosSecundarios');
  @override
  late final GeneratedColumn<String> musculosSecundarios =
      GeneratedColumn<String>(
        'musculos_secundarios',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant(''),
      );
  static const VerificationMeta _instrucoesMeta = const VerificationMeta(
    'instrucoes',
  );
  @override
  late final GeneratedColumn<String> instrucoes = GeneratedColumn<String>(
    'instrucoes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ocultoMeta = const VerificationMeta('oculto');
  @override
  late final GeneratedColumn<bool> oculto = GeneratedColumn<bool>(
    'oculto',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("oculto" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _descansoSMeta = const VerificationMeta(
    'descansoS',
  );
  @override
  late final GeneratedColumn<int> descansoS = GeneratedColumn<int>(
    'descanso_s',
    aliasedName,
    true,
    type: DriftSqlType.int,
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
    nomeOriginal,
    tipo,
    equipamento,
    musculosPrimarios,
    musculosSecundarios,
    instrucoes,
    oculto,
    descansoS,
    termosBusca,
    versaoCatalogo,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'exercicios';
  @override
  VerificationContext validateIntegrity(
    Insertable<Exercicio> instance, {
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
    if (data.containsKey('nome_original')) {
      context.handle(
        _nomeOriginalMeta,
        nomeOriginal.isAcceptableOrUnknown(
          data['nome_original']!,
          _nomeOriginalMeta,
        ),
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
    if (data.containsKey('equipamento')) {
      context.handle(
        _equipamentoMeta,
        equipamento.isAcceptableOrUnknown(
          data['equipamento']!,
          _equipamentoMeta,
        ),
      );
    }
    if (data.containsKey('musculos_primarios')) {
      context.handle(
        _musculosPrimariosMeta,
        musculosPrimarios.isAcceptableOrUnknown(
          data['musculos_primarios']!,
          _musculosPrimariosMeta,
        ),
      );
    }
    if (data.containsKey('musculos_secundarios')) {
      context.handle(
        _musculosSecundariosMeta,
        musculosSecundarios.isAcceptableOrUnknown(
          data['musculos_secundarios']!,
          _musculosSecundariosMeta,
        ),
      );
    }
    if (data.containsKey('instrucoes')) {
      context.handle(
        _instrucoesMeta,
        instrucoes.isAcceptableOrUnknown(data['instrucoes']!, _instrucoesMeta),
      );
    }
    if (data.containsKey('oculto')) {
      context.handle(
        _ocultoMeta,
        oculto.isAcceptableOrUnknown(data['oculto']!, _ocultoMeta),
      );
    }
    if (data.containsKey('descanso_s')) {
      context.handle(
        _descansoSMeta,
        descansoS.isAcceptableOrUnknown(data['descanso_s']!, _descansoSMeta),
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
    if (data.containsKey('versao_catalogo')) {
      context.handle(
        _versaoCatalogoMeta,
        versaoCatalogo.isAcceptableOrUnknown(
          data['versao_catalogo']!,
          _versaoCatalogoMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Exercicio map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Exercicio(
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
      nomeOriginal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nome_original'],
      ),
      tipo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tipo'],
      )!,
      equipamento: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}equipamento'],
      ),
      musculosPrimarios: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}musculos_primarios'],
      )!,
      musculosSecundarios: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}musculos_secundarios'],
      )!,
      instrucoes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}instrucoes'],
      ),
      oculto: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}oculto'],
      )!,
      descansoS: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}descanso_s'],
      ),
      termosBusca: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}termos_busca'],
      ),
      versaoCatalogo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}versao_catalogo'],
      ),
    );
  }

  @override
  $ExerciciosTable createAlias(String alias) {
    return $ExerciciosTable(attachedDatabase, alias);
  }
}

class Exercicio extends DataClass implements Insertable<Exercicio> {
  final String id;
  final DateTime criadoEm;
  final DateTime atualizadoEm;
  final DateTime? excluidoEm;
  final int versao;
  final String origem;
  final String? origemId;
  final String nome;
  final String? nomeOriginal;
  final String tipo;
  final String? equipamento;
  final String musculosPrimarios;
  final String musculosSecundarios;
  final String? instrucoes;
  final bool oculto;
  final int? descansoS;
  final String? termosBusca;
  final String? versaoCatalogo;
  const Exercicio({
    required this.id,
    required this.criadoEm,
    required this.atualizadoEm,
    this.excluidoEm,
    required this.versao,
    required this.origem,
    this.origemId,
    required this.nome,
    this.nomeOriginal,
    required this.tipo,
    this.equipamento,
    required this.musculosPrimarios,
    required this.musculosSecundarios,
    this.instrucoes,
    required this.oculto,
    this.descansoS,
    this.termosBusca,
    this.versaoCatalogo,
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
    if (!nullToAbsent || nomeOriginal != null) {
      map['nome_original'] = Variable<String>(nomeOriginal);
    }
    map['tipo'] = Variable<String>(tipo);
    if (!nullToAbsent || equipamento != null) {
      map['equipamento'] = Variable<String>(equipamento);
    }
    map['musculos_primarios'] = Variable<String>(musculosPrimarios);
    map['musculos_secundarios'] = Variable<String>(musculosSecundarios);
    if (!nullToAbsent || instrucoes != null) {
      map['instrucoes'] = Variable<String>(instrucoes);
    }
    map['oculto'] = Variable<bool>(oculto);
    if (!nullToAbsent || descansoS != null) {
      map['descanso_s'] = Variable<int>(descansoS);
    }
    if (!nullToAbsent || termosBusca != null) {
      map['termos_busca'] = Variable<String>(termosBusca);
    }
    if (!nullToAbsent || versaoCatalogo != null) {
      map['versao_catalogo'] = Variable<String>(versaoCatalogo);
    }
    return map;
  }

  ExerciciosCompanion toCompanion(bool nullToAbsent) {
    return ExerciciosCompanion(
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
      nomeOriginal: nomeOriginal == null && nullToAbsent
          ? const Value.absent()
          : Value(nomeOriginal),
      tipo: Value(tipo),
      equipamento: equipamento == null && nullToAbsent
          ? const Value.absent()
          : Value(equipamento),
      musculosPrimarios: Value(musculosPrimarios),
      musculosSecundarios: Value(musculosSecundarios),
      instrucoes: instrucoes == null && nullToAbsent
          ? const Value.absent()
          : Value(instrucoes),
      oculto: Value(oculto),
      descansoS: descansoS == null && nullToAbsent
          ? const Value.absent()
          : Value(descansoS),
      termosBusca: termosBusca == null && nullToAbsent
          ? const Value.absent()
          : Value(termosBusca),
      versaoCatalogo: versaoCatalogo == null && nullToAbsent
          ? const Value.absent()
          : Value(versaoCatalogo),
    );
  }

  factory Exercicio.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Exercicio(
      id: serializer.fromJson<String>(json['id']),
      criadoEm: serializer.fromJson<DateTime>(json['criadoEm']),
      atualizadoEm: serializer.fromJson<DateTime>(json['atualizadoEm']),
      excluidoEm: serializer.fromJson<DateTime?>(json['excluidoEm']),
      versao: serializer.fromJson<int>(json['versao']),
      origem: serializer.fromJson<String>(json['origem']),
      origemId: serializer.fromJson<String?>(json['origemId']),
      nome: serializer.fromJson<String>(json['nome']),
      nomeOriginal: serializer.fromJson<String?>(json['nomeOriginal']),
      tipo: serializer.fromJson<String>(json['tipo']),
      equipamento: serializer.fromJson<String?>(json['equipamento']),
      musculosPrimarios: serializer.fromJson<String>(json['musculosPrimarios']),
      musculosSecundarios: serializer.fromJson<String>(
        json['musculosSecundarios'],
      ),
      instrucoes: serializer.fromJson<String?>(json['instrucoes']),
      oculto: serializer.fromJson<bool>(json['oculto']),
      descansoS: serializer.fromJson<int?>(json['descansoS']),
      termosBusca: serializer.fromJson<String?>(json['termosBusca']),
      versaoCatalogo: serializer.fromJson<String?>(json['versaoCatalogo']),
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
      'nomeOriginal': serializer.toJson<String?>(nomeOriginal),
      'tipo': serializer.toJson<String>(tipo),
      'equipamento': serializer.toJson<String?>(equipamento),
      'musculosPrimarios': serializer.toJson<String>(musculosPrimarios),
      'musculosSecundarios': serializer.toJson<String>(musculosSecundarios),
      'instrucoes': serializer.toJson<String?>(instrucoes),
      'oculto': serializer.toJson<bool>(oculto),
      'descansoS': serializer.toJson<int?>(descansoS),
      'termosBusca': serializer.toJson<String?>(termosBusca),
      'versaoCatalogo': serializer.toJson<String?>(versaoCatalogo),
    };
  }

  Exercicio copyWith({
    String? id,
    DateTime? criadoEm,
    DateTime? atualizadoEm,
    Value<DateTime?> excluidoEm = const Value.absent(),
    int? versao,
    String? origem,
    Value<String?> origemId = const Value.absent(),
    String? nome,
    Value<String?> nomeOriginal = const Value.absent(),
    String? tipo,
    Value<String?> equipamento = const Value.absent(),
    String? musculosPrimarios,
    String? musculosSecundarios,
    Value<String?> instrucoes = const Value.absent(),
    bool? oculto,
    Value<int?> descansoS = const Value.absent(),
    Value<String?> termosBusca = const Value.absent(),
    Value<String?> versaoCatalogo = const Value.absent(),
  }) => Exercicio(
    id: id ?? this.id,
    criadoEm: criadoEm ?? this.criadoEm,
    atualizadoEm: atualizadoEm ?? this.atualizadoEm,
    excluidoEm: excluidoEm.present ? excluidoEm.value : this.excluidoEm,
    versao: versao ?? this.versao,
    origem: origem ?? this.origem,
    origemId: origemId.present ? origemId.value : this.origemId,
    nome: nome ?? this.nome,
    nomeOriginal: nomeOriginal.present ? nomeOriginal.value : this.nomeOriginal,
    tipo: tipo ?? this.tipo,
    equipamento: equipamento.present ? equipamento.value : this.equipamento,
    musculosPrimarios: musculosPrimarios ?? this.musculosPrimarios,
    musculosSecundarios: musculosSecundarios ?? this.musculosSecundarios,
    instrucoes: instrucoes.present ? instrucoes.value : this.instrucoes,
    oculto: oculto ?? this.oculto,
    descansoS: descansoS.present ? descansoS.value : this.descansoS,
    termosBusca: termosBusca.present ? termosBusca.value : this.termosBusca,
    versaoCatalogo: versaoCatalogo.present
        ? versaoCatalogo.value
        : this.versaoCatalogo,
  );
  Exercicio copyWithCompanion(ExerciciosCompanion data) {
    return Exercicio(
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
      nomeOriginal: data.nomeOriginal.present
          ? data.nomeOriginal.value
          : this.nomeOriginal,
      tipo: data.tipo.present ? data.tipo.value : this.tipo,
      equipamento: data.equipamento.present
          ? data.equipamento.value
          : this.equipamento,
      musculosPrimarios: data.musculosPrimarios.present
          ? data.musculosPrimarios.value
          : this.musculosPrimarios,
      musculosSecundarios: data.musculosSecundarios.present
          ? data.musculosSecundarios.value
          : this.musculosSecundarios,
      instrucoes: data.instrucoes.present
          ? data.instrucoes.value
          : this.instrucoes,
      oculto: data.oculto.present ? data.oculto.value : this.oculto,
      descansoS: data.descansoS.present ? data.descansoS.value : this.descansoS,
      termosBusca: data.termosBusca.present
          ? data.termosBusca.value
          : this.termosBusca,
      versaoCatalogo: data.versaoCatalogo.present
          ? data.versaoCatalogo.value
          : this.versaoCatalogo,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Exercicio(')
          ..write('id: $id, ')
          ..write('criadoEm: $criadoEm, ')
          ..write('atualizadoEm: $atualizadoEm, ')
          ..write('excluidoEm: $excluidoEm, ')
          ..write('versao: $versao, ')
          ..write('origem: $origem, ')
          ..write('origemId: $origemId, ')
          ..write('nome: $nome, ')
          ..write('nomeOriginal: $nomeOriginal, ')
          ..write('tipo: $tipo, ')
          ..write('equipamento: $equipamento, ')
          ..write('musculosPrimarios: $musculosPrimarios, ')
          ..write('musculosSecundarios: $musculosSecundarios, ')
          ..write('instrucoes: $instrucoes, ')
          ..write('oculto: $oculto, ')
          ..write('descansoS: $descansoS, ')
          ..write('termosBusca: $termosBusca, ')
          ..write('versaoCatalogo: $versaoCatalogo')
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
    origem,
    origemId,
    nome,
    nomeOriginal,
    tipo,
    equipamento,
    musculosPrimarios,
    musculosSecundarios,
    instrucoes,
    oculto,
    descansoS,
    termosBusca,
    versaoCatalogo,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Exercicio &&
          other.id == this.id &&
          other.criadoEm == this.criadoEm &&
          other.atualizadoEm == this.atualizadoEm &&
          other.excluidoEm == this.excluidoEm &&
          other.versao == this.versao &&
          other.origem == this.origem &&
          other.origemId == this.origemId &&
          other.nome == this.nome &&
          other.nomeOriginal == this.nomeOriginal &&
          other.tipo == this.tipo &&
          other.equipamento == this.equipamento &&
          other.musculosPrimarios == this.musculosPrimarios &&
          other.musculosSecundarios == this.musculosSecundarios &&
          other.instrucoes == this.instrucoes &&
          other.oculto == this.oculto &&
          other.descansoS == this.descansoS &&
          other.termosBusca == this.termosBusca &&
          other.versaoCatalogo == this.versaoCatalogo);
}

class ExerciciosCompanion extends UpdateCompanion<Exercicio> {
  final Value<String> id;
  final Value<DateTime> criadoEm;
  final Value<DateTime> atualizadoEm;
  final Value<DateTime?> excluidoEm;
  final Value<int> versao;
  final Value<String> origem;
  final Value<String?> origemId;
  final Value<String> nome;
  final Value<String?> nomeOriginal;
  final Value<String> tipo;
  final Value<String?> equipamento;
  final Value<String> musculosPrimarios;
  final Value<String> musculosSecundarios;
  final Value<String?> instrucoes;
  final Value<bool> oculto;
  final Value<int?> descansoS;
  final Value<String?> termosBusca;
  final Value<String?> versaoCatalogo;
  final Value<int> rowid;
  const ExerciciosCompanion({
    this.id = const Value.absent(),
    this.criadoEm = const Value.absent(),
    this.atualizadoEm = const Value.absent(),
    this.excluidoEm = const Value.absent(),
    this.versao = const Value.absent(),
    this.origem = const Value.absent(),
    this.origemId = const Value.absent(),
    this.nome = const Value.absent(),
    this.nomeOriginal = const Value.absent(),
    this.tipo = const Value.absent(),
    this.equipamento = const Value.absent(),
    this.musculosPrimarios = const Value.absent(),
    this.musculosSecundarios = const Value.absent(),
    this.instrucoes = const Value.absent(),
    this.oculto = const Value.absent(),
    this.descansoS = const Value.absent(),
    this.termosBusca = const Value.absent(),
    this.versaoCatalogo = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExerciciosCompanion.insert({
    required String id,
    required DateTime criadoEm,
    required DateTime atualizadoEm,
    this.excluidoEm = const Value.absent(),
    this.versao = const Value.absent(),
    required String origem,
    this.origemId = const Value.absent(),
    required String nome,
    this.nomeOriginal = const Value.absent(),
    required String tipo,
    this.equipamento = const Value.absent(),
    this.musculosPrimarios = const Value.absent(),
    this.musculosSecundarios = const Value.absent(),
    this.instrucoes = const Value.absent(),
    this.oculto = const Value.absent(),
    this.descansoS = const Value.absent(),
    this.termosBusca = const Value.absent(),
    this.versaoCatalogo = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       criadoEm = Value(criadoEm),
       atualizadoEm = Value(atualizadoEm),
       origem = Value(origem),
       nome = Value(nome),
       tipo = Value(tipo);
  static Insertable<Exercicio> custom({
    Expression<String>? id,
    Expression<DateTime>? criadoEm,
    Expression<DateTime>? atualizadoEm,
    Expression<DateTime>? excluidoEm,
    Expression<int>? versao,
    Expression<String>? origem,
    Expression<String>? origemId,
    Expression<String>? nome,
    Expression<String>? nomeOriginal,
    Expression<String>? tipo,
    Expression<String>? equipamento,
    Expression<String>? musculosPrimarios,
    Expression<String>? musculosSecundarios,
    Expression<String>? instrucoes,
    Expression<bool>? oculto,
    Expression<int>? descansoS,
    Expression<String>? termosBusca,
    Expression<String>? versaoCatalogo,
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
      if (nomeOriginal != null) 'nome_original': nomeOriginal,
      if (tipo != null) 'tipo': tipo,
      if (equipamento != null) 'equipamento': equipamento,
      if (musculosPrimarios != null) 'musculos_primarios': musculosPrimarios,
      if (musculosSecundarios != null)
        'musculos_secundarios': musculosSecundarios,
      if (instrucoes != null) 'instrucoes': instrucoes,
      if (oculto != null) 'oculto': oculto,
      if (descansoS != null) 'descanso_s': descansoS,
      if (termosBusca != null) 'termos_busca': termosBusca,
      if (versaoCatalogo != null) 'versao_catalogo': versaoCatalogo,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExerciciosCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? criadoEm,
    Value<DateTime>? atualizadoEm,
    Value<DateTime?>? excluidoEm,
    Value<int>? versao,
    Value<String>? origem,
    Value<String?>? origemId,
    Value<String>? nome,
    Value<String?>? nomeOriginal,
    Value<String>? tipo,
    Value<String?>? equipamento,
    Value<String>? musculosPrimarios,
    Value<String>? musculosSecundarios,
    Value<String?>? instrucoes,
    Value<bool>? oculto,
    Value<int?>? descansoS,
    Value<String?>? termosBusca,
    Value<String?>? versaoCatalogo,
    Value<int>? rowid,
  }) {
    return ExerciciosCompanion(
      id: id ?? this.id,
      criadoEm: criadoEm ?? this.criadoEm,
      atualizadoEm: atualizadoEm ?? this.atualizadoEm,
      excluidoEm: excluidoEm ?? this.excluidoEm,
      versao: versao ?? this.versao,
      origem: origem ?? this.origem,
      origemId: origemId ?? this.origemId,
      nome: nome ?? this.nome,
      nomeOriginal: nomeOriginal ?? this.nomeOriginal,
      tipo: tipo ?? this.tipo,
      equipamento: equipamento ?? this.equipamento,
      musculosPrimarios: musculosPrimarios ?? this.musculosPrimarios,
      musculosSecundarios: musculosSecundarios ?? this.musculosSecundarios,
      instrucoes: instrucoes ?? this.instrucoes,
      oculto: oculto ?? this.oculto,
      descansoS: descansoS ?? this.descansoS,
      termosBusca: termosBusca ?? this.termosBusca,
      versaoCatalogo: versaoCatalogo ?? this.versaoCatalogo,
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
    if (nomeOriginal.present) {
      map['nome_original'] = Variable<String>(nomeOriginal.value);
    }
    if (tipo.present) {
      map['tipo'] = Variable<String>(tipo.value);
    }
    if (equipamento.present) {
      map['equipamento'] = Variable<String>(equipamento.value);
    }
    if (musculosPrimarios.present) {
      map['musculos_primarios'] = Variable<String>(musculosPrimarios.value);
    }
    if (musculosSecundarios.present) {
      map['musculos_secundarios'] = Variable<String>(musculosSecundarios.value);
    }
    if (instrucoes.present) {
      map['instrucoes'] = Variable<String>(instrucoes.value);
    }
    if (oculto.present) {
      map['oculto'] = Variable<bool>(oculto.value);
    }
    if (descansoS.present) {
      map['descanso_s'] = Variable<int>(descansoS.value);
    }
    if (termosBusca.present) {
      map['termos_busca'] = Variable<String>(termosBusca.value);
    }
    if (versaoCatalogo.present) {
      map['versao_catalogo'] = Variable<String>(versaoCatalogo.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExerciciosCompanion(')
          ..write('id: $id, ')
          ..write('criadoEm: $criadoEm, ')
          ..write('atualizadoEm: $atualizadoEm, ')
          ..write('excluidoEm: $excluidoEm, ')
          ..write('versao: $versao, ')
          ..write('origem: $origem, ')
          ..write('origemId: $origemId, ')
          ..write('nome: $nome, ')
          ..write('nomeOriginal: $nomeOriginal, ')
          ..write('tipo: $tipo, ')
          ..write('equipamento: $equipamento, ')
          ..write('musculosPrimarios: $musculosPrimarios, ')
          ..write('musculosSecundarios: $musculosSecundarios, ')
          ..write('instrucoes: $instrucoes, ')
          ..write('oculto: $oculto, ')
          ..write('descansoS: $descansoS, ')
          ..write('termosBusca: $termosBusca, ')
          ..write('versaoCatalogo: $versaoCatalogo, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ModelosTreinoTable extends ModelosTreino
    with TableInfo<$ModelosTreinoTable, ModeloTreino> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ModelosTreinoTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nomeMeta = const VerificationMeta('nome');
  @override
  late final GeneratedColumn<String> nome = GeneratedColumn<String>(
    'nome',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    criadoEm,
    atualizadoEm,
    excluidoEm,
    versao,
    nome,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'modelos_treino';
  @override
  VerificationContext validateIntegrity(
    Insertable<ModeloTreino> instance, {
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
    if (data.containsKey('nome')) {
      context.handle(
        _nomeMeta,
        nome.isAcceptableOrUnknown(data['nome']!, _nomeMeta),
      );
    } else if (isInserting) {
      context.missing(_nomeMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ModeloTreino map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ModeloTreino(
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
      nome: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nome'],
      )!,
    );
  }

  @override
  $ModelosTreinoTable createAlias(String alias) {
    return $ModelosTreinoTable(attachedDatabase, alias);
  }
}

class ModeloTreino extends DataClass implements Insertable<ModeloTreino> {
  final String id;
  final DateTime criadoEm;
  final DateTime atualizadoEm;
  final DateTime? excluidoEm;
  final int versao;
  final String nome;
  const ModeloTreino({
    required this.id,
    required this.criadoEm,
    required this.atualizadoEm,
    this.excluidoEm,
    required this.versao,
    required this.nome,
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
    map['nome'] = Variable<String>(nome);
    return map;
  }

  ModelosTreinoCompanion toCompanion(bool nullToAbsent) {
    return ModelosTreinoCompanion(
      id: Value(id),
      criadoEm: Value(criadoEm),
      atualizadoEm: Value(atualizadoEm),
      excluidoEm: excluidoEm == null && nullToAbsent
          ? const Value.absent()
          : Value(excluidoEm),
      versao: Value(versao),
      nome: Value(nome),
    );
  }

  factory ModeloTreino.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ModeloTreino(
      id: serializer.fromJson<String>(json['id']),
      criadoEm: serializer.fromJson<DateTime>(json['criadoEm']),
      atualizadoEm: serializer.fromJson<DateTime>(json['atualizadoEm']),
      excluidoEm: serializer.fromJson<DateTime?>(json['excluidoEm']),
      versao: serializer.fromJson<int>(json['versao']),
      nome: serializer.fromJson<String>(json['nome']),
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
      'nome': serializer.toJson<String>(nome),
    };
  }

  ModeloTreino copyWith({
    String? id,
    DateTime? criadoEm,
    DateTime? atualizadoEm,
    Value<DateTime?> excluidoEm = const Value.absent(),
    int? versao,
    String? nome,
  }) => ModeloTreino(
    id: id ?? this.id,
    criadoEm: criadoEm ?? this.criadoEm,
    atualizadoEm: atualizadoEm ?? this.atualizadoEm,
    excluidoEm: excluidoEm.present ? excluidoEm.value : this.excluidoEm,
    versao: versao ?? this.versao,
    nome: nome ?? this.nome,
  );
  ModeloTreino copyWithCompanion(ModelosTreinoCompanion data) {
    return ModeloTreino(
      id: data.id.present ? data.id.value : this.id,
      criadoEm: data.criadoEm.present ? data.criadoEm.value : this.criadoEm,
      atualizadoEm: data.atualizadoEm.present
          ? data.atualizadoEm.value
          : this.atualizadoEm,
      excluidoEm: data.excluidoEm.present
          ? data.excluidoEm.value
          : this.excluidoEm,
      versao: data.versao.present ? data.versao.value : this.versao,
      nome: data.nome.present ? data.nome.value : this.nome,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ModeloTreino(')
          ..write('id: $id, ')
          ..write('criadoEm: $criadoEm, ')
          ..write('atualizadoEm: $atualizadoEm, ')
          ..write('excluidoEm: $excluidoEm, ')
          ..write('versao: $versao, ')
          ..write('nome: $nome')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, criadoEm, atualizadoEm, excluidoEm, versao, nome);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ModeloTreino &&
          other.id == this.id &&
          other.criadoEm == this.criadoEm &&
          other.atualizadoEm == this.atualizadoEm &&
          other.excluidoEm == this.excluidoEm &&
          other.versao == this.versao &&
          other.nome == this.nome);
}

class ModelosTreinoCompanion extends UpdateCompanion<ModeloTreino> {
  final Value<String> id;
  final Value<DateTime> criadoEm;
  final Value<DateTime> atualizadoEm;
  final Value<DateTime?> excluidoEm;
  final Value<int> versao;
  final Value<String> nome;
  final Value<int> rowid;
  const ModelosTreinoCompanion({
    this.id = const Value.absent(),
    this.criadoEm = const Value.absent(),
    this.atualizadoEm = const Value.absent(),
    this.excluidoEm = const Value.absent(),
    this.versao = const Value.absent(),
    this.nome = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ModelosTreinoCompanion.insert({
    required String id,
    required DateTime criadoEm,
    required DateTime atualizadoEm,
    this.excluidoEm = const Value.absent(),
    this.versao = const Value.absent(),
    required String nome,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       criadoEm = Value(criadoEm),
       atualizadoEm = Value(atualizadoEm),
       nome = Value(nome);
  static Insertable<ModeloTreino> custom({
    Expression<String>? id,
    Expression<DateTime>? criadoEm,
    Expression<DateTime>? atualizadoEm,
    Expression<DateTime>? excluidoEm,
    Expression<int>? versao,
    Expression<String>? nome,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (criadoEm != null) 'criado_em': criadoEm,
      if (atualizadoEm != null) 'atualizado_em': atualizadoEm,
      if (excluidoEm != null) 'excluido_em': excluidoEm,
      if (versao != null) 'versao': versao,
      if (nome != null) 'nome': nome,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ModelosTreinoCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? criadoEm,
    Value<DateTime>? atualizadoEm,
    Value<DateTime?>? excluidoEm,
    Value<int>? versao,
    Value<String>? nome,
    Value<int>? rowid,
  }) {
    return ModelosTreinoCompanion(
      id: id ?? this.id,
      criadoEm: criadoEm ?? this.criadoEm,
      atualizadoEm: atualizadoEm ?? this.atualizadoEm,
      excluidoEm: excluidoEm ?? this.excluidoEm,
      versao: versao ?? this.versao,
      nome: nome ?? this.nome,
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
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ModelosTreinoCompanion(')
          ..write('id: $id, ')
          ..write('criadoEm: $criadoEm, ')
          ..write('atualizadoEm: $atualizadoEm, ')
          ..write('excluidoEm: $excluidoEm, ')
          ..write('versao: $versao, ')
          ..write('nome: $nome, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ItensModeloTable extends ItensModelo
    with TableInfo<$ItensModeloTable, ItemModelo> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ItensModeloTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _modeloIdMeta = const VerificationMeta(
    'modeloId',
  );
  @override
  late final GeneratedColumn<String> modeloId = GeneratedColumn<String>(
    'modelo_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES modelos_treino (id)',
    ),
  );
  static const VerificationMeta _exercicioIdMeta = const VerificationMeta(
    'exercicioId',
  );
  @override
  late final GeneratedColumn<String> exercicioId = GeneratedColumn<String>(
    'exercicio_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES exercicios (id)',
    ),
  );
  static const VerificationMeta _ordemMeta = const VerificationMeta('ordem');
  @override
  late final GeneratedColumn<int> ordem = GeneratedColumn<int>(
    'ordem',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seriesPlanejadasMeta = const VerificationMeta(
    'seriesPlanejadas',
  );
  @override
  late final GeneratedColumn<int> seriesPlanejadas = GeneratedColumn<int>(
    'series_planejadas',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(3),
  );
  static const VerificationMeta _repsAlvoMeta = const VerificationMeta(
    'repsAlvo',
  );
  @override
  late final GeneratedColumn<int> repsAlvo = GeneratedColumn<int>(
    'reps_alvo',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cargaAlvoMeta = const VerificationMeta(
    'cargaAlvo',
  );
  @override
  late final GeneratedColumn<double> cargaAlvo = GeneratedColumn<double>(
    'carga_alvo',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    criadoEm,
    atualizadoEm,
    excluidoEm,
    versao,
    modeloId,
    exercicioId,
    ordem,
    seriesPlanejadas,
    repsAlvo,
    cargaAlvo,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'itens_modelo';
  @override
  VerificationContext validateIntegrity(
    Insertable<ItemModelo> instance, {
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
    if (data.containsKey('modelo_id')) {
      context.handle(
        _modeloIdMeta,
        modeloId.isAcceptableOrUnknown(data['modelo_id']!, _modeloIdMeta),
      );
    } else if (isInserting) {
      context.missing(_modeloIdMeta);
    }
    if (data.containsKey('exercicio_id')) {
      context.handle(
        _exercicioIdMeta,
        exercicioId.isAcceptableOrUnknown(
          data['exercicio_id']!,
          _exercicioIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_exercicioIdMeta);
    }
    if (data.containsKey('ordem')) {
      context.handle(
        _ordemMeta,
        ordem.isAcceptableOrUnknown(data['ordem']!, _ordemMeta),
      );
    } else if (isInserting) {
      context.missing(_ordemMeta);
    }
    if (data.containsKey('series_planejadas')) {
      context.handle(
        _seriesPlanejadasMeta,
        seriesPlanejadas.isAcceptableOrUnknown(
          data['series_planejadas']!,
          _seriesPlanejadasMeta,
        ),
      );
    }
    if (data.containsKey('reps_alvo')) {
      context.handle(
        _repsAlvoMeta,
        repsAlvo.isAcceptableOrUnknown(data['reps_alvo']!, _repsAlvoMeta),
      );
    }
    if (data.containsKey('carga_alvo')) {
      context.handle(
        _cargaAlvoMeta,
        cargaAlvo.isAcceptableOrUnknown(data['carga_alvo']!, _cargaAlvoMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ItemModelo map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ItemModelo(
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
      modeloId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}modelo_id'],
      )!,
      exercicioId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exercicio_id'],
      )!,
      ordem: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ordem'],
      )!,
      seriesPlanejadas: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}series_planejadas'],
      )!,
      repsAlvo: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reps_alvo'],
      ),
      cargaAlvo: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}carga_alvo'],
      ),
    );
  }

  @override
  $ItensModeloTable createAlias(String alias) {
    return $ItensModeloTable(attachedDatabase, alias);
  }
}

class ItemModelo extends DataClass implements Insertable<ItemModelo> {
  final String id;
  final DateTime criadoEm;
  final DateTime atualizadoEm;
  final DateTime? excluidoEm;
  final int versao;
  final String modeloId;
  final String exercicioId;
  final int ordem;
  final int seriesPlanejadas;
  final int? repsAlvo;
  final double? cargaAlvo;
  const ItemModelo({
    required this.id,
    required this.criadoEm,
    required this.atualizadoEm,
    this.excluidoEm,
    required this.versao,
    required this.modeloId,
    required this.exercicioId,
    required this.ordem,
    required this.seriesPlanejadas,
    this.repsAlvo,
    this.cargaAlvo,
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
    map['modelo_id'] = Variable<String>(modeloId);
    map['exercicio_id'] = Variable<String>(exercicioId);
    map['ordem'] = Variable<int>(ordem);
    map['series_planejadas'] = Variable<int>(seriesPlanejadas);
    if (!nullToAbsent || repsAlvo != null) {
      map['reps_alvo'] = Variable<int>(repsAlvo);
    }
    if (!nullToAbsent || cargaAlvo != null) {
      map['carga_alvo'] = Variable<double>(cargaAlvo);
    }
    return map;
  }

  ItensModeloCompanion toCompanion(bool nullToAbsent) {
    return ItensModeloCompanion(
      id: Value(id),
      criadoEm: Value(criadoEm),
      atualizadoEm: Value(atualizadoEm),
      excluidoEm: excluidoEm == null && nullToAbsent
          ? const Value.absent()
          : Value(excluidoEm),
      versao: Value(versao),
      modeloId: Value(modeloId),
      exercicioId: Value(exercicioId),
      ordem: Value(ordem),
      seriesPlanejadas: Value(seriesPlanejadas),
      repsAlvo: repsAlvo == null && nullToAbsent
          ? const Value.absent()
          : Value(repsAlvo),
      cargaAlvo: cargaAlvo == null && nullToAbsent
          ? const Value.absent()
          : Value(cargaAlvo),
    );
  }

  factory ItemModelo.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ItemModelo(
      id: serializer.fromJson<String>(json['id']),
      criadoEm: serializer.fromJson<DateTime>(json['criadoEm']),
      atualizadoEm: serializer.fromJson<DateTime>(json['atualizadoEm']),
      excluidoEm: serializer.fromJson<DateTime?>(json['excluidoEm']),
      versao: serializer.fromJson<int>(json['versao']),
      modeloId: serializer.fromJson<String>(json['modeloId']),
      exercicioId: serializer.fromJson<String>(json['exercicioId']),
      ordem: serializer.fromJson<int>(json['ordem']),
      seriesPlanejadas: serializer.fromJson<int>(json['seriesPlanejadas']),
      repsAlvo: serializer.fromJson<int?>(json['repsAlvo']),
      cargaAlvo: serializer.fromJson<double?>(json['cargaAlvo']),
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
      'modeloId': serializer.toJson<String>(modeloId),
      'exercicioId': serializer.toJson<String>(exercicioId),
      'ordem': serializer.toJson<int>(ordem),
      'seriesPlanejadas': serializer.toJson<int>(seriesPlanejadas),
      'repsAlvo': serializer.toJson<int?>(repsAlvo),
      'cargaAlvo': serializer.toJson<double?>(cargaAlvo),
    };
  }

  ItemModelo copyWith({
    String? id,
    DateTime? criadoEm,
    DateTime? atualizadoEm,
    Value<DateTime?> excluidoEm = const Value.absent(),
    int? versao,
    String? modeloId,
    String? exercicioId,
    int? ordem,
    int? seriesPlanejadas,
    Value<int?> repsAlvo = const Value.absent(),
    Value<double?> cargaAlvo = const Value.absent(),
  }) => ItemModelo(
    id: id ?? this.id,
    criadoEm: criadoEm ?? this.criadoEm,
    atualizadoEm: atualizadoEm ?? this.atualizadoEm,
    excluidoEm: excluidoEm.present ? excluidoEm.value : this.excluidoEm,
    versao: versao ?? this.versao,
    modeloId: modeloId ?? this.modeloId,
    exercicioId: exercicioId ?? this.exercicioId,
    ordem: ordem ?? this.ordem,
    seriesPlanejadas: seriesPlanejadas ?? this.seriesPlanejadas,
    repsAlvo: repsAlvo.present ? repsAlvo.value : this.repsAlvo,
    cargaAlvo: cargaAlvo.present ? cargaAlvo.value : this.cargaAlvo,
  );
  ItemModelo copyWithCompanion(ItensModeloCompanion data) {
    return ItemModelo(
      id: data.id.present ? data.id.value : this.id,
      criadoEm: data.criadoEm.present ? data.criadoEm.value : this.criadoEm,
      atualizadoEm: data.atualizadoEm.present
          ? data.atualizadoEm.value
          : this.atualizadoEm,
      excluidoEm: data.excluidoEm.present
          ? data.excluidoEm.value
          : this.excluidoEm,
      versao: data.versao.present ? data.versao.value : this.versao,
      modeloId: data.modeloId.present ? data.modeloId.value : this.modeloId,
      exercicioId: data.exercicioId.present
          ? data.exercicioId.value
          : this.exercicioId,
      ordem: data.ordem.present ? data.ordem.value : this.ordem,
      seriesPlanejadas: data.seriesPlanejadas.present
          ? data.seriesPlanejadas.value
          : this.seriesPlanejadas,
      repsAlvo: data.repsAlvo.present ? data.repsAlvo.value : this.repsAlvo,
      cargaAlvo: data.cargaAlvo.present ? data.cargaAlvo.value : this.cargaAlvo,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ItemModelo(')
          ..write('id: $id, ')
          ..write('criadoEm: $criadoEm, ')
          ..write('atualizadoEm: $atualizadoEm, ')
          ..write('excluidoEm: $excluidoEm, ')
          ..write('versao: $versao, ')
          ..write('modeloId: $modeloId, ')
          ..write('exercicioId: $exercicioId, ')
          ..write('ordem: $ordem, ')
          ..write('seriesPlanejadas: $seriesPlanejadas, ')
          ..write('repsAlvo: $repsAlvo, ')
          ..write('cargaAlvo: $cargaAlvo')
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
    modeloId,
    exercicioId,
    ordem,
    seriesPlanejadas,
    repsAlvo,
    cargaAlvo,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ItemModelo &&
          other.id == this.id &&
          other.criadoEm == this.criadoEm &&
          other.atualizadoEm == this.atualizadoEm &&
          other.excluidoEm == this.excluidoEm &&
          other.versao == this.versao &&
          other.modeloId == this.modeloId &&
          other.exercicioId == this.exercicioId &&
          other.ordem == this.ordem &&
          other.seriesPlanejadas == this.seriesPlanejadas &&
          other.repsAlvo == this.repsAlvo &&
          other.cargaAlvo == this.cargaAlvo);
}

class ItensModeloCompanion extends UpdateCompanion<ItemModelo> {
  final Value<String> id;
  final Value<DateTime> criadoEm;
  final Value<DateTime> atualizadoEm;
  final Value<DateTime?> excluidoEm;
  final Value<int> versao;
  final Value<String> modeloId;
  final Value<String> exercicioId;
  final Value<int> ordem;
  final Value<int> seriesPlanejadas;
  final Value<int?> repsAlvo;
  final Value<double?> cargaAlvo;
  final Value<int> rowid;
  const ItensModeloCompanion({
    this.id = const Value.absent(),
    this.criadoEm = const Value.absent(),
    this.atualizadoEm = const Value.absent(),
    this.excluidoEm = const Value.absent(),
    this.versao = const Value.absent(),
    this.modeloId = const Value.absent(),
    this.exercicioId = const Value.absent(),
    this.ordem = const Value.absent(),
    this.seriesPlanejadas = const Value.absent(),
    this.repsAlvo = const Value.absent(),
    this.cargaAlvo = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ItensModeloCompanion.insert({
    required String id,
    required DateTime criadoEm,
    required DateTime atualizadoEm,
    this.excluidoEm = const Value.absent(),
    this.versao = const Value.absent(),
    required String modeloId,
    required String exercicioId,
    required int ordem,
    this.seriesPlanejadas = const Value.absent(),
    this.repsAlvo = const Value.absent(),
    this.cargaAlvo = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       criadoEm = Value(criadoEm),
       atualizadoEm = Value(atualizadoEm),
       modeloId = Value(modeloId),
       exercicioId = Value(exercicioId),
       ordem = Value(ordem);
  static Insertable<ItemModelo> custom({
    Expression<String>? id,
    Expression<DateTime>? criadoEm,
    Expression<DateTime>? atualizadoEm,
    Expression<DateTime>? excluidoEm,
    Expression<int>? versao,
    Expression<String>? modeloId,
    Expression<String>? exercicioId,
    Expression<int>? ordem,
    Expression<int>? seriesPlanejadas,
    Expression<int>? repsAlvo,
    Expression<double>? cargaAlvo,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (criadoEm != null) 'criado_em': criadoEm,
      if (atualizadoEm != null) 'atualizado_em': atualizadoEm,
      if (excluidoEm != null) 'excluido_em': excluidoEm,
      if (versao != null) 'versao': versao,
      if (modeloId != null) 'modelo_id': modeloId,
      if (exercicioId != null) 'exercicio_id': exercicioId,
      if (ordem != null) 'ordem': ordem,
      if (seriesPlanejadas != null) 'series_planejadas': seriesPlanejadas,
      if (repsAlvo != null) 'reps_alvo': repsAlvo,
      if (cargaAlvo != null) 'carga_alvo': cargaAlvo,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ItensModeloCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? criadoEm,
    Value<DateTime>? atualizadoEm,
    Value<DateTime?>? excluidoEm,
    Value<int>? versao,
    Value<String>? modeloId,
    Value<String>? exercicioId,
    Value<int>? ordem,
    Value<int>? seriesPlanejadas,
    Value<int?>? repsAlvo,
    Value<double?>? cargaAlvo,
    Value<int>? rowid,
  }) {
    return ItensModeloCompanion(
      id: id ?? this.id,
      criadoEm: criadoEm ?? this.criadoEm,
      atualizadoEm: atualizadoEm ?? this.atualizadoEm,
      excluidoEm: excluidoEm ?? this.excluidoEm,
      versao: versao ?? this.versao,
      modeloId: modeloId ?? this.modeloId,
      exercicioId: exercicioId ?? this.exercicioId,
      ordem: ordem ?? this.ordem,
      seriesPlanejadas: seriesPlanejadas ?? this.seriesPlanejadas,
      repsAlvo: repsAlvo ?? this.repsAlvo,
      cargaAlvo: cargaAlvo ?? this.cargaAlvo,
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
    if (modeloId.present) {
      map['modelo_id'] = Variable<String>(modeloId.value);
    }
    if (exercicioId.present) {
      map['exercicio_id'] = Variable<String>(exercicioId.value);
    }
    if (ordem.present) {
      map['ordem'] = Variable<int>(ordem.value);
    }
    if (seriesPlanejadas.present) {
      map['series_planejadas'] = Variable<int>(seriesPlanejadas.value);
    }
    if (repsAlvo.present) {
      map['reps_alvo'] = Variable<int>(repsAlvo.value);
    }
    if (cargaAlvo.present) {
      map['carga_alvo'] = Variable<double>(cargaAlvo.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ItensModeloCompanion(')
          ..write('id: $id, ')
          ..write('criadoEm: $criadoEm, ')
          ..write('atualizadoEm: $atualizadoEm, ')
          ..write('excluidoEm: $excluidoEm, ')
          ..write('versao: $versao, ')
          ..write('modeloId: $modeloId, ')
          ..write('exercicioId: $exercicioId, ')
          ..write('ordem: $ordem, ')
          ..write('seriesPlanejadas: $seriesPlanejadas, ')
          ..write('repsAlvo: $repsAlvo, ')
          ..write('cargaAlvo: $cargaAlvo, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SessoesTreinoTable extends SessoesTreino
    with TableInfo<$SessoesTreinoTable, SessaoTreino> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SessoesTreinoTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _modeloIdMeta = const VerificationMeta(
    'modeloId',
  );
  @override
  late final GeneratedColumn<String> modeloId = GeneratedColumn<String>(
    'modelo_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES modelos_treino (id)',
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
  static const VerificationMeta _inicioMeta = const VerificationMeta('inicio');
  @override
  late final GeneratedColumn<DateTime> inicio = GeneratedColumn<DateTime>(
    'inicio',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fimMeta = const VerificationMeta('fim');
  @override
  late final GeneratedColumn<DateTime> fim = GeneratedColumn<DateTime>(
    'fim',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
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
    modeloId,
    nome,
    inicio,
    fim,
    dataLocal,
    fuso,
    observacao,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sessoes_treino';
  @override
  VerificationContext validateIntegrity(
    Insertable<SessaoTreino> instance, {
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
    if (data.containsKey('modelo_id')) {
      context.handle(
        _modeloIdMeta,
        modeloId.isAcceptableOrUnknown(data['modelo_id']!, _modeloIdMeta),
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
    if (data.containsKey('inicio')) {
      context.handle(
        _inicioMeta,
        inicio.isAcceptableOrUnknown(data['inicio']!, _inicioMeta),
      );
    } else if (isInserting) {
      context.missing(_inicioMeta);
    }
    if (data.containsKey('fim')) {
      context.handle(
        _fimMeta,
        fim.isAcceptableOrUnknown(data['fim']!, _fimMeta),
      );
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
  SessaoTreino map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SessaoTreino(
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
      modeloId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}modelo_id'],
      ),
      nome: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nome'],
      )!,
      inicio: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}inicio'],
      )!,
      fim: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fim'],
      ),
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
  $SessoesTreinoTable createAlias(String alias) {
    return $SessoesTreinoTable(attachedDatabase, alias);
  }
}

class SessaoTreino extends DataClass implements Insertable<SessaoTreino> {
  final String id;
  final DateTime criadoEm;
  final DateTime atualizadoEm;
  final DateTime? excluidoEm;
  final int versao;
  final String? modeloId;
  final String nome;
  final DateTime inicio;
  final DateTime? fim;
  final String dataLocal;
  final String fuso;
  final String? observacao;
  const SessaoTreino({
    required this.id,
    required this.criadoEm,
    required this.atualizadoEm,
    this.excluidoEm,
    required this.versao,
    this.modeloId,
    required this.nome,
    required this.inicio,
    this.fim,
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
    if (!nullToAbsent || modeloId != null) {
      map['modelo_id'] = Variable<String>(modeloId);
    }
    map['nome'] = Variable<String>(nome);
    map['inicio'] = Variable<DateTime>(inicio);
    if (!nullToAbsent || fim != null) {
      map['fim'] = Variable<DateTime>(fim);
    }
    map['data_local'] = Variable<String>(dataLocal);
    map['fuso'] = Variable<String>(fuso);
    if (!nullToAbsent || observacao != null) {
      map['observacao'] = Variable<String>(observacao);
    }
    return map;
  }

  SessoesTreinoCompanion toCompanion(bool nullToAbsent) {
    return SessoesTreinoCompanion(
      id: Value(id),
      criadoEm: Value(criadoEm),
      atualizadoEm: Value(atualizadoEm),
      excluidoEm: excluidoEm == null && nullToAbsent
          ? const Value.absent()
          : Value(excluidoEm),
      versao: Value(versao),
      modeloId: modeloId == null && nullToAbsent
          ? const Value.absent()
          : Value(modeloId),
      nome: Value(nome),
      inicio: Value(inicio),
      fim: fim == null && nullToAbsent ? const Value.absent() : Value(fim),
      dataLocal: Value(dataLocal),
      fuso: Value(fuso),
      observacao: observacao == null && nullToAbsent
          ? const Value.absent()
          : Value(observacao),
    );
  }

  factory SessaoTreino.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SessaoTreino(
      id: serializer.fromJson<String>(json['id']),
      criadoEm: serializer.fromJson<DateTime>(json['criadoEm']),
      atualizadoEm: serializer.fromJson<DateTime>(json['atualizadoEm']),
      excluidoEm: serializer.fromJson<DateTime?>(json['excluidoEm']),
      versao: serializer.fromJson<int>(json['versao']),
      modeloId: serializer.fromJson<String?>(json['modeloId']),
      nome: serializer.fromJson<String>(json['nome']),
      inicio: serializer.fromJson<DateTime>(json['inicio']),
      fim: serializer.fromJson<DateTime?>(json['fim']),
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
      'modeloId': serializer.toJson<String?>(modeloId),
      'nome': serializer.toJson<String>(nome),
      'inicio': serializer.toJson<DateTime>(inicio),
      'fim': serializer.toJson<DateTime?>(fim),
      'dataLocal': serializer.toJson<String>(dataLocal),
      'fuso': serializer.toJson<String>(fuso),
      'observacao': serializer.toJson<String?>(observacao),
    };
  }

  SessaoTreino copyWith({
    String? id,
    DateTime? criadoEm,
    DateTime? atualizadoEm,
    Value<DateTime?> excluidoEm = const Value.absent(),
    int? versao,
    Value<String?> modeloId = const Value.absent(),
    String? nome,
    DateTime? inicio,
    Value<DateTime?> fim = const Value.absent(),
    String? dataLocal,
    String? fuso,
    Value<String?> observacao = const Value.absent(),
  }) => SessaoTreino(
    id: id ?? this.id,
    criadoEm: criadoEm ?? this.criadoEm,
    atualizadoEm: atualizadoEm ?? this.atualizadoEm,
    excluidoEm: excluidoEm.present ? excluidoEm.value : this.excluidoEm,
    versao: versao ?? this.versao,
    modeloId: modeloId.present ? modeloId.value : this.modeloId,
    nome: nome ?? this.nome,
    inicio: inicio ?? this.inicio,
    fim: fim.present ? fim.value : this.fim,
    dataLocal: dataLocal ?? this.dataLocal,
    fuso: fuso ?? this.fuso,
    observacao: observacao.present ? observacao.value : this.observacao,
  );
  SessaoTreino copyWithCompanion(SessoesTreinoCompanion data) {
    return SessaoTreino(
      id: data.id.present ? data.id.value : this.id,
      criadoEm: data.criadoEm.present ? data.criadoEm.value : this.criadoEm,
      atualizadoEm: data.atualizadoEm.present
          ? data.atualizadoEm.value
          : this.atualizadoEm,
      excluidoEm: data.excluidoEm.present
          ? data.excluidoEm.value
          : this.excluidoEm,
      versao: data.versao.present ? data.versao.value : this.versao,
      modeloId: data.modeloId.present ? data.modeloId.value : this.modeloId,
      nome: data.nome.present ? data.nome.value : this.nome,
      inicio: data.inicio.present ? data.inicio.value : this.inicio,
      fim: data.fim.present ? data.fim.value : this.fim,
      dataLocal: data.dataLocal.present ? data.dataLocal.value : this.dataLocal,
      fuso: data.fuso.present ? data.fuso.value : this.fuso,
      observacao: data.observacao.present
          ? data.observacao.value
          : this.observacao,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SessaoTreino(')
          ..write('id: $id, ')
          ..write('criadoEm: $criadoEm, ')
          ..write('atualizadoEm: $atualizadoEm, ')
          ..write('excluidoEm: $excluidoEm, ')
          ..write('versao: $versao, ')
          ..write('modeloId: $modeloId, ')
          ..write('nome: $nome, ')
          ..write('inicio: $inicio, ')
          ..write('fim: $fim, ')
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
    modeloId,
    nome,
    inicio,
    fim,
    dataLocal,
    fuso,
    observacao,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessaoTreino &&
          other.id == this.id &&
          other.criadoEm == this.criadoEm &&
          other.atualizadoEm == this.atualizadoEm &&
          other.excluidoEm == this.excluidoEm &&
          other.versao == this.versao &&
          other.modeloId == this.modeloId &&
          other.nome == this.nome &&
          other.inicio == this.inicio &&
          other.fim == this.fim &&
          other.dataLocal == this.dataLocal &&
          other.fuso == this.fuso &&
          other.observacao == this.observacao);
}

class SessoesTreinoCompanion extends UpdateCompanion<SessaoTreino> {
  final Value<String> id;
  final Value<DateTime> criadoEm;
  final Value<DateTime> atualizadoEm;
  final Value<DateTime?> excluidoEm;
  final Value<int> versao;
  final Value<String?> modeloId;
  final Value<String> nome;
  final Value<DateTime> inicio;
  final Value<DateTime?> fim;
  final Value<String> dataLocal;
  final Value<String> fuso;
  final Value<String?> observacao;
  final Value<int> rowid;
  const SessoesTreinoCompanion({
    this.id = const Value.absent(),
    this.criadoEm = const Value.absent(),
    this.atualizadoEm = const Value.absent(),
    this.excluidoEm = const Value.absent(),
    this.versao = const Value.absent(),
    this.modeloId = const Value.absent(),
    this.nome = const Value.absent(),
    this.inicio = const Value.absent(),
    this.fim = const Value.absent(),
    this.dataLocal = const Value.absent(),
    this.fuso = const Value.absent(),
    this.observacao = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SessoesTreinoCompanion.insert({
    required String id,
    required DateTime criadoEm,
    required DateTime atualizadoEm,
    this.excluidoEm = const Value.absent(),
    this.versao = const Value.absent(),
    this.modeloId = const Value.absent(),
    required String nome,
    required DateTime inicio,
    this.fim = const Value.absent(),
    required String dataLocal,
    required String fuso,
    this.observacao = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       criadoEm = Value(criadoEm),
       atualizadoEm = Value(atualizadoEm),
       nome = Value(nome),
       inicio = Value(inicio),
       dataLocal = Value(dataLocal),
       fuso = Value(fuso);
  static Insertable<SessaoTreino> custom({
    Expression<String>? id,
    Expression<DateTime>? criadoEm,
    Expression<DateTime>? atualizadoEm,
    Expression<DateTime>? excluidoEm,
    Expression<int>? versao,
    Expression<String>? modeloId,
    Expression<String>? nome,
    Expression<DateTime>? inicio,
    Expression<DateTime>? fim,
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
      if (modeloId != null) 'modelo_id': modeloId,
      if (nome != null) 'nome': nome,
      if (inicio != null) 'inicio': inicio,
      if (fim != null) 'fim': fim,
      if (dataLocal != null) 'data_local': dataLocal,
      if (fuso != null) 'fuso': fuso,
      if (observacao != null) 'observacao': observacao,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SessoesTreinoCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? criadoEm,
    Value<DateTime>? atualizadoEm,
    Value<DateTime?>? excluidoEm,
    Value<int>? versao,
    Value<String?>? modeloId,
    Value<String>? nome,
    Value<DateTime>? inicio,
    Value<DateTime?>? fim,
    Value<String>? dataLocal,
    Value<String>? fuso,
    Value<String?>? observacao,
    Value<int>? rowid,
  }) {
    return SessoesTreinoCompanion(
      id: id ?? this.id,
      criadoEm: criadoEm ?? this.criadoEm,
      atualizadoEm: atualizadoEm ?? this.atualizadoEm,
      excluidoEm: excluidoEm ?? this.excluidoEm,
      versao: versao ?? this.versao,
      modeloId: modeloId ?? this.modeloId,
      nome: nome ?? this.nome,
      inicio: inicio ?? this.inicio,
      fim: fim ?? this.fim,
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
    if (modeloId.present) {
      map['modelo_id'] = Variable<String>(modeloId.value);
    }
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    if (inicio.present) {
      map['inicio'] = Variable<DateTime>(inicio.value);
    }
    if (fim.present) {
      map['fim'] = Variable<DateTime>(fim.value);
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
    return (StringBuffer('SessoesTreinoCompanion(')
          ..write('id: $id, ')
          ..write('criadoEm: $criadoEm, ')
          ..write('atualizadoEm: $atualizadoEm, ')
          ..write('excluidoEm: $excluidoEm, ')
          ..write('versao: $versao, ')
          ..write('modeloId: $modeloId, ')
          ..write('nome: $nome, ')
          ..write('inicio: $inicio, ')
          ..write('fim: $fim, ')
          ..write('dataLocal: $dataLocal, ')
          ..write('fuso: $fuso, ')
          ..write('observacao: $observacao, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SeriesTable extends Series with TableInfo<$SeriesTable, Serie> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SeriesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _sessaoIdMeta = const VerificationMeta(
    'sessaoId',
  );
  @override
  late final GeneratedColumn<String> sessaoId = GeneratedColumn<String>(
    'sessao_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sessoes_treino (id)',
    ),
  );
  static const VerificationMeta _exercicioIdMeta = const VerificationMeta(
    'exercicioId',
  );
  @override
  late final GeneratedColumn<String> exercicioId = GeneratedColumn<String>(
    'exercicio_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES exercicios (id)',
    ),
  );
  static const VerificationMeta _ordemMeta = const VerificationMeta('ordem');
  @override
  late final GeneratedColumn<int> ordem = GeneratedColumn<int>(
    'ordem',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tipoMeta = const VerificationMeta('tipo');
  @override
  late final GeneratedColumn<String> tipo = GeneratedColumn<String>(
    'tipo',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('trabalho'),
  );
  static const VerificationMeta _cargaKgMeta = const VerificationMeta(
    'cargaKg',
  );
  @override
  late final GeneratedColumn<double> cargaKg = GeneratedColumn<double>(
    'carga_kg',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _repeticoesMeta = const VerificationMeta(
    'repeticoes',
  );
  @override
  late final GeneratedColumn<int> repeticoes = GeneratedColumn<int>(
    'repeticoes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _rpeMeta = const VerificationMeta('rpe');
  @override
  late final GeneratedColumn<double> rpe = GeneratedColumn<double>(
    'rpe',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _concluidaMeta = const VerificationMeta(
    'concluida',
  );
  @override
  late final GeneratedColumn<bool> concluida = GeneratedColumn<bool>(
    'concluida',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("concluida" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _duracaoSMeta = const VerificationMeta(
    'duracaoS',
  );
  @override
  late final GeneratedColumn<int> duracaoS = GeneratedColumn<int>(
    'duracao_s',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _distanciaMMeta = const VerificationMeta(
    'distanciaM',
  );
  @override
  late final GeneratedColumn<double> distanciaM = GeneratedColumn<double>(
    'distancia_m',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    criadoEm,
    atualizadoEm,
    excluidoEm,
    versao,
    sessaoId,
    exercicioId,
    ordem,
    tipo,
    cargaKg,
    repeticoes,
    rpe,
    concluida,
    duracaoS,
    distanciaM,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'series';
  @override
  VerificationContext validateIntegrity(
    Insertable<Serie> instance, {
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
    if (data.containsKey('sessao_id')) {
      context.handle(
        _sessaoIdMeta,
        sessaoId.isAcceptableOrUnknown(data['sessao_id']!, _sessaoIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sessaoIdMeta);
    }
    if (data.containsKey('exercicio_id')) {
      context.handle(
        _exercicioIdMeta,
        exercicioId.isAcceptableOrUnknown(
          data['exercicio_id']!,
          _exercicioIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_exercicioIdMeta);
    }
    if (data.containsKey('ordem')) {
      context.handle(
        _ordemMeta,
        ordem.isAcceptableOrUnknown(data['ordem']!, _ordemMeta),
      );
    } else if (isInserting) {
      context.missing(_ordemMeta);
    }
    if (data.containsKey('tipo')) {
      context.handle(
        _tipoMeta,
        tipo.isAcceptableOrUnknown(data['tipo']!, _tipoMeta),
      );
    }
    if (data.containsKey('carga_kg')) {
      context.handle(
        _cargaKgMeta,
        cargaKg.isAcceptableOrUnknown(data['carga_kg']!, _cargaKgMeta),
      );
    }
    if (data.containsKey('repeticoes')) {
      context.handle(
        _repeticoesMeta,
        repeticoes.isAcceptableOrUnknown(data['repeticoes']!, _repeticoesMeta),
      );
    }
    if (data.containsKey('rpe')) {
      context.handle(
        _rpeMeta,
        rpe.isAcceptableOrUnknown(data['rpe']!, _rpeMeta),
      );
    }
    if (data.containsKey('concluida')) {
      context.handle(
        _concluidaMeta,
        concluida.isAcceptableOrUnknown(data['concluida']!, _concluidaMeta),
      );
    }
    if (data.containsKey('duracao_s')) {
      context.handle(
        _duracaoSMeta,
        duracaoS.isAcceptableOrUnknown(data['duracao_s']!, _duracaoSMeta),
      );
    }
    if (data.containsKey('distancia_m')) {
      context.handle(
        _distanciaMMeta,
        distanciaM.isAcceptableOrUnknown(data['distancia_m']!, _distanciaMMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Serie map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Serie(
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
      sessaoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sessao_id'],
      )!,
      exercicioId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exercicio_id'],
      )!,
      ordem: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ordem'],
      )!,
      tipo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tipo'],
      )!,
      cargaKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}carga_kg'],
      ),
      repeticoes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}repeticoes'],
      ),
      rpe: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}rpe'],
      ),
      concluida: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}concluida'],
      )!,
      duracaoS: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duracao_s'],
      ),
      distanciaM: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}distancia_m'],
      ),
    );
  }

  @override
  $SeriesTable createAlias(String alias) {
    return $SeriesTable(attachedDatabase, alias);
  }
}

class Serie extends DataClass implements Insertable<Serie> {
  final String id;
  final DateTime criadoEm;
  final DateTime atualizadoEm;
  final DateTime? excluidoEm;
  final int versao;
  final String sessaoId;
  final String exercicioId;
  final int ordem;
  final String tipo;
  final double? cargaKg;
  final int? repeticoes;
  final double? rpe;
  final bool concluida;
  final int? duracaoS;
  final double? distanciaM;
  const Serie({
    required this.id,
    required this.criadoEm,
    required this.atualizadoEm,
    this.excluidoEm,
    required this.versao,
    required this.sessaoId,
    required this.exercicioId,
    required this.ordem,
    required this.tipo,
    this.cargaKg,
    this.repeticoes,
    this.rpe,
    required this.concluida,
    this.duracaoS,
    this.distanciaM,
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
    map['sessao_id'] = Variable<String>(sessaoId);
    map['exercicio_id'] = Variable<String>(exercicioId);
    map['ordem'] = Variable<int>(ordem);
    map['tipo'] = Variable<String>(tipo);
    if (!nullToAbsent || cargaKg != null) {
      map['carga_kg'] = Variable<double>(cargaKg);
    }
    if (!nullToAbsent || repeticoes != null) {
      map['repeticoes'] = Variable<int>(repeticoes);
    }
    if (!nullToAbsent || rpe != null) {
      map['rpe'] = Variable<double>(rpe);
    }
    map['concluida'] = Variable<bool>(concluida);
    if (!nullToAbsent || duracaoS != null) {
      map['duracao_s'] = Variable<int>(duracaoS);
    }
    if (!nullToAbsent || distanciaM != null) {
      map['distancia_m'] = Variable<double>(distanciaM);
    }
    return map;
  }

  SeriesCompanion toCompanion(bool nullToAbsent) {
    return SeriesCompanion(
      id: Value(id),
      criadoEm: Value(criadoEm),
      atualizadoEm: Value(atualizadoEm),
      excluidoEm: excluidoEm == null && nullToAbsent
          ? const Value.absent()
          : Value(excluidoEm),
      versao: Value(versao),
      sessaoId: Value(sessaoId),
      exercicioId: Value(exercicioId),
      ordem: Value(ordem),
      tipo: Value(tipo),
      cargaKg: cargaKg == null && nullToAbsent
          ? const Value.absent()
          : Value(cargaKg),
      repeticoes: repeticoes == null && nullToAbsent
          ? const Value.absent()
          : Value(repeticoes),
      rpe: rpe == null && nullToAbsent ? const Value.absent() : Value(rpe),
      concluida: Value(concluida),
      duracaoS: duracaoS == null && nullToAbsent
          ? const Value.absent()
          : Value(duracaoS),
      distanciaM: distanciaM == null && nullToAbsent
          ? const Value.absent()
          : Value(distanciaM),
    );
  }

  factory Serie.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Serie(
      id: serializer.fromJson<String>(json['id']),
      criadoEm: serializer.fromJson<DateTime>(json['criadoEm']),
      atualizadoEm: serializer.fromJson<DateTime>(json['atualizadoEm']),
      excluidoEm: serializer.fromJson<DateTime?>(json['excluidoEm']),
      versao: serializer.fromJson<int>(json['versao']),
      sessaoId: serializer.fromJson<String>(json['sessaoId']),
      exercicioId: serializer.fromJson<String>(json['exercicioId']),
      ordem: serializer.fromJson<int>(json['ordem']),
      tipo: serializer.fromJson<String>(json['tipo']),
      cargaKg: serializer.fromJson<double?>(json['cargaKg']),
      repeticoes: serializer.fromJson<int?>(json['repeticoes']),
      rpe: serializer.fromJson<double?>(json['rpe']),
      concluida: serializer.fromJson<bool>(json['concluida']),
      duracaoS: serializer.fromJson<int?>(json['duracaoS']),
      distanciaM: serializer.fromJson<double?>(json['distanciaM']),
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
      'sessaoId': serializer.toJson<String>(sessaoId),
      'exercicioId': serializer.toJson<String>(exercicioId),
      'ordem': serializer.toJson<int>(ordem),
      'tipo': serializer.toJson<String>(tipo),
      'cargaKg': serializer.toJson<double?>(cargaKg),
      'repeticoes': serializer.toJson<int?>(repeticoes),
      'rpe': serializer.toJson<double?>(rpe),
      'concluida': serializer.toJson<bool>(concluida),
      'duracaoS': serializer.toJson<int?>(duracaoS),
      'distanciaM': serializer.toJson<double?>(distanciaM),
    };
  }

  Serie copyWith({
    String? id,
    DateTime? criadoEm,
    DateTime? atualizadoEm,
    Value<DateTime?> excluidoEm = const Value.absent(),
    int? versao,
    String? sessaoId,
    String? exercicioId,
    int? ordem,
    String? tipo,
    Value<double?> cargaKg = const Value.absent(),
    Value<int?> repeticoes = const Value.absent(),
    Value<double?> rpe = const Value.absent(),
    bool? concluida,
    Value<int?> duracaoS = const Value.absent(),
    Value<double?> distanciaM = const Value.absent(),
  }) => Serie(
    id: id ?? this.id,
    criadoEm: criadoEm ?? this.criadoEm,
    atualizadoEm: atualizadoEm ?? this.atualizadoEm,
    excluidoEm: excluidoEm.present ? excluidoEm.value : this.excluidoEm,
    versao: versao ?? this.versao,
    sessaoId: sessaoId ?? this.sessaoId,
    exercicioId: exercicioId ?? this.exercicioId,
    ordem: ordem ?? this.ordem,
    tipo: tipo ?? this.tipo,
    cargaKg: cargaKg.present ? cargaKg.value : this.cargaKg,
    repeticoes: repeticoes.present ? repeticoes.value : this.repeticoes,
    rpe: rpe.present ? rpe.value : this.rpe,
    concluida: concluida ?? this.concluida,
    duracaoS: duracaoS.present ? duracaoS.value : this.duracaoS,
    distanciaM: distanciaM.present ? distanciaM.value : this.distanciaM,
  );
  Serie copyWithCompanion(SeriesCompanion data) {
    return Serie(
      id: data.id.present ? data.id.value : this.id,
      criadoEm: data.criadoEm.present ? data.criadoEm.value : this.criadoEm,
      atualizadoEm: data.atualizadoEm.present
          ? data.atualizadoEm.value
          : this.atualizadoEm,
      excluidoEm: data.excluidoEm.present
          ? data.excluidoEm.value
          : this.excluidoEm,
      versao: data.versao.present ? data.versao.value : this.versao,
      sessaoId: data.sessaoId.present ? data.sessaoId.value : this.sessaoId,
      exercicioId: data.exercicioId.present
          ? data.exercicioId.value
          : this.exercicioId,
      ordem: data.ordem.present ? data.ordem.value : this.ordem,
      tipo: data.tipo.present ? data.tipo.value : this.tipo,
      cargaKg: data.cargaKg.present ? data.cargaKg.value : this.cargaKg,
      repeticoes: data.repeticoes.present
          ? data.repeticoes.value
          : this.repeticoes,
      rpe: data.rpe.present ? data.rpe.value : this.rpe,
      concluida: data.concluida.present ? data.concluida.value : this.concluida,
      duracaoS: data.duracaoS.present ? data.duracaoS.value : this.duracaoS,
      distanciaM: data.distanciaM.present
          ? data.distanciaM.value
          : this.distanciaM,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Serie(')
          ..write('id: $id, ')
          ..write('criadoEm: $criadoEm, ')
          ..write('atualizadoEm: $atualizadoEm, ')
          ..write('excluidoEm: $excluidoEm, ')
          ..write('versao: $versao, ')
          ..write('sessaoId: $sessaoId, ')
          ..write('exercicioId: $exercicioId, ')
          ..write('ordem: $ordem, ')
          ..write('tipo: $tipo, ')
          ..write('cargaKg: $cargaKg, ')
          ..write('repeticoes: $repeticoes, ')
          ..write('rpe: $rpe, ')
          ..write('concluida: $concluida, ')
          ..write('duracaoS: $duracaoS, ')
          ..write('distanciaM: $distanciaM')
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
    sessaoId,
    exercicioId,
    ordem,
    tipo,
    cargaKg,
    repeticoes,
    rpe,
    concluida,
    duracaoS,
    distanciaM,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Serie &&
          other.id == this.id &&
          other.criadoEm == this.criadoEm &&
          other.atualizadoEm == this.atualizadoEm &&
          other.excluidoEm == this.excluidoEm &&
          other.versao == this.versao &&
          other.sessaoId == this.sessaoId &&
          other.exercicioId == this.exercicioId &&
          other.ordem == this.ordem &&
          other.tipo == this.tipo &&
          other.cargaKg == this.cargaKg &&
          other.repeticoes == this.repeticoes &&
          other.rpe == this.rpe &&
          other.concluida == this.concluida &&
          other.duracaoS == this.duracaoS &&
          other.distanciaM == this.distanciaM);
}

class SeriesCompanion extends UpdateCompanion<Serie> {
  final Value<String> id;
  final Value<DateTime> criadoEm;
  final Value<DateTime> atualizadoEm;
  final Value<DateTime?> excluidoEm;
  final Value<int> versao;
  final Value<String> sessaoId;
  final Value<String> exercicioId;
  final Value<int> ordem;
  final Value<String> tipo;
  final Value<double?> cargaKg;
  final Value<int?> repeticoes;
  final Value<double?> rpe;
  final Value<bool> concluida;
  final Value<int?> duracaoS;
  final Value<double?> distanciaM;
  final Value<int> rowid;
  const SeriesCompanion({
    this.id = const Value.absent(),
    this.criadoEm = const Value.absent(),
    this.atualizadoEm = const Value.absent(),
    this.excluidoEm = const Value.absent(),
    this.versao = const Value.absent(),
    this.sessaoId = const Value.absent(),
    this.exercicioId = const Value.absent(),
    this.ordem = const Value.absent(),
    this.tipo = const Value.absent(),
    this.cargaKg = const Value.absent(),
    this.repeticoes = const Value.absent(),
    this.rpe = const Value.absent(),
    this.concluida = const Value.absent(),
    this.duracaoS = const Value.absent(),
    this.distanciaM = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SeriesCompanion.insert({
    required String id,
    required DateTime criadoEm,
    required DateTime atualizadoEm,
    this.excluidoEm = const Value.absent(),
    this.versao = const Value.absent(),
    required String sessaoId,
    required String exercicioId,
    required int ordem,
    this.tipo = const Value.absent(),
    this.cargaKg = const Value.absent(),
    this.repeticoes = const Value.absent(),
    this.rpe = const Value.absent(),
    this.concluida = const Value.absent(),
    this.duracaoS = const Value.absent(),
    this.distanciaM = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       criadoEm = Value(criadoEm),
       atualizadoEm = Value(atualizadoEm),
       sessaoId = Value(sessaoId),
       exercicioId = Value(exercicioId),
       ordem = Value(ordem);
  static Insertable<Serie> custom({
    Expression<String>? id,
    Expression<DateTime>? criadoEm,
    Expression<DateTime>? atualizadoEm,
    Expression<DateTime>? excluidoEm,
    Expression<int>? versao,
    Expression<String>? sessaoId,
    Expression<String>? exercicioId,
    Expression<int>? ordem,
    Expression<String>? tipo,
    Expression<double>? cargaKg,
    Expression<int>? repeticoes,
    Expression<double>? rpe,
    Expression<bool>? concluida,
    Expression<int>? duracaoS,
    Expression<double>? distanciaM,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (criadoEm != null) 'criado_em': criadoEm,
      if (atualizadoEm != null) 'atualizado_em': atualizadoEm,
      if (excluidoEm != null) 'excluido_em': excluidoEm,
      if (versao != null) 'versao': versao,
      if (sessaoId != null) 'sessao_id': sessaoId,
      if (exercicioId != null) 'exercicio_id': exercicioId,
      if (ordem != null) 'ordem': ordem,
      if (tipo != null) 'tipo': tipo,
      if (cargaKg != null) 'carga_kg': cargaKg,
      if (repeticoes != null) 'repeticoes': repeticoes,
      if (rpe != null) 'rpe': rpe,
      if (concluida != null) 'concluida': concluida,
      if (duracaoS != null) 'duracao_s': duracaoS,
      if (distanciaM != null) 'distancia_m': distanciaM,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SeriesCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? criadoEm,
    Value<DateTime>? atualizadoEm,
    Value<DateTime?>? excluidoEm,
    Value<int>? versao,
    Value<String>? sessaoId,
    Value<String>? exercicioId,
    Value<int>? ordem,
    Value<String>? tipo,
    Value<double?>? cargaKg,
    Value<int?>? repeticoes,
    Value<double?>? rpe,
    Value<bool>? concluida,
    Value<int?>? duracaoS,
    Value<double?>? distanciaM,
    Value<int>? rowid,
  }) {
    return SeriesCompanion(
      id: id ?? this.id,
      criadoEm: criadoEm ?? this.criadoEm,
      atualizadoEm: atualizadoEm ?? this.atualizadoEm,
      excluidoEm: excluidoEm ?? this.excluidoEm,
      versao: versao ?? this.versao,
      sessaoId: sessaoId ?? this.sessaoId,
      exercicioId: exercicioId ?? this.exercicioId,
      ordem: ordem ?? this.ordem,
      tipo: tipo ?? this.tipo,
      cargaKg: cargaKg ?? this.cargaKg,
      repeticoes: repeticoes ?? this.repeticoes,
      rpe: rpe ?? this.rpe,
      concluida: concluida ?? this.concluida,
      duracaoS: duracaoS ?? this.duracaoS,
      distanciaM: distanciaM ?? this.distanciaM,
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
    if (sessaoId.present) {
      map['sessao_id'] = Variable<String>(sessaoId.value);
    }
    if (exercicioId.present) {
      map['exercicio_id'] = Variable<String>(exercicioId.value);
    }
    if (ordem.present) {
      map['ordem'] = Variable<int>(ordem.value);
    }
    if (tipo.present) {
      map['tipo'] = Variable<String>(tipo.value);
    }
    if (cargaKg.present) {
      map['carga_kg'] = Variable<double>(cargaKg.value);
    }
    if (repeticoes.present) {
      map['repeticoes'] = Variable<int>(repeticoes.value);
    }
    if (rpe.present) {
      map['rpe'] = Variable<double>(rpe.value);
    }
    if (concluida.present) {
      map['concluida'] = Variable<bool>(concluida.value);
    }
    if (duracaoS.present) {
      map['duracao_s'] = Variable<int>(duracaoS.value);
    }
    if (distanciaM.present) {
      map['distancia_m'] = Variable<double>(distanciaM.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SeriesCompanion(')
          ..write('id: $id, ')
          ..write('criadoEm: $criadoEm, ')
          ..write('atualizadoEm: $atualizadoEm, ')
          ..write('excluidoEm: $excluidoEm, ')
          ..write('versao: $versao, ')
          ..write('sessaoId: $sessaoId, ')
          ..write('exercicioId: $exercicioId, ')
          ..write('ordem: $ordem, ')
          ..write('tipo: $tipo, ')
          ..write('cargaKg: $cargaKg, ')
          ..write('repeticoes: $repeticoes, ')
          ..write('rpe: $rpe, ')
          ..write('concluida: $concluida, ')
          ..write('duracaoS: $duracaoS, ')
          ..write('distanciaM: $distanciaM, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ReceitasTable extends Receitas with TableInfo<$ReceitasTable, Receita> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReceitasTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nomeMeta = const VerificationMeta('nome');
  @override
  late final GeneratedColumn<String> nome = GeneratedColumn<String>(
    'nome',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tiposRefeicaoMeta = const VerificationMeta(
    'tiposRefeicao',
  );
  @override
  late final GeneratedColumn<String> tiposRefeicao = GeneratedColumn<String>(
    'tipos_refeicao',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _porcoesMeta = const VerificationMeta(
    'porcoes',
  );
  @override
  late final GeneratedColumn<double> porcoes = GeneratedColumn<double>(
    'porcoes',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _pesoGMeta = const VerificationMeta('pesoG');
  @override
  late final GeneratedColumn<double> pesoG = GeneratedColumn<double>(
    'peso_g',
    aliasedName,
    false,
    type: DriftSqlType.double,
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
  static const VerificationMeta _modoPreparoMeta = const VerificationMeta(
    'modoPreparo',
  );
  @override
  late final GeneratedColumn<String> modoPreparo = GeneratedColumn<String>(
    'modo_preparo',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _alergenosMeta = const VerificationMeta(
    'alergenos',
  );
  @override
  late final GeneratedColumn<String> alergenos = GeneratedColumn<String>(
    'alergenos',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _estimadoMeta = const VerificationMeta(
    'estimado',
  );
  @override
  late final GeneratedColumn<bool> estimado = GeneratedColumn<bool>(
    'estimado',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("estimado" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _completaMeta = const VerificationMeta(
    'completa',
  );
  @override
  late final GeneratedColumn<bool> completa = GeneratedColumn<bool>(
    'completa',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("completa" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _nuncaMostrarMeta = const VerificationMeta(
    'nuncaMostrar',
  );
  @override
  late final GeneratedColumn<bool> nuncaMostrar = GeneratedColumn<bool>(
    'nunca_mostrar',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("nunca_mostrar" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    criadoEm,
    atualizadoEm,
    excluidoEm,
    versao,
    origem,
    nome,
    tiposRefeicao,
    porcoes,
    pesoG,
    kcal,
    proteinaG,
    carboidratoG,
    gorduraG,
    modoPreparo,
    alergenos,
    estimado,
    completa,
    nuncaMostrar,
    versaoCatalogo,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'receitas';
  @override
  VerificationContext validateIntegrity(
    Insertable<Receita> instance, {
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
    if (data.containsKey('nome')) {
      context.handle(
        _nomeMeta,
        nome.isAcceptableOrUnknown(data['nome']!, _nomeMeta),
      );
    } else if (isInserting) {
      context.missing(_nomeMeta);
    }
    if (data.containsKey('tipos_refeicao')) {
      context.handle(
        _tiposRefeicaoMeta,
        tiposRefeicao.isAcceptableOrUnknown(
          data['tipos_refeicao']!,
          _tiposRefeicaoMeta,
        ),
      );
    }
    if (data.containsKey('porcoes')) {
      context.handle(
        _porcoesMeta,
        porcoes.isAcceptableOrUnknown(data['porcoes']!, _porcoesMeta),
      );
    }
    if (data.containsKey('peso_g')) {
      context.handle(
        _pesoGMeta,
        pesoG.isAcceptableOrUnknown(data['peso_g']!, _pesoGMeta),
      );
    } else if (isInserting) {
      context.missing(_pesoGMeta);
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
    if (data.containsKey('modo_preparo')) {
      context.handle(
        _modoPreparoMeta,
        modoPreparo.isAcceptableOrUnknown(
          data['modo_preparo']!,
          _modoPreparoMeta,
        ),
      );
    }
    if (data.containsKey('alergenos')) {
      context.handle(
        _alergenosMeta,
        alergenos.isAcceptableOrUnknown(data['alergenos']!, _alergenosMeta),
      );
    }
    if (data.containsKey('estimado')) {
      context.handle(
        _estimadoMeta,
        estimado.isAcceptableOrUnknown(data['estimado']!, _estimadoMeta),
      );
    }
    if (data.containsKey('completa')) {
      context.handle(
        _completaMeta,
        completa.isAcceptableOrUnknown(data['completa']!, _completaMeta),
      );
    }
    if (data.containsKey('nunca_mostrar')) {
      context.handle(
        _nuncaMostrarMeta,
        nuncaMostrar.isAcceptableOrUnknown(
          data['nunca_mostrar']!,
          _nuncaMostrarMeta,
        ),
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
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Receita map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Receita(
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
      nome: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nome'],
      )!,
      tiposRefeicao: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tipos_refeicao'],
      )!,
      porcoes: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}porcoes'],
      )!,
      pesoG: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}peso_g'],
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
      modoPreparo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}modo_preparo'],
      ),
      alergenos: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}alergenos'],
      )!,
      estimado: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}estimado'],
      )!,
      completa: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}completa'],
      )!,
      nuncaMostrar: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}nunca_mostrar'],
      )!,
      versaoCatalogo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}versao_catalogo'],
      ),
    );
  }

  @override
  $ReceitasTable createAlias(String alias) {
    return $ReceitasTable(attachedDatabase, alias);
  }
}

class Receita extends DataClass implements Insertable<Receita> {
  final String id;
  final DateTime criadoEm;
  final DateTime atualizadoEm;
  final DateTime? excluidoEm;
  final int versao;
  final String origem;
  final String nome;
  final String tiposRefeicao;
  final double porcoes;
  final double pesoG;
  final double? kcal;
  final double? proteinaG;
  final double? carboidratoG;
  final double? gorduraG;
  final String? modoPreparo;
  final String alergenos;
  final bool estimado;
  final bool completa;
  final bool nuncaMostrar;
  final String? versaoCatalogo;
  const Receita({
    required this.id,
    required this.criadoEm,
    required this.atualizadoEm,
    this.excluidoEm,
    required this.versao,
    required this.origem,
    required this.nome,
    required this.tiposRefeicao,
    required this.porcoes,
    required this.pesoG,
    this.kcal,
    this.proteinaG,
    this.carboidratoG,
    this.gorduraG,
    this.modoPreparo,
    required this.alergenos,
    required this.estimado,
    required this.completa,
    required this.nuncaMostrar,
    this.versaoCatalogo,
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
    map['nome'] = Variable<String>(nome);
    map['tipos_refeicao'] = Variable<String>(tiposRefeicao);
    map['porcoes'] = Variable<double>(porcoes);
    map['peso_g'] = Variable<double>(pesoG);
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
    if (!nullToAbsent || modoPreparo != null) {
      map['modo_preparo'] = Variable<String>(modoPreparo);
    }
    map['alergenos'] = Variable<String>(alergenos);
    map['estimado'] = Variable<bool>(estimado);
    map['completa'] = Variable<bool>(completa);
    map['nunca_mostrar'] = Variable<bool>(nuncaMostrar);
    if (!nullToAbsent || versaoCatalogo != null) {
      map['versao_catalogo'] = Variable<String>(versaoCatalogo);
    }
    return map;
  }

  ReceitasCompanion toCompanion(bool nullToAbsent) {
    return ReceitasCompanion(
      id: Value(id),
      criadoEm: Value(criadoEm),
      atualizadoEm: Value(atualizadoEm),
      excluidoEm: excluidoEm == null && nullToAbsent
          ? const Value.absent()
          : Value(excluidoEm),
      versao: Value(versao),
      origem: Value(origem),
      nome: Value(nome),
      tiposRefeicao: Value(tiposRefeicao),
      porcoes: Value(porcoes),
      pesoG: Value(pesoG),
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
      modoPreparo: modoPreparo == null && nullToAbsent
          ? const Value.absent()
          : Value(modoPreparo),
      alergenos: Value(alergenos),
      estimado: Value(estimado),
      completa: Value(completa),
      nuncaMostrar: Value(nuncaMostrar),
      versaoCatalogo: versaoCatalogo == null && nullToAbsent
          ? const Value.absent()
          : Value(versaoCatalogo),
    );
  }

  factory Receita.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Receita(
      id: serializer.fromJson<String>(json['id']),
      criadoEm: serializer.fromJson<DateTime>(json['criadoEm']),
      atualizadoEm: serializer.fromJson<DateTime>(json['atualizadoEm']),
      excluidoEm: serializer.fromJson<DateTime?>(json['excluidoEm']),
      versao: serializer.fromJson<int>(json['versao']),
      origem: serializer.fromJson<String>(json['origem']),
      nome: serializer.fromJson<String>(json['nome']),
      tiposRefeicao: serializer.fromJson<String>(json['tiposRefeicao']),
      porcoes: serializer.fromJson<double>(json['porcoes']),
      pesoG: serializer.fromJson<double>(json['pesoG']),
      kcal: serializer.fromJson<double?>(json['kcal']),
      proteinaG: serializer.fromJson<double?>(json['proteinaG']),
      carboidratoG: serializer.fromJson<double?>(json['carboidratoG']),
      gorduraG: serializer.fromJson<double?>(json['gorduraG']),
      modoPreparo: serializer.fromJson<String?>(json['modoPreparo']),
      alergenos: serializer.fromJson<String>(json['alergenos']),
      estimado: serializer.fromJson<bool>(json['estimado']),
      completa: serializer.fromJson<bool>(json['completa']),
      nuncaMostrar: serializer.fromJson<bool>(json['nuncaMostrar']),
      versaoCatalogo: serializer.fromJson<String?>(json['versaoCatalogo']),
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
      'nome': serializer.toJson<String>(nome),
      'tiposRefeicao': serializer.toJson<String>(tiposRefeicao),
      'porcoes': serializer.toJson<double>(porcoes),
      'pesoG': serializer.toJson<double>(pesoG),
      'kcal': serializer.toJson<double?>(kcal),
      'proteinaG': serializer.toJson<double?>(proteinaG),
      'carboidratoG': serializer.toJson<double?>(carboidratoG),
      'gorduraG': serializer.toJson<double?>(gorduraG),
      'modoPreparo': serializer.toJson<String?>(modoPreparo),
      'alergenos': serializer.toJson<String>(alergenos),
      'estimado': serializer.toJson<bool>(estimado),
      'completa': serializer.toJson<bool>(completa),
      'nuncaMostrar': serializer.toJson<bool>(nuncaMostrar),
      'versaoCatalogo': serializer.toJson<String?>(versaoCatalogo),
    };
  }

  Receita copyWith({
    String? id,
    DateTime? criadoEm,
    DateTime? atualizadoEm,
    Value<DateTime?> excluidoEm = const Value.absent(),
    int? versao,
    String? origem,
    String? nome,
    String? tiposRefeicao,
    double? porcoes,
    double? pesoG,
    Value<double?> kcal = const Value.absent(),
    Value<double?> proteinaG = const Value.absent(),
    Value<double?> carboidratoG = const Value.absent(),
    Value<double?> gorduraG = const Value.absent(),
    Value<String?> modoPreparo = const Value.absent(),
    String? alergenos,
    bool? estimado,
    bool? completa,
    bool? nuncaMostrar,
    Value<String?> versaoCatalogo = const Value.absent(),
  }) => Receita(
    id: id ?? this.id,
    criadoEm: criadoEm ?? this.criadoEm,
    atualizadoEm: atualizadoEm ?? this.atualizadoEm,
    excluidoEm: excluidoEm.present ? excluidoEm.value : this.excluidoEm,
    versao: versao ?? this.versao,
    origem: origem ?? this.origem,
    nome: nome ?? this.nome,
    tiposRefeicao: tiposRefeicao ?? this.tiposRefeicao,
    porcoes: porcoes ?? this.porcoes,
    pesoG: pesoG ?? this.pesoG,
    kcal: kcal.present ? kcal.value : this.kcal,
    proteinaG: proteinaG.present ? proteinaG.value : this.proteinaG,
    carboidratoG: carboidratoG.present ? carboidratoG.value : this.carboidratoG,
    gorduraG: gorduraG.present ? gorduraG.value : this.gorduraG,
    modoPreparo: modoPreparo.present ? modoPreparo.value : this.modoPreparo,
    alergenos: alergenos ?? this.alergenos,
    estimado: estimado ?? this.estimado,
    completa: completa ?? this.completa,
    nuncaMostrar: nuncaMostrar ?? this.nuncaMostrar,
    versaoCatalogo: versaoCatalogo.present
        ? versaoCatalogo.value
        : this.versaoCatalogo,
  );
  Receita copyWithCompanion(ReceitasCompanion data) {
    return Receita(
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
      nome: data.nome.present ? data.nome.value : this.nome,
      tiposRefeicao: data.tiposRefeicao.present
          ? data.tiposRefeicao.value
          : this.tiposRefeicao,
      porcoes: data.porcoes.present ? data.porcoes.value : this.porcoes,
      pesoG: data.pesoG.present ? data.pesoG.value : this.pesoG,
      kcal: data.kcal.present ? data.kcal.value : this.kcal,
      proteinaG: data.proteinaG.present ? data.proteinaG.value : this.proteinaG,
      carboidratoG: data.carboidratoG.present
          ? data.carboidratoG.value
          : this.carboidratoG,
      gorduraG: data.gorduraG.present ? data.gorduraG.value : this.gorduraG,
      modoPreparo: data.modoPreparo.present
          ? data.modoPreparo.value
          : this.modoPreparo,
      alergenos: data.alergenos.present ? data.alergenos.value : this.alergenos,
      estimado: data.estimado.present ? data.estimado.value : this.estimado,
      completa: data.completa.present ? data.completa.value : this.completa,
      nuncaMostrar: data.nuncaMostrar.present
          ? data.nuncaMostrar.value
          : this.nuncaMostrar,
      versaoCatalogo: data.versaoCatalogo.present
          ? data.versaoCatalogo.value
          : this.versaoCatalogo,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Receita(')
          ..write('id: $id, ')
          ..write('criadoEm: $criadoEm, ')
          ..write('atualizadoEm: $atualizadoEm, ')
          ..write('excluidoEm: $excluidoEm, ')
          ..write('versao: $versao, ')
          ..write('origem: $origem, ')
          ..write('nome: $nome, ')
          ..write('tiposRefeicao: $tiposRefeicao, ')
          ..write('porcoes: $porcoes, ')
          ..write('pesoG: $pesoG, ')
          ..write('kcal: $kcal, ')
          ..write('proteinaG: $proteinaG, ')
          ..write('carboidratoG: $carboidratoG, ')
          ..write('gorduraG: $gorduraG, ')
          ..write('modoPreparo: $modoPreparo, ')
          ..write('alergenos: $alergenos, ')
          ..write('estimado: $estimado, ')
          ..write('completa: $completa, ')
          ..write('nuncaMostrar: $nuncaMostrar, ')
          ..write('versaoCatalogo: $versaoCatalogo')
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
    origem,
    nome,
    tiposRefeicao,
    porcoes,
    pesoG,
    kcal,
    proteinaG,
    carboidratoG,
    gorduraG,
    modoPreparo,
    alergenos,
    estimado,
    completa,
    nuncaMostrar,
    versaoCatalogo,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Receita &&
          other.id == this.id &&
          other.criadoEm == this.criadoEm &&
          other.atualizadoEm == this.atualizadoEm &&
          other.excluidoEm == this.excluidoEm &&
          other.versao == this.versao &&
          other.origem == this.origem &&
          other.nome == this.nome &&
          other.tiposRefeicao == this.tiposRefeicao &&
          other.porcoes == this.porcoes &&
          other.pesoG == this.pesoG &&
          other.kcal == this.kcal &&
          other.proteinaG == this.proteinaG &&
          other.carboidratoG == this.carboidratoG &&
          other.gorduraG == this.gorduraG &&
          other.modoPreparo == this.modoPreparo &&
          other.alergenos == this.alergenos &&
          other.estimado == this.estimado &&
          other.completa == this.completa &&
          other.nuncaMostrar == this.nuncaMostrar &&
          other.versaoCatalogo == this.versaoCatalogo);
}

class ReceitasCompanion extends UpdateCompanion<Receita> {
  final Value<String> id;
  final Value<DateTime> criadoEm;
  final Value<DateTime> atualizadoEm;
  final Value<DateTime?> excluidoEm;
  final Value<int> versao;
  final Value<String> origem;
  final Value<String> nome;
  final Value<String> tiposRefeicao;
  final Value<double> porcoes;
  final Value<double> pesoG;
  final Value<double?> kcal;
  final Value<double?> proteinaG;
  final Value<double?> carboidratoG;
  final Value<double?> gorduraG;
  final Value<String?> modoPreparo;
  final Value<String> alergenos;
  final Value<bool> estimado;
  final Value<bool> completa;
  final Value<bool> nuncaMostrar;
  final Value<String?> versaoCatalogo;
  final Value<int> rowid;
  const ReceitasCompanion({
    this.id = const Value.absent(),
    this.criadoEm = const Value.absent(),
    this.atualizadoEm = const Value.absent(),
    this.excluidoEm = const Value.absent(),
    this.versao = const Value.absent(),
    this.origem = const Value.absent(),
    this.nome = const Value.absent(),
    this.tiposRefeicao = const Value.absent(),
    this.porcoes = const Value.absent(),
    this.pesoG = const Value.absent(),
    this.kcal = const Value.absent(),
    this.proteinaG = const Value.absent(),
    this.carboidratoG = const Value.absent(),
    this.gorduraG = const Value.absent(),
    this.modoPreparo = const Value.absent(),
    this.alergenos = const Value.absent(),
    this.estimado = const Value.absent(),
    this.completa = const Value.absent(),
    this.nuncaMostrar = const Value.absent(),
    this.versaoCatalogo = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ReceitasCompanion.insert({
    required String id,
    required DateTime criadoEm,
    required DateTime atualizadoEm,
    this.excluidoEm = const Value.absent(),
    this.versao = const Value.absent(),
    required String origem,
    required String nome,
    this.tiposRefeicao = const Value.absent(),
    this.porcoes = const Value.absent(),
    required double pesoG,
    this.kcal = const Value.absent(),
    this.proteinaG = const Value.absent(),
    this.carboidratoG = const Value.absent(),
    this.gorduraG = const Value.absent(),
    this.modoPreparo = const Value.absent(),
    this.alergenos = const Value.absent(),
    this.estimado = const Value.absent(),
    this.completa = const Value.absent(),
    this.nuncaMostrar = const Value.absent(),
    this.versaoCatalogo = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       criadoEm = Value(criadoEm),
       atualizadoEm = Value(atualizadoEm),
       origem = Value(origem),
       nome = Value(nome),
       pesoG = Value(pesoG);
  static Insertable<Receita> custom({
    Expression<String>? id,
    Expression<DateTime>? criadoEm,
    Expression<DateTime>? atualizadoEm,
    Expression<DateTime>? excluidoEm,
    Expression<int>? versao,
    Expression<String>? origem,
    Expression<String>? nome,
    Expression<String>? tiposRefeicao,
    Expression<double>? porcoes,
    Expression<double>? pesoG,
    Expression<double>? kcal,
    Expression<double>? proteinaG,
    Expression<double>? carboidratoG,
    Expression<double>? gorduraG,
    Expression<String>? modoPreparo,
    Expression<String>? alergenos,
    Expression<bool>? estimado,
    Expression<bool>? completa,
    Expression<bool>? nuncaMostrar,
    Expression<String>? versaoCatalogo,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (criadoEm != null) 'criado_em': criadoEm,
      if (atualizadoEm != null) 'atualizado_em': atualizadoEm,
      if (excluidoEm != null) 'excluido_em': excluidoEm,
      if (versao != null) 'versao': versao,
      if (origem != null) 'origem': origem,
      if (nome != null) 'nome': nome,
      if (tiposRefeicao != null) 'tipos_refeicao': tiposRefeicao,
      if (porcoes != null) 'porcoes': porcoes,
      if (pesoG != null) 'peso_g': pesoG,
      if (kcal != null) 'kcal': kcal,
      if (proteinaG != null) 'proteina_g': proteinaG,
      if (carboidratoG != null) 'carboidrato_g': carboidratoG,
      if (gorduraG != null) 'gordura_g': gorduraG,
      if (modoPreparo != null) 'modo_preparo': modoPreparo,
      if (alergenos != null) 'alergenos': alergenos,
      if (estimado != null) 'estimado': estimado,
      if (completa != null) 'completa': completa,
      if (nuncaMostrar != null) 'nunca_mostrar': nuncaMostrar,
      if (versaoCatalogo != null) 'versao_catalogo': versaoCatalogo,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ReceitasCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? criadoEm,
    Value<DateTime>? atualizadoEm,
    Value<DateTime?>? excluidoEm,
    Value<int>? versao,
    Value<String>? origem,
    Value<String>? nome,
    Value<String>? tiposRefeicao,
    Value<double>? porcoes,
    Value<double>? pesoG,
    Value<double?>? kcal,
    Value<double?>? proteinaG,
    Value<double?>? carboidratoG,
    Value<double?>? gorduraG,
    Value<String?>? modoPreparo,
    Value<String>? alergenos,
    Value<bool>? estimado,
    Value<bool>? completa,
    Value<bool>? nuncaMostrar,
    Value<String?>? versaoCatalogo,
    Value<int>? rowid,
  }) {
    return ReceitasCompanion(
      id: id ?? this.id,
      criadoEm: criadoEm ?? this.criadoEm,
      atualizadoEm: atualizadoEm ?? this.atualizadoEm,
      excluidoEm: excluidoEm ?? this.excluidoEm,
      versao: versao ?? this.versao,
      origem: origem ?? this.origem,
      nome: nome ?? this.nome,
      tiposRefeicao: tiposRefeicao ?? this.tiposRefeicao,
      porcoes: porcoes ?? this.porcoes,
      pesoG: pesoG ?? this.pesoG,
      kcal: kcal ?? this.kcal,
      proteinaG: proteinaG ?? this.proteinaG,
      carboidratoG: carboidratoG ?? this.carboidratoG,
      gorduraG: gorduraG ?? this.gorduraG,
      modoPreparo: modoPreparo ?? this.modoPreparo,
      alergenos: alergenos ?? this.alergenos,
      estimado: estimado ?? this.estimado,
      completa: completa ?? this.completa,
      nuncaMostrar: nuncaMostrar ?? this.nuncaMostrar,
      versaoCatalogo: versaoCatalogo ?? this.versaoCatalogo,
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
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    if (tiposRefeicao.present) {
      map['tipos_refeicao'] = Variable<String>(tiposRefeicao.value);
    }
    if (porcoes.present) {
      map['porcoes'] = Variable<double>(porcoes.value);
    }
    if (pesoG.present) {
      map['peso_g'] = Variable<double>(pesoG.value);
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
    if (modoPreparo.present) {
      map['modo_preparo'] = Variable<String>(modoPreparo.value);
    }
    if (alergenos.present) {
      map['alergenos'] = Variable<String>(alergenos.value);
    }
    if (estimado.present) {
      map['estimado'] = Variable<bool>(estimado.value);
    }
    if (completa.present) {
      map['completa'] = Variable<bool>(completa.value);
    }
    if (nuncaMostrar.present) {
      map['nunca_mostrar'] = Variable<bool>(nuncaMostrar.value);
    }
    if (versaoCatalogo.present) {
      map['versao_catalogo'] = Variable<String>(versaoCatalogo.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReceitasCompanion(')
          ..write('id: $id, ')
          ..write('criadoEm: $criadoEm, ')
          ..write('atualizadoEm: $atualizadoEm, ')
          ..write('excluidoEm: $excluidoEm, ')
          ..write('versao: $versao, ')
          ..write('origem: $origem, ')
          ..write('nome: $nome, ')
          ..write('tiposRefeicao: $tiposRefeicao, ')
          ..write('porcoes: $porcoes, ')
          ..write('pesoG: $pesoG, ')
          ..write('kcal: $kcal, ')
          ..write('proteinaG: $proteinaG, ')
          ..write('carboidratoG: $carboidratoG, ')
          ..write('gorduraG: $gorduraG, ')
          ..write('modoPreparo: $modoPreparo, ')
          ..write('alergenos: $alergenos, ')
          ..write('estimado: $estimado, ')
          ..write('completa: $completa, ')
          ..write('nuncaMostrar: $nuncaMostrar, ')
          ..write('versaoCatalogo: $versaoCatalogo, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $IngredientesReceitaTable extends IngredientesReceita
    with TableInfo<$IngredientesReceitaTable, IngredienteReceita> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $IngredientesReceitaTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _receitaIdMeta = const VerificationMeta(
    'receitaId',
  );
  @override
  late final GeneratedColumn<String> receitaId = GeneratedColumn<String>(
    'receita_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES receitas (id)',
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
  );
  static const VerificationMeta _descricaoMeta = const VerificationMeta(
    'descricao',
  );
  @override
  late final GeneratedColumn<String> descricao = GeneratedColumn<String>(
    'descricao',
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
  static const VerificationMeta _ordemMeta = const VerificationMeta('ordem');
  @override
  late final GeneratedColumn<int> ordem = GeneratedColumn<int>(
    'ordem',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    criadoEm,
    atualizadoEm,
    excluidoEm,
    versao,
    receitaId,
    alimentoId,
    descricao,
    gramas,
    ordem,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ingredientes_receita';
  @override
  VerificationContext validateIntegrity(
    Insertable<IngredienteReceita> instance, {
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
    if (data.containsKey('receita_id')) {
      context.handle(
        _receitaIdMeta,
        receitaId.isAcceptableOrUnknown(data['receita_id']!, _receitaIdMeta),
      );
    } else if (isInserting) {
      context.missing(_receitaIdMeta);
    }
    if (data.containsKey('alimento_id')) {
      context.handle(
        _alimentoIdMeta,
        alimentoId.isAcceptableOrUnknown(data['alimento_id']!, _alimentoIdMeta),
      );
    }
    if (data.containsKey('descricao')) {
      context.handle(
        _descricaoMeta,
        descricao.isAcceptableOrUnknown(data['descricao']!, _descricaoMeta),
      );
    } else if (isInserting) {
      context.missing(_descricaoMeta);
    }
    if (data.containsKey('gramas')) {
      context.handle(
        _gramasMeta,
        gramas.isAcceptableOrUnknown(data['gramas']!, _gramasMeta),
      );
    } else if (isInserting) {
      context.missing(_gramasMeta);
    }
    if (data.containsKey('ordem')) {
      context.handle(
        _ordemMeta,
        ordem.isAcceptableOrUnknown(data['ordem']!, _ordemMeta),
      );
    } else if (isInserting) {
      context.missing(_ordemMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  IngredienteReceita map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return IngredienteReceita(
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
      receitaId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}receita_id'],
      )!,
      alimentoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}alimento_id'],
      ),
      descricao: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}descricao'],
      )!,
      gramas: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}gramas'],
      )!,
      ordem: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ordem'],
      )!,
    );
  }

  @override
  $IngredientesReceitaTable createAlias(String alias) {
    return $IngredientesReceitaTable(attachedDatabase, alias);
  }
}

class IngredienteReceita extends DataClass
    implements Insertable<IngredienteReceita> {
  final String id;
  final DateTime criadoEm;
  final DateTime atualizadoEm;
  final DateTime? excluidoEm;
  final int versao;
  final String receitaId;
  final String? alimentoId;
  final String descricao;
  final double gramas;
  final int ordem;
  const IngredienteReceita({
    required this.id,
    required this.criadoEm,
    required this.atualizadoEm,
    this.excluidoEm,
    required this.versao,
    required this.receitaId,
    this.alimentoId,
    required this.descricao,
    required this.gramas,
    required this.ordem,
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
    map['receita_id'] = Variable<String>(receitaId);
    if (!nullToAbsent || alimentoId != null) {
      map['alimento_id'] = Variable<String>(alimentoId);
    }
    map['descricao'] = Variable<String>(descricao);
    map['gramas'] = Variable<double>(gramas);
    map['ordem'] = Variable<int>(ordem);
    return map;
  }

  IngredientesReceitaCompanion toCompanion(bool nullToAbsent) {
    return IngredientesReceitaCompanion(
      id: Value(id),
      criadoEm: Value(criadoEm),
      atualizadoEm: Value(atualizadoEm),
      excluidoEm: excluidoEm == null && nullToAbsent
          ? const Value.absent()
          : Value(excluidoEm),
      versao: Value(versao),
      receitaId: Value(receitaId),
      alimentoId: alimentoId == null && nullToAbsent
          ? const Value.absent()
          : Value(alimentoId),
      descricao: Value(descricao),
      gramas: Value(gramas),
      ordem: Value(ordem),
    );
  }

  factory IngredienteReceita.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return IngredienteReceita(
      id: serializer.fromJson<String>(json['id']),
      criadoEm: serializer.fromJson<DateTime>(json['criadoEm']),
      atualizadoEm: serializer.fromJson<DateTime>(json['atualizadoEm']),
      excluidoEm: serializer.fromJson<DateTime?>(json['excluidoEm']),
      versao: serializer.fromJson<int>(json['versao']),
      receitaId: serializer.fromJson<String>(json['receitaId']),
      alimentoId: serializer.fromJson<String?>(json['alimentoId']),
      descricao: serializer.fromJson<String>(json['descricao']),
      gramas: serializer.fromJson<double>(json['gramas']),
      ordem: serializer.fromJson<int>(json['ordem']),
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
      'receitaId': serializer.toJson<String>(receitaId),
      'alimentoId': serializer.toJson<String?>(alimentoId),
      'descricao': serializer.toJson<String>(descricao),
      'gramas': serializer.toJson<double>(gramas),
      'ordem': serializer.toJson<int>(ordem),
    };
  }

  IngredienteReceita copyWith({
    String? id,
    DateTime? criadoEm,
    DateTime? atualizadoEm,
    Value<DateTime?> excluidoEm = const Value.absent(),
    int? versao,
    String? receitaId,
    Value<String?> alimentoId = const Value.absent(),
    String? descricao,
    double? gramas,
    int? ordem,
  }) => IngredienteReceita(
    id: id ?? this.id,
    criadoEm: criadoEm ?? this.criadoEm,
    atualizadoEm: atualizadoEm ?? this.atualizadoEm,
    excluidoEm: excluidoEm.present ? excluidoEm.value : this.excluidoEm,
    versao: versao ?? this.versao,
    receitaId: receitaId ?? this.receitaId,
    alimentoId: alimentoId.present ? alimentoId.value : this.alimentoId,
    descricao: descricao ?? this.descricao,
    gramas: gramas ?? this.gramas,
    ordem: ordem ?? this.ordem,
  );
  IngredienteReceita copyWithCompanion(IngredientesReceitaCompanion data) {
    return IngredienteReceita(
      id: data.id.present ? data.id.value : this.id,
      criadoEm: data.criadoEm.present ? data.criadoEm.value : this.criadoEm,
      atualizadoEm: data.atualizadoEm.present
          ? data.atualizadoEm.value
          : this.atualizadoEm,
      excluidoEm: data.excluidoEm.present
          ? data.excluidoEm.value
          : this.excluidoEm,
      versao: data.versao.present ? data.versao.value : this.versao,
      receitaId: data.receitaId.present ? data.receitaId.value : this.receitaId,
      alimentoId: data.alimentoId.present
          ? data.alimentoId.value
          : this.alimentoId,
      descricao: data.descricao.present ? data.descricao.value : this.descricao,
      gramas: data.gramas.present ? data.gramas.value : this.gramas,
      ordem: data.ordem.present ? data.ordem.value : this.ordem,
    );
  }

  @override
  String toString() {
    return (StringBuffer('IngredienteReceita(')
          ..write('id: $id, ')
          ..write('criadoEm: $criadoEm, ')
          ..write('atualizadoEm: $atualizadoEm, ')
          ..write('excluidoEm: $excluidoEm, ')
          ..write('versao: $versao, ')
          ..write('receitaId: $receitaId, ')
          ..write('alimentoId: $alimentoId, ')
          ..write('descricao: $descricao, ')
          ..write('gramas: $gramas, ')
          ..write('ordem: $ordem')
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
    receitaId,
    alimentoId,
    descricao,
    gramas,
    ordem,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is IngredienteReceita &&
          other.id == this.id &&
          other.criadoEm == this.criadoEm &&
          other.atualizadoEm == this.atualizadoEm &&
          other.excluidoEm == this.excluidoEm &&
          other.versao == this.versao &&
          other.receitaId == this.receitaId &&
          other.alimentoId == this.alimentoId &&
          other.descricao == this.descricao &&
          other.gramas == this.gramas &&
          other.ordem == this.ordem);
}

class IngredientesReceitaCompanion extends UpdateCompanion<IngredienteReceita> {
  final Value<String> id;
  final Value<DateTime> criadoEm;
  final Value<DateTime> atualizadoEm;
  final Value<DateTime?> excluidoEm;
  final Value<int> versao;
  final Value<String> receitaId;
  final Value<String?> alimentoId;
  final Value<String> descricao;
  final Value<double> gramas;
  final Value<int> ordem;
  final Value<int> rowid;
  const IngredientesReceitaCompanion({
    this.id = const Value.absent(),
    this.criadoEm = const Value.absent(),
    this.atualizadoEm = const Value.absent(),
    this.excluidoEm = const Value.absent(),
    this.versao = const Value.absent(),
    this.receitaId = const Value.absent(),
    this.alimentoId = const Value.absent(),
    this.descricao = const Value.absent(),
    this.gramas = const Value.absent(),
    this.ordem = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  IngredientesReceitaCompanion.insert({
    required String id,
    required DateTime criadoEm,
    required DateTime atualizadoEm,
    this.excluidoEm = const Value.absent(),
    this.versao = const Value.absent(),
    required String receitaId,
    this.alimentoId = const Value.absent(),
    required String descricao,
    required double gramas,
    required int ordem,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       criadoEm = Value(criadoEm),
       atualizadoEm = Value(atualizadoEm),
       receitaId = Value(receitaId),
       descricao = Value(descricao),
       gramas = Value(gramas),
       ordem = Value(ordem);
  static Insertable<IngredienteReceita> custom({
    Expression<String>? id,
    Expression<DateTime>? criadoEm,
    Expression<DateTime>? atualizadoEm,
    Expression<DateTime>? excluidoEm,
    Expression<int>? versao,
    Expression<String>? receitaId,
    Expression<String>? alimentoId,
    Expression<String>? descricao,
    Expression<double>? gramas,
    Expression<int>? ordem,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (criadoEm != null) 'criado_em': criadoEm,
      if (atualizadoEm != null) 'atualizado_em': atualizadoEm,
      if (excluidoEm != null) 'excluido_em': excluidoEm,
      if (versao != null) 'versao': versao,
      if (receitaId != null) 'receita_id': receitaId,
      if (alimentoId != null) 'alimento_id': alimentoId,
      if (descricao != null) 'descricao': descricao,
      if (gramas != null) 'gramas': gramas,
      if (ordem != null) 'ordem': ordem,
      if (rowid != null) 'rowid': rowid,
    });
  }

  IngredientesReceitaCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? criadoEm,
    Value<DateTime>? atualizadoEm,
    Value<DateTime?>? excluidoEm,
    Value<int>? versao,
    Value<String>? receitaId,
    Value<String?>? alimentoId,
    Value<String>? descricao,
    Value<double>? gramas,
    Value<int>? ordem,
    Value<int>? rowid,
  }) {
    return IngredientesReceitaCompanion(
      id: id ?? this.id,
      criadoEm: criadoEm ?? this.criadoEm,
      atualizadoEm: atualizadoEm ?? this.atualizadoEm,
      excluidoEm: excluidoEm ?? this.excluidoEm,
      versao: versao ?? this.versao,
      receitaId: receitaId ?? this.receitaId,
      alimentoId: alimentoId ?? this.alimentoId,
      descricao: descricao ?? this.descricao,
      gramas: gramas ?? this.gramas,
      ordem: ordem ?? this.ordem,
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
    if (receitaId.present) {
      map['receita_id'] = Variable<String>(receitaId.value);
    }
    if (alimentoId.present) {
      map['alimento_id'] = Variable<String>(alimentoId.value);
    }
    if (descricao.present) {
      map['descricao'] = Variable<String>(descricao.value);
    }
    if (gramas.present) {
      map['gramas'] = Variable<double>(gramas.value);
    }
    if (ordem.present) {
      map['ordem'] = Variable<int>(ordem.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('IngredientesReceitaCompanion(')
          ..write('id: $id, ')
          ..write('criadoEm: $criadoEm, ')
          ..write('atualizadoEm: $atualizadoEm, ')
          ..write('excluidoEm: $excluidoEm, ')
          ..write('versao: $versao, ')
          ..write('receitaId: $receitaId, ')
          ..write('alimentoId: $alimentoId, ')
          ..write('descricao: $descricao, ')
          ..write('gramas: $gramas, ')
          ..write('ordem: $ordem, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PreferenciasTable extends Preferencias
    with TableInfo<$PreferenciasTable, Preferencia> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PreferenciasTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _alvoTipoMeta = const VerificationMeta(
    'alvoTipo',
  );
  @override
  late final GeneratedColumn<String> alvoTipo = GeneratedColumn<String>(
    'alvo_tipo',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _alvoMeta = const VerificationMeta('alvo');
  @override
  late final GeneratedColumn<String> alvo = GeneratedColumn<String>(
    'alvo',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rotuloMeta = const VerificationMeta('rotulo');
  @override
  late final GeneratedColumn<String> rotulo = GeneratedColumn<String>(
    'rotulo',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    criadoEm,
    atualizadoEm,
    excluidoEm,
    versao,
    alvoTipo,
    alvo,
    rotulo,
    tipo,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'preferencias';
  @override
  VerificationContext validateIntegrity(
    Insertable<Preferencia> instance, {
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
    if (data.containsKey('alvo_tipo')) {
      context.handle(
        _alvoTipoMeta,
        alvoTipo.isAcceptableOrUnknown(data['alvo_tipo']!, _alvoTipoMeta),
      );
    } else if (isInserting) {
      context.missing(_alvoTipoMeta);
    }
    if (data.containsKey('alvo')) {
      context.handle(
        _alvoMeta,
        alvo.isAcceptableOrUnknown(data['alvo']!, _alvoMeta),
      );
    } else if (isInserting) {
      context.missing(_alvoMeta);
    }
    if (data.containsKey('rotulo')) {
      context.handle(
        _rotuloMeta,
        rotulo.isAcceptableOrUnknown(data['rotulo']!, _rotuloMeta),
      );
    } else if (isInserting) {
      context.missing(_rotuloMeta);
    }
    if (data.containsKey('tipo')) {
      context.handle(
        _tipoMeta,
        tipo.isAcceptableOrUnknown(data['tipo']!, _tipoMeta),
      );
    } else if (isInserting) {
      context.missing(_tipoMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Preferencia map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Preferencia(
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
      alvoTipo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}alvo_tipo'],
      )!,
      alvo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}alvo'],
      )!,
      rotulo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rotulo'],
      )!,
      tipo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tipo'],
      )!,
    );
  }

  @override
  $PreferenciasTable createAlias(String alias) {
    return $PreferenciasTable(attachedDatabase, alias);
  }
}

class Preferencia extends DataClass implements Insertable<Preferencia> {
  final String id;
  final DateTime criadoEm;
  final DateTime atualizadoEm;
  final DateTime? excluidoEm;
  final int versao;
  final String alvoTipo;
  final String alvo;
  final String rotulo;
  final String tipo;
  const Preferencia({
    required this.id,
    required this.criadoEm,
    required this.atualizadoEm,
    this.excluidoEm,
    required this.versao,
    required this.alvoTipo,
    required this.alvo,
    required this.rotulo,
    required this.tipo,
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
    map['alvo_tipo'] = Variable<String>(alvoTipo);
    map['alvo'] = Variable<String>(alvo);
    map['rotulo'] = Variable<String>(rotulo);
    map['tipo'] = Variable<String>(tipo);
    return map;
  }

  PreferenciasCompanion toCompanion(bool nullToAbsent) {
    return PreferenciasCompanion(
      id: Value(id),
      criadoEm: Value(criadoEm),
      atualizadoEm: Value(atualizadoEm),
      excluidoEm: excluidoEm == null && nullToAbsent
          ? const Value.absent()
          : Value(excluidoEm),
      versao: Value(versao),
      alvoTipo: Value(alvoTipo),
      alvo: Value(alvo),
      rotulo: Value(rotulo),
      tipo: Value(tipo),
    );
  }

  factory Preferencia.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Preferencia(
      id: serializer.fromJson<String>(json['id']),
      criadoEm: serializer.fromJson<DateTime>(json['criadoEm']),
      atualizadoEm: serializer.fromJson<DateTime>(json['atualizadoEm']),
      excluidoEm: serializer.fromJson<DateTime?>(json['excluidoEm']),
      versao: serializer.fromJson<int>(json['versao']),
      alvoTipo: serializer.fromJson<String>(json['alvoTipo']),
      alvo: serializer.fromJson<String>(json['alvo']),
      rotulo: serializer.fromJson<String>(json['rotulo']),
      tipo: serializer.fromJson<String>(json['tipo']),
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
      'alvoTipo': serializer.toJson<String>(alvoTipo),
      'alvo': serializer.toJson<String>(alvo),
      'rotulo': serializer.toJson<String>(rotulo),
      'tipo': serializer.toJson<String>(tipo),
    };
  }

  Preferencia copyWith({
    String? id,
    DateTime? criadoEm,
    DateTime? atualizadoEm,
    Value<DateTime?> excluidoEm = const Value.absent(),
    int? versao,
    String? alvoTipo,
    String? alvo,
    String? rotulo,
    String? tipo,
  }) => Preferencia(
    id: id ?? this.id,
    criadoEm: criadoEm ?? this.criadoEm,
    atualizadoEm: atualizadoEm ?? this.atualizadoEm,
    excluidoEm: excluidoEm.present ? excluidoEm.value : this.excluidoEm,
    versao: versao ?? this.versao,
    alvoTipo: alvoTipo ?? this.alvoTipo,
    alvo: alvo ?? this.alvo,
    rotulo: rotulo ?? this.rotulo,
    tipo: tipo ?? this.tipo,
  );
  Preferencia copyWithCompanion(PreferenciasCompanion data) {
    return Preferencia(
      id: data.id.present ? data.id.value : this.id,
      criadoEm: data.criadoEm.present ? data.criadoEm.value : this.criadoEm,
      atualizadoEm: data.atualizadoEm.present
          ? data.atualizadoEm.value
          : this.atualizadoEm,
      excluidoEm: data.excluidoEm.present
          ? data.excluidoEm.value
          : this.excluidoEm,
      versao: data.versao.present ? data.versao.value : this.versao,
      alvoTipo: data.alvoTipo.present ? data.alvoTipo.value : this.alvoTipo,
      alvo: data.alvo.present ? data.alvo.value : this.alvo,
      rotulo: data.rotulo.present ? data.rotulo.value : this.rotulo,
      tipo: data.tipo.present ? data.tipo.value : this.tipo,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Preferencia(')
          ..write('id: $id, ')
          ..write('criadoEm: $criadoEm, ')
          ..write('atualizadoEm: $atualizadoEm, ')
          ..write('excluidoEm: $excluidoEm, ')
          ..write('versao: $versao, ')
          ..write('alvoTipo: $alvoTipo, ')
          ..write('alvo: $alvo, ')
          ..write('rotulo: $rotulo, ')
          ..write('tipo: $tipo')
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
    alvoTipo,
    alvo,
    rotulo,
    tipo,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Preferencia &&
          other.id == this.id &&
          other.criadoEm == this.criadoEm &&
          other.atualizadoEm == this.atualizadoEm &&
          other.excluidoEm == this.excluidoEm &&
          other.versao == this.versao &&
          other.alvoTipo == this.alvoTipo &&
          other.alvo == this.alvo &&
          other.rotulo == this.rotulo &&
          other.tipo == this.tipo);
}

class PreferenciasCompanion extends UpdateCompanion<Preferencia> {
  final Value<String> id;
  final Value<DateTime> criadoEm;
  final Value<DateTime> atualizadoEm;
  final Value<DateTime?> excluidoEm;
  final Value<int> versao;
  final Value<String> alvoTipo;
  final Value<String> alvo;
  final Value<String> rotulo;
  final Value<String> tipo;
  final Value<int> rowid;
  const PreferenciasCompanion({
    this.id = const Value.absent(),
    this.criadoEm = const Value.absent(),
    this.atualizadoEm = const Value.absent(),
    this.excluidoEm = const Value.absent(),
    this.versao = const Value.absent(),
    this.alvoTipo = const Value.absent(),
    this.alvo = const Value.absent(),
    this.rotulo = const Value.absent(),
    this.tipo = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PreferenciasCompanion.insert({
    required String id,
    required DateTime criadoEm,
    required DateTime atualizadoEm,
    this.excluidoEm = const Value.absent(),
    this.versao = const Value.absent(),
    required String alvoTipo,
    required String alvo,
    required String rotulo,
    required String tipo,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       criadoEm = Value(criadoEm),
       atualizadoEm = Value(atualizadoEm),
       alvoTipo = Value(alvoTipo),
       alvo = Value(alvo),
       rotulo = Value(rotulo),
       tipo = Value(tipo);
  static Insertable<Preferencia> custom({
    Expression<String>? id,
    Expression<DateTime>? criadoEm,
    Expression<DateTime>? atualizadoEm,
    Expression<DateTime>? excluidoEm,
    Expression<int>? versao,
    Expression<String>? alvoTipo,
    Expression<String>? alvo,
    Expression<String>? rotulo,
    Expression<String>? tipo,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (criadoEm != null) 'criado_em': criadoEm,
      if (atualizadoEm != null) 'atualizado_em': atualizadoEm,
      if (excluidoEm != null) 'excluido_em': excluidoEm,
      if (versao != null) 'versao': versao,
      if (alvoTipo != null) 'alvo_tipo': alvoTipo,
      if (alvo != null) 'alvo': alvo,
      if (rotulo != null) 'rotulo': rotulo,
      if (tipo != null) 'tipo': tipo,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PreferenciasCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? criadoEm,
    Value<DateTime>? atualizadoEm,
    Value<DateTime?>? excluidoEm,
    Value<int>? versao,
    Value<String>? alvoTipo,
    Value<String>? alvo,
    Value<String>? rotulo,
    Value<String>? tipo,
    Value<int>? rowid,
  }) {
    return PreferenciasCompanion(
      id: id ?? this.id,
      criadoEm: criadoEm ?? this.criadoEm,
      atualizadoEm: atualizadoEm ?? this.atualizadoEm,
      excluidoEm: excluidoEm ?? this.excluidoEm,
      versao: versao ?? this.versao,
      alvoTipo: alvoTipo ?? this.alvoTipo,
      alvo: alvo ?? this.alvo,
      rotulo: rotulo ?? this.rotulo,
      tipo: tipo ?? this.tipo,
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
    if (alvoTipo.present) {
      map['alvo_tipo'] = Variable<String>(alvoTipo.value);
    }
    if (alvo.present) {
      map['alvo'] = Variable<String>(alvo.value);
    }
    if (rotulo.present) {
      map['rotulo'] = Variable<String>(rotulo.value);
    }
    if (tipo.present) {
      map['tipo'] = Variable<String>(tipo.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PreferenciasCompanion(')
          ..write('id: $id, ')
          ..write('criadoEm: $criadoEm, ')
          ..write('atualizadoEm: $atualizadoEm, ')
          ..write('excluidoEm: $excluidoEm, ')
          ..write('versao: $versao, ')
          ..write('alvoTipo: $alvoTipo, ')
          ..write('alvo: $alvo, ')
          ..write('rotulo: $rotulo, ')
          ..write('tipo: $tipo, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AvaliacoesReceitaTable extends AvaliacoesReceita
    with TableInfo<$AvaliacoesReceitaTable, AvaliacaoReceita> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AvaliacoesReceitaTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _receitaIdMeta = const VerificationMeta(
    'receitaId',
  );
  @override
  late final GeneratedColumn<String> receitaId = GeneratedColumn<String>(
    'receita_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES receitas (id)',
    ),
  );
  static const VerificationMeta _tipoRefeicaoMeta = const VerificationMeta(
    'tipoRefeicao',
  );
  @override
  late final GeneratedColumn<String> tipoRefeicao = GeneratedColumn<String>(
    'tipo_refeicao',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _acaoMeta = const VerificationMeta('acao');
  @override
  late final GeneratedColumn<String> acao = GeneratedColumn<String>(
    'acao',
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    criadoEm,
    atualizadoEm,
    excluidoEm,
    versao,
    receitaId,
    tipoRefeicao,
    acao,
    instante,
    dataLocal,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'avaliacoes_receita';
  @override
  VerificationContext validateIntegrity(
    Insertable<AvaliacaoReceita> instance, {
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
    if (data.containsKey('receita_id')) {
      context.handle(
        _receitaIdMeta,
        receitaId.isAcceptableOrUnknown(data['receita_id']!, _receitaIdMeta),
      );
    } else if (isInserting) {
      context.missing(_receitaIdMeta);
    }
    if (data.containsKey('tipo_refeicao')) {
      context.handle(
        _tipoRefeicaoMeta,
        tipoRefeicao.isAcceptableOrUnknown(
          data['tipo_refeicao']!,
          _tipoRefeicaoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_tipoRefeicaoMeta);
    }
    if (data.containsKey('acao')) {
      context.handle(
        _acaoMeta,
        acao.isAcceptableOrUnknown(data['acao']!, _acaoMeta),
      );
    } else if (isInserting) {
      context.missing(_acaoMeta);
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
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AvaliacaoReceita map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AvaliacaoReceita(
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
      receitaId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}receita_id'],
      )!,
      tipoRefeicao: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tipo_refeicao'],
      )!,
      acao: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}acao'],
      )!,
      instante: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}instante'],
      )!,
      dataLocal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}data_local'],
      )!,
    );
  }

  @override
  $AvaliacoesReceitaTable createAlias(String alias) {
    return $AvaliacoesReceitaTable(attachedDatabase, alias);
  }
}

class AvaliacaoReceita extends DataClass
    implements Insertable<AvaliacaoReceita> {
  final String id;
  final DateTime criadoEm;
  final DateTime atualizadoEm;
  final DateTime? excluidoEm;
  final int versao;
  final String receitaId;
  final String tipoRefeicao;
  final String acao;
  final DateTime instante;
  final String dataLocal;
  const AvaliacaoReceita({
    required this.id,
    required this.criadoEm,
    required this.atualizadoEm,
    this.excluidoEm,
    required this.versao,
    required this.receitaId,
    required this.tipoRefeicao,
    required this.acao,
    required this.instante,
    required this.dataLocal,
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
    map['receita_id'] = Variable<String>(receitaId);
    map['tipo_refeicao'] = Variable<String>(tipoRefeicao);
    map['acao'] = Variable<String>(acao);
    map['instante'] = Variable<DateTime>(instante);
    map['data_local'] = Variable<String>(dataLocal);
    return map;
  }

  AvaliacoesReceitaCompanion toCompanion(bool nullToAbsent) {
    return AvaliacoesReceitaCompanion(
      id: Value(id),
      criadoEm: Value(criadoEm),
      atualizadoEm: Value(atualizadoEm),
      excluidoEm: excluidoEm == null && nullToAbsent
          ? const Value.absent()
          : Value(excluidoEm),
      versao: Value(versao),
      receitaId: Value(receitaId),
      tipoRefeicao: Value(tipoRefeicao),
      acao: Value(acao),
      instante: Value(instante),
      dataLocal: Value(dataLocal),
    );
  }

  factory AvaliacaoReceita.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AvaliacaoReceita(
      id: serializer.fromJson<String>(json['id']),
      criadoEm: serializer.fromJson<DateTime>(json['criadoEm']),
      atualizadoEm: serializer.fromJson<DateTime>(json['atualizadoEm']),
      excluidoEm: serializer.fromJson<DateTime?>(json['excluidoEm']),
      versao: serializer.fromJson<int>(json['versao']),
      receitaId: serializer.fromJson<String>(json['receitaId']),
      tipoRefeicao: serializer.fromJson<String>(json['tipoRefeicao']),
      acao: serializer.fromJson<String>(json['acao']),
      instante: serializer.fromJson<DateTime>(json['instante']),
      dataLocal: serializer.fromJson<String>(json['dataLocal']),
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
      'receitaId': serializer.toJson<String>(receitaId),
      'tipoRefeicao': serializer.toJson<String>(tipoRefeicao),
      'acao': serializer.toJson<String>(acao),
      'instante': serializer.toJson<DateTime>(instante),
      'dataLocal': serializer.toJson<String>(dataLocal),
    };
  }

  AvaliacaoReceita copyWith({
    String? id,
    DateTime? criadoEm,
    DateTime? atualizadoEm,
    Value<DateTime?> excluidoEm = const Value.absent(),
    int? versao,
    String? receitaId,
    String? tipoRefeicao,
    String? acao,
    DateTime? instante,
    String? dataLocal,
  }) => AvaliacaoReceita(
    id: id ?? this.id,
    criadoEm: criadoEm ?? this.criadoEm,
    atualizadoEm: atualizadoEm ?? this.atualizadoEm,
    excluidoEm: excluidoEm.present ? excluidoEm.value : this.excluidoEm,
    versao: versao ?? this.versao,
    receitaId: receitaId ?? this.receitaId,
    tipoRefeicao: tipoRefeicao ?? this.tipoRefeicao,
    acao: acao ?? this.acao,
    instante: instante ?? this.instante,
    dataLocal: dataLocal ?? this.dataLocal,
  );
  AvaliacaoReceita copyWithCompanion(AvaliacoesReceitaCompanion data) {
    return AvaliacaoReceita(
      id: data.id.present ? data.id.value : this.id,
      criadoEm: data.criadoEm.present ? data.criadoEm.value : this.criadoEm,
      atualizadoEm: data.atualizadoEm.present
          ? data.atualizadoEm.value
          : this.atualizadoEm,
      excluidoEm: data.excluidoEm.present
          ? data.excluidoEm.value
          : this.excluidoEm,
      versao: data.versao.present ? data.versao.value : this.versao,
      receitaId: data.receitaId.present ? data.receitaId.value : this.receitaId,
      tipoRefeicao: data.tipoRefeicao.present
          ? data.tipoRefeicao.value
          : this.tipoRefeicao,
      acao: data.acao.present ? data.acao.value : this.acao,
      instante: data.instante.present ? data.instante.value : this.instante,
      dataLocal: data.dataLocal.present ? data.dataLocal.value : this.dataLocal,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AvaliacaoReceita(')
          ..write('id: $id, ')
          ..write('criadoEm: $criadoEm, ')
          ..write('atualizadoEm: $atualizadoEm, ')
          ..write('excluidoEm: $excluidoEm, ')
          ..write('versao: $versao, ')
          ..write('receitaId: $receitaId, ')
          ..write('tipoRefeicao: $tipoRefeicao, ')
          ..write('acao: $acao, ')
          ..write('instante: $instante, ')
          ..write('dataLocal: $dataLocal')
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
    receitaId,
    tipoRefeicao,
    acao,
    instante,
    dataLocal,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AvaliacaoReceita &&
          other.id == this.id &&
          other.criadoEm == this.criadoEm &&
          other.atualizadoEm == this.atualizadoEm &&
          other.excluidoEm == this.excluidoEm &&
          other.versao == this.versao &&
          other.receitaId == this.receitaId &&
          other.tipoRefeicao == this.tipoRefeicao &&
          other.acao == this.acao &&
          other.instante == this.instante &&
          other.dataLocal == this.dataLocal);
}

class AvaliacoesReceitaCompanion extends UpdateCompanion<AvaliacaoReceita> {
  final Value<String> id;
  final Value<DateTime> criadoEm;
  final Value<DateTime> atualizadoEm;
  final Value<DateTime?> excluidoEm;
  final Value<int> versao;
  final Value<String> receitaId;
  final Value<String> tipoRefeicao;
  final Value<String> acao;
  final Value<DateTime> instante;
  final Value<String> dataLocal;
  final Value<int> rowid;
  const AvaliacoesReceitaCompanion({
    this.id = const Value.absent(),
    this.criadoEm = const Value.absent(),
    this.atualizadoEm = const Value.absent(),
    this.excluidoEm = const Value.absent(),
    this.versao = const Value.absent(),
    this.receitaId = const Value.absent(),
    this.tipoRefeicao = const Value.absent(),
    this.acao = const Value.absent(),
    this.instante = const Value.absent(),
    this.dataLocal = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AvaliacoesReceitaCompanion.insert({
    required String id,
    required DateTime criadoEm,
    required DateTime atualizadoEm,
    this.excluidoEm = const Value.absent(),
    this.versao = const Value.absent(),
    required String receitaId,
    required String tipoRefeicao,
    required String acao,
    required DateTime instante,
    required String dataLocal,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       criadoEm = Value(criadoEm),
       atualizadoEm = Value(atualizadoEm),
       receitaId = Value(receitaId),
       tipoRefeicao = Value(tipoRefeicao),
       acao = Value(acao),
       instante = Value(instante),
       dataLocal = Value(dataLocal);
  static Insertable<AvaliacaoReceita> custom({
    Expression<String>? id,
    Expression<DateTime>? criadoEm,
    Expression<DateTime>? atualizadoEm,
    Expression<DateTime>? excluidoEm,
    Expression<int>? versao,
    Expression<String>? receitaId,
    Expression<String>? tipoRefeicao,
    Expression<String>? acao,
    Expression<DateTime>? instante,
    Expression<String>? dataLocal,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (criadoEm != null) 'criado_em': criadoEm,
      if (atualizadoEm != null) 'atualizado_em': atualizadoEm,
      if (excluidoEm != null) 'excluido_em': excluidoEm,
      if (versao != null) 'versao': versao,
      if (receitaId != null) 'receita_id': receitaId,
      if (tipoRefeicao != null) 'tipo_refeicao': tipoRefeicao,
      if (acao != null) 'acao': acao,
      if (instante != null) 'instante': instante,
      if (dataLocal != null) 'data_local': dataLocal,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AvaliacoesReceitaCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? criadoEm,
    Value<DateTime>? atualizadoEm,
    Value<DateTime?>? excluidoEm,
    Value<int>? versao,
    Value<String>? receitaId,
    Value<String>? tipoRefeicao,
    Value<String>? acao,
    Value<DateTime>? instante,
    Value<String>? dataLocal,
    Value<int>? rowid,
  }) {
    return AvaliacoesReceitaCompanion(
      id: id ?? this.id,
      criadoEm: criadoEm ?? this.criadoEm,
      atualizadoEm: atualizadoEm ?? this.atualizadoEm,
      excluidoEm: excluidoEm ?? this.excluidoEm,
      versao: versao ?? this.versao,
      receitaId: receitaId ?? this.receitaId,
      tipoRefeicao: tipoRefeicao ?? this.tipoRefeicao,
      acao: acao ?? this.acao,
      instante: instante ?? this.instante,
      dataLocal: dataLocal ?? this.dataLocal,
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
    if (receitaId.present) {
      map['receita_id'] = Variable<String>(receitaId.value);
    }
    if (tipoRefeicao.present) {
      map['tipo_refeicao'] = Variable<String>(tipoRefeicao.value);
    }
    if (acao.present) {
      map['acao'] = Variable<String>(acao.value);
    }
    if (instante.present) {
      map['instante'] = Variable<DateTime>(instante.value);
    }
    if (dataLocal.present) {
      map['data_local'] = Variable<String>(dataLocal.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AvaliacoesReceitaCompanion(')
          ..write('id: $id, ')
          ..write('criadoEm: $criadoEm, ')
          ..write('atualizadoEm: $atualizadoEm, ')
          ..write('excluidoEm: $excluidoEm, ')
          ..write('versao: $versao, ')
          ..write('receitaId: $receitaId, ')
          ..write('tipoRefeicao: $tipoRefeicao, ')
          ..write('acao: $acao, ')
          ..write('instante: $instante, ')
          ..write('dataLocal: $dataLocal, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $HabitosTable extends Habitos with TableInfo<$HabitosTable, Habito> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HabitosTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nomeMeta = const VerificationMeta('nome');
  @override
  late final GeneratedColumn<String> nome = GeneratedColumn<String>(
    'nome',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _iconeMeta = const VerificationMeta('icone');
  @override
  late final GeneratedColumn<String> icone = GeneratedColumn<String>(
    'icone',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
  static const VerificationMeta _unidadeMeta = const VerificationMeta(
    'unidade',
  );
  @override
  late final GeneratedColumn<String> unidade = GeneratedColumn<String>(
    'unidade',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _metaMeta = const VerificationMeta('meta');
  @override
  late final GeneratedColumn<double> meta = GeneratedColumn<double>(
    'meta',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _direcaoMeta = const VerificationMeta(
    'direcao',
  );
  @override
  late final GeneratedColumn<String> direcao = GeneratedColumn<String>(
    'direcao',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('no_minimo'),
  );
  static const VerificationMeta _frequenciaMeta = const VerificationMeta(
    'frequencia',
  );
  @override
  late final GeneratedColumn<String> frequencia = GeneratedColumn<String>(
    'frequencia',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('diaria'),
  );
  static const VerificationMeta _diasSemanaMeta = const VerificationMeta(
    'diasSemana',
  );
  @override
  late final GeneratedColumn<String> diasSemana = GeneratedColumn<String>(
    'dias_semana',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _vezesSemanaMeta = const VerificationMeta(
    'vezesSemana',
  );
  @override
  late final GeneratedColumn<int> vezesSemana = GeneratedColumn<int>(
    'vezes_semana',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fonteMeta = const VerificationMeta('fonte');
  @override
  late final GeneratedColumn<String> fonte = GeneratedColumn<String>(
    'fonte',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('manual'),
  );
  static const VerificationMeta _modeloMeta = const VerificationMeta('modelo');
  @override
  late final GeneratedColumn<String> modelo = GeneratedColumn<String>(
    'modelo',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _arquivadoEmMeta = const VerificationMeta(
    'arquivadoEm',
  );
  @override
  late final GeneratedColumn<DateTime> arquivadoEm = GeneratedColumn<DateTime>(
    'arquivado_em',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    criadoEm,
    atualizadoEm,
    excluidoEm,
    versao,
    nome,
    icone,
    tipo,
    unidade,
    meta,
    direcao,
    frequencia,
    diasSemana,
    vezesSemana,
    fonte,
    modelo,
    arquivadoEm,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'habitos';
  @override
  VerificationContext validateIntegrity(
    Insertable<Habito> instance, {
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
    if (data.containsKey('nome')) {
      context.handle(
        _nomeMeta,
        nome.isAcceptableOrUnknown(data['nome']!, _nomeMeta),
      );
    } else if (isInserting) {
      context.missing(_nomeMeta);
    }
    if (data.containsKey('icone')) {
      context.handle(
        _iconeMeta,
        icone.isAcceptableOrUnknown(data['icone']!, _iconeMeta),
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
    if (data.containsKey('unidade')) {
      context.handle(
        _unidadeMeta,
        unidade.isAcceptableOrUnknown(data['unidade']!, _unidadeMeta),
      );
    }
    if (data.containsKey('meta')) {
      context.handle(
        _metaMeta,
        meta.isAcceptableOrUnknown(data['meta']!, _metaMeta),
      );
    }
    if (data.containsKey('direcao')) {
      context.handle(
        _direcaoMeta,
        direcao.isAcceptableOrUnknown(data['direcao']!, _direcaoMeta),
      );
    }
    if (data.containsKey('frequencia')) {
      context.handle(
        _frequenciaMeta,
        frequencia.isAcceptableOrUnknown(data['frequencia']!, _frequenciaMeta),
      );
    }
    if (data.containsKey('dias_semana')) {
      context.handle(
        _diasSemanaMeta,
        diasSemana.isAcceptableOrUnknown(data['dias_semana']!, _diasSemanaMeta),
      );
    }
    if (data.containsKey('vezes_semana')) {
      context.handle(
        _vezesSemanaMeta,
        vezesSemana.isAcceptableOrUnknown(
          data['vezes_semana']!,
          _vezesSemanaMeta,
        ),
      );
    }
    if (data.containsKey('fonte')) {
      context.handle(
        _fonteMeta,
        fonte.isAcceptableOrUnknown(data['fonte']!, _fonteMeta),
      );
    }
    if (data.containsKey('modelo')) {
      context.handle(
        _modeloMeta,
        modelo.isAcceptableOrUnknown(data['modelo']!, _modeloMeta),
      );
    }
    if (data.containsKey('arquivado_em')) {
      context.handle(
        _arquivadoEmMeta,
        arquivadoEm.isAcceptableOrUnknown(
          data['arquivado_em']!,
          _arquivadoEmMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Habito map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Habito(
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
      nome: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nome'],
      )!,
      icone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icone'],
      ),
      tipo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tipo'],
      )!,
      unidade: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unidade'],
      ),
      meta: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}meta'],
      ),
      direcao: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}direcao'],
      )!,
      frequencia: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}frequencia'],
      )!,
      diasSemana: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dias_semana'],
      )!,
      vezesSemana: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}vezes_semana'],
      ),
      fonte: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fonte'],
      )!,
      modelo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}modelo'],
      ),
      arquivadoEm: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}arquivado_em'],
      ),
    );
  }

  @override
  $HabitosTable createAlias(String alias) {
    return $HabitosTable(attachedDatabase, alias);
  }
}

class Habito extends DataClass implements Insertable<Habito> {
  final String id;
  final DateTime criadoEm;
  final DateTime atualizadoEm;
  final DateTime? excluidoEm;
  final int versao;
  final String nome;
  final String? icone;
  final String tipo;
  final String? unidade;
  final double? meta;
  final String direcao;
  final String frequencia;
  final String diasSemana;
  final int? vezesSemana;
  final String fonte;
  final String? modelo;
  final DateTime? arquivadoEm;
  const Habito({
    required this.id,
    required this.criadoEm,
    required this.atualizadoEm,
    this.excluidoEm,
    required this.versao,
    required this.nome,
    this.icone,
    required this.tipo,
    this.unidade,
    this.meta,
    required this.direcao,
    required this.frequencia,
    required this.diasSemana,
    this.vezesSemana,
    required this.fonte,
    this.modelo,
    this.arquivadoEm,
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
    map['nome'] = Variable<String>(nome);
    if (!nullToAbsent || icone != null) {
      map['icone'] = Variable<String>(icone);
    }
    map['tipo'] = Variable<String>(tipo);
    if (!nullToAbsent || unidade != null) {
      map['unidade'] = Variable<String>(unidade);
    }
    if (!nullToAbsent || meta != null) {
      map['meta'] = Variable<double>(meta);
    }
    map['direcao'] = Variable<String>(direcao);
    map['frequencia'] = Variable<String>(frequencia);
    map['dias_semana'] = Variable<String>(diasSemana);
    if (!nullToAbsent || vezesSemana != null) {
      map['vezes_semana'] = Variable<int>(vezesSemana);
    }
    map['fonte'] = Variable<String>(fonte);
    if (!nullToAbsent || modelo != null) {
      map['modelo'] = Variable<String>(modelo);
    }
    if (!nullToAbsent || arquivadoEm != null) {
      map['arquivado_em'] = Variable<DateTime>(arquivadoEm);
    }
    return map;
  }

  HabitosCompanion toCompanion(bool nullToAbsent) {
    return HabitosCompanion(
      id: Value(id),
      criadoEm: Value(criadoEm),
      atualizadoEm: Value(atualizadoEm),
      excluidoEm: excluidoEm == null && nullToAbsent
          ? const Value.absent()
          : Value(excluidoEm),
      versao: Value(versao),
      nome: Value(nome),
      icone: icone == null && nullToAbsent
          ? const Value.absent()
          : Value(icone),
      tipo: Value(tipo),
      unidade: unidade == null && nullToAbsent
          ? const Value.absent()
          : Value(unidade),
      meta: meta == null && nullToAbsent ? const Value.absent() : Value(meta),
      direcao: Value(direcao),
      frequencia: Value(frequencia),
      diasSemana: Value(diasSemana),
      vezesSemana: vezesSemana == null && nullToAbsent
          ? const Value.absent()
          : Value(vezesSemana),
      fonte: Value(fonte),
      modelo: modelo == null && nullToAbsent
          ? const Value.absent()
          : Value(modelo),
      arquivadoEm: arquivadoEm == null && nullToAbsent
          ? const Value.absent()
          : Value(arquivadoEm),
    );
  }

  factory Habito.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Habito(
      id: serializer.fromJson<String>(json['id']),
      criadoEm: serializer.fromJson<DateTime>(json['criadoEm']),
      atualizadoEm: serializer.fromJson<DateTime>(json['atualizadoEm']),
      excluidoEm: serializer.fromJson<DateTime?>(json['excluidoEm']),
      versao: serializer.fromJson<int>(json['versao']),
      nome: serializer.fromJson<String>(json['nome']),
      icone: serializer.fromJson<String?>(json['icone']),
      tipo: serializer.fromJson<String>(json['tipo']),
      unidade: serializer.fromJson<String?>(json['unidade']),
      meta: serializer.fromJson<double?>(json['meta']),
      direcao: serializer.fromJson<String>(json['direcao']),
      frequencia: serializer.fromJson<String>(json['frequencia']),
      diasSemana: serializer.fromJson<String>(json['diasSemana']),
      vezesSemana: serializer.fromJson<int?>(json['vezesSemana']),
      fonte: serializer.fromJson<String>(json['fonte']),
      modelo: serializer.fromJson<String?>(json['modelo']),
      arquivadoEm: serializer.fromJson<DateTime?>(json['arquivadoEm']),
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
      'nome': serializer.toJson<String>(nome),
      'icone': serializer.toJson<String?>(icone),
      'tipo': serializer.toJson<String>(tipo),
      'unidade': serializer.toJson<String?>(unidade),
      'meta': serializer.toJson<double?>(meta),
      'direcao': serializer.toJson<String>(direcao),
      'frequencia': serializer.toJson<String>(frequencia),
      'diasSemana': serializer.toJson<String>(diasSemana),
      'vezesSemana': serializer.toJson<int?>(vezesSemana),
      'fonte': serializer.toJson<String>(fonte),
      'modelo': serializer.toJson<String?>(modelo),
      'arquivadoEm': serializer.toJson<DateTime?>(arquivadoEm),
    };
  }

  Habito copyWith({
    String? id,
    DateTime? criadoEm,
    DateTime? atualizadoEm,
    Value<DateTime?> excluidoEm = const Value.absent(),
    int? versao,
    String? nome,
    Value<String?> icone = const Value.absent(),
    String? tipo,
    Value<String?> unidade = const Value.absent(),
    Value<double?> meta = const Value.absent(),
    String? direcao,
    String? frequencia,
    String? diasSemana,
    Value<int?> vezesSemana = const Value.absent(),
    String? fonte,
    Value<String?> modelo = const Value.absent(),
    Value<DateTime?> arquivadoEm = const Value.absent(),
  }) => Habito(
    id: id ?? this.id,
    criadoEm: criadoEm ?? this.criadoEm,
    atualizadoEm: atualizadoEm ?? this.atualizadoEm,
    excluidoEm: excluidoEm.present ? excluidoEm.value : this.excluidoEm,
    versao: versao ?? this.versao,
    nome: nome ?? this.nome,
    icone: icone.present ? icone.value : this.icone,
    tipo: tipo ?? this.tipo,
    unidade: unidade.present ? unidade.value : this.unidade,
    meta: meta.present ? meta.value : this.meta,
    direcao: direcao ?? this.direcao,
    frequencia: frequencia ?? this.frequencia,
    diasSemana: diasSemana ?? this.diasSemana,
    vezesSemana: vezesSemana.present ? vezesSemana.value : this.vezesSemana,
    fonte: fonte ?? this.fonte,
    modelo: modelo.present ? modelo.value : this.modelo,
    arquivadoEm: arquivadoEm.present ? arquivadoEm.value : this.arquivadoEm,
  );
  Habito copyWithCompanion(HabitosCompanion data) {
    return Habito(
      id: data.id.present ? data.id.value : this.id,
      criadoEm: data.criadoEm.present ? data.criadoEm.value : this.criadoEm,
      atualizadoEm: data.atualizadoEm.present
          ? data.atualizadoEm.value
          : this.atualizadoEm,
      excluidoEm: data.excluidoEm.present
          ? data.excluidoEm.value
          : this.excluidoEm,
      versao: data.versao.present ? data.versao.value : this.versao,
      nome: data.nome.present ? data.nome.value : this.nome,
      icone: data.icone.present ? data.icone.value : this.icone,
      tipo: data.tipo.present ? data.tipo.value : this.tipo,
      unidade: data.unidade.present ? data.unidade.value : this.unidade,
      meta: data.meta.present ? data.meta.value : this.meta,
      direcao: data.direcao.present ? data.direcao.value : this.direcao,
      frequencia: data.frequencia.present
          ? data.frequencia.value
          : this.frequencia,
      diasSemana: data.diasSemana.present
          ? data.diasSemana.value
          : this.diasSemana,
      vezesSemana: data.vezesSemana.present
          ? data.vezesSemana.value
          : this.vezesSemana,
      fonte: data.fonte.present ? data.fonte.value : this.fonte,
      modelo: data.modelo.present ? data.modelo.value : this.modelo,
      arquivadoEm: data.arquivadoEm.present
          ? data.arquivadoEm.value
          : this.arquivadoEm,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Habito(')
          ..write('id: $id, ')
          ..write('criadoEm: $criadoEm, ')
          ..write('atualizadoEm: $atualizadoEm, ')
          ..write('excluidoEm: $excluidoEm, ')
          ..write('versao: $versao, ')
          ..write('nome: $nome, ')
          ..write('icone: $icone, ')
          ..write('tipo: $tipo, ')
          ..write('unidade: $unidade, ')
          ..write('meta: $meta, ')
          ..write('direcao: $direcao, ')
          ..write('frequencia: $frequencia, ')
          ..write('diasSemana: $diasSemana, ')
          ..write('vezesSemana: $vezesSemana, ')
          ..write('fonte: $fonte, ')
          ..write('modelo: $modelo, ')
          ..write('arquivadoEm: $arquivadoEm')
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
    nome,
    icone,
    tipo,
    unidade,
    meta,
    direcao,
    frequencia,
    diasSemana,
    vezesSemana,
    fonte,
    modelo,
    arquivadoEm,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Habito &&
          other.id == this.id &&
          other.criadoEm == this.criadoEm &&
          other.atualizadoEm == this.atualizadoEm &&
          other.excluidoEm == this.excluidoEm &&
          other.versao == this.versao &&
          other.nome == this.nome &&
          other.icone == this.icone &&
          other.tipo == this.tipo &&
          other.unidade == this.unidade &&
          other.meta == this.meta &&
          other.direcao == this.direcao &&
          other.frequencia == this.frequencia &&
          other.diasSemana == this.diasSemana &&
          other.vezesSemana == this.vezesSemana &&
          other.fonte == this.fonte &&
          other.modelo == this.modelo &&
          other.arquivadoEm == this.arquivadoEm);
}

class HabitosCompanion extends UpdateCompanion<Habito> {
  final Value<String> id;
  final Value<DateTime> criadoEm;
  final Value<DateTime> atualizadoEm;
  final Value<DateTime?> excluidoEm;
  final Value<int> versao;
  final Value<String> nome;
  final Value<String?> icone;
  final Value<String> tipo;
  final Value<String?> unidade;
  final Value<double?> meta;
  final Value<String> direcao;
  final Value<String> frequencia;
  final Value<String> diasSemana;
  final Value<int?> vezesSemana;
  final Value<String> fonte;
  final Value<String?> modelo;
  final Value<DateTime?> arquivadoEm;
  final Value<int> rowid;
  const HabitosCompanion({
    this.id = const Value.absent(),
    this.criadoEm = const Value.absent(),
    this.atualizadoEm = const Value.absent(),
    this.excluidoEm = const Value.absent(),
    this.versao = const Value.absent(),
    this.nome = const Value.absent(),
    this.icone = const Value.absent(),
    this.tipo = const Value.absent(),
    this.unidade = const Value.absent(),
    this.meta = const Value.absent(),
    this.direcao = const Value.absent(),
    this.frequencia = const Value.absent(),
    this.diasSemana = const Value.absent(),
    this.vezesSemana = const Value.absent(),
    this.fonte = const Value.absent(),
    this.modelo = const Value.absent(),
    this.arquivadoEm = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  HabitosCompanion.insert({
    required String id,
    required DateTime criadoEm,
    required DateTime atualizadoEm,
    this.excluidoEm = const Value.absent(),
    this.versao = const Value.absent(),
    required String nome,
    this.icone = const Value.absent(),
    required String tipo,
    this.unidade = const Value.absent(),
    this.meta = const Value.absent(),
    this.direcao = const Value.absent(),
    this.frequencia = const Value.absent(),
    this.diasSemana = const Value.absent(),
    this.vezesSemana = const Value.absent(),
    this.fonte = const Value.absent(),
    this.modelo = const Value.absent(),
    this.arquivadoEm = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       criadoEm = Value(criadoEm),
       atualizadoEm = Value(atualizadoEm),
       nome = Value(nome),
       tipo = Value(tipo);
  static Insertable<Habito> custom({
    Expression<String>? id,
    Expression<DateTime>? criadoEm,
    Expression<DateTime>? atualizadoEm,
    Expression<DateTime>? excluidoEm,
    Expression<int>? versao,
    Expression<String>? nome,
    Expression<String>? icone,
    Expression<String>? tipo,
    Expression<String>? unidade,
    Expression<double>? meta,
    Expression<String>? direcao,
    Expression<String>? frequencia,
    Expression<String>? diasSemana,
    Expression<int>? vezesSemana,
    Expression<String>? fonte,
    Expression<String>? modelo,
    Expression<DateTime>? arquivadoEm,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (criadoEm != null) 'criado_em': criadoEm,
      if (atualizadoEm != null) 'atualizado_em': atualizadoEm,
      if (excluidoEm != null) 'excluido_em': excluidoEm,
      if (versao != null) 'versao': versao,
      if (nome != null) 'nome': nome,
      if (icone != null) 'icone': icone,
      if (tipo != null) 'tipo': tipo,
      if (unidade != null) 'unidade': unidade,
      if (meta != null) 'meta': meta,
      if (direcao != null) 'direcao': direcao,
      if (frequencia != null) 'frequencia': frequencia,
      if (diasSemana != null) 'dias_semana': diasSemana,
      if (vezesSemana != null) 'vezes_semana': vezesSemana,
      if (fonte != null) 'fonte': fonte,
      if (modelo != null) 'modelo': modelo,
      if (arquivadoEm != null) 'arquivado_em': arquivadoEm,
      if (rowid != null) 'rowid': rowid,
    });
  }

  HabitosCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? criadoEm,
    Value<DateTime>? atualizadoEm,
    Value<DateTime?>? excluidoEm,
    Value<int>? versao,
    Value<String>? nome,
    Value<String?>? icone,
    Value<String>? tipo,
    Value<String?>? unidade,
    Value<double?>? meta,
    Value<String>? direcao,
    Value<String>? frequencia,
    Value<String>? diasSemana,
    Value<int?>? vezesSemana,
    Value<String>? fonte,
    Value<String?>? modelo,
    Value<DateTime?>? arquivadoEm,
    Value<int>? rowid,
  }) {
    return HabitosCompanion(
      id: id ?? this.id,
      criadoEm: criadoEm ?? this.criadoEm,
      atualizadoEm: atualizadoEm ?? this.atualizadoEm,
      excluidoEm: excluidoEm ?? this.excluidoEm,
      versao: versao ?? this.versao,
      nome: nome ?? this.nome,
      icone: icone ?? this.icone,
      tipo: tipo ?? this.tipo,
      unidade: unidade ?? this.unidade,
      meta: meta ?? this.meta,
      direcao: direcao ?? this.direcao,
      frequencia: frequencia ?? this.frequencia,
      diasSemana: diasSemana ?? this.diasSemana,
      vezesSemana: vezesSemana ?? this.vezesSemana,
      fonte: fonte ?? this.fonte,
      modelo: modelo ?? this.modelo,
      arquivadoEm: arquivadoEm ?? this.arquivadoEm,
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
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    if (icone.present) {
      map['icone'] = Variable<String>(icone.value);
    }
    if (tipo.present) {
      map['tipo'] = Variable<String>(tipo.value);
    }
    if (unidade.present) {
      map['unidade'] = Variable<String>(unidade.value);
    }
    if (meta.present) {
      map['meta'] = Variable<double>(meta.value);
    }
    if (direcao.present) {
      map['direcao'] = Variable<String>(direcao.value);
    }
    if (frequencia.present) {
      map['frequencia'] = Variable<String>(frequencia.value);
    }
    if (diasSemana.present) {
      map['dias_semana'] = Variable<String>(diasSemana.value);
    }
    if (vezesSemana.present) {
      map['vezes_semana'] = Variable<int>(vezesSemana.value);
    }
    if (fonte.present) {
      map['fonte'] = Variable<String>(fonte.value);
    }
    if (modelo.present) {
      map['modelo'] = Variable<String>(modelo.value);
    }
    if (arquivadoEm.present) {
      map['arquivado_em'] = Variable<DateTime>(arquivadoEm.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HabitosCompanion(')
          ..write('id: $id, ')
          ..write('criadoEm: $criadoEm, ')
          ..write('atualizadoEm: $atualizadoEm, ')
          ..write('excluidoEm: $excluidoEm, ')
          ..write('versao: $versao, ')
          ..write('nome: $nome, ')
          ..write('icone: $icone, ')
          ..write('tipo: $tipo, ')
          ..write('unidade: $unidade, ')
          ..write('meta: $meta, ')
          ..write('direcao: $direcao, ')
          ..write('frequencia: $frequencia, ')
          ..write('diasSemana: $diasSemana, ')
          ..write('vezesSemana: $vezesSemana, ')
          ..write('fonte: $fonte, ')
          ..write('modelo: $modelo, ')
          ..write('arquivadoEm: $arquivadoEm, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RegistrosHabitoTable extends RegistrosHabito
    with TableInfo<$RegistrosHabitoTable, RegistroHabito> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RegistrosHabitoTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _habitoIdMeta = const VerificationMeta(
    'habitoId',
  );
  @override
  late final GeneratedColumn<String> habitoId = GeneratedColumn<String>(
    'habito_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES habitos (id)',
    ),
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
  static const VerificationMeta _valorMeta = const VerificationMeta('valor');
  @override
  late final GeneratedColumn<double> valor = GeneratedColumn<double>(
    'valor',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _metaVigenteMeta = const VerificationMeta(
    'metaVigente',
  );
  @override
  late final GeneratedColumn<double> metaVigente = GeneratedColumn<double>(
    'meta_vigente',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _origemMeta = const VerificationMeta('origem');
  @override
  late final GeneratedColumn<String> origem = GeneratedColumn<String>(
    'origem',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('usuario'),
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
  static const VerificationMeta _fusoMeta = const VerificationMeta('fuso');
  @override
  late final GeneratedColumn<String> fuso = GeneratedColumn<String>(
    'fuso',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    criadoEm,
    atualizadoEm,
    excluidoEm,
    versao,
    habitoId,
    dataLocal,
    valor,
    metaVigente,
    origem,
    instante,
    fuso,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'registros_habito';
  @override
  VerificationContext validateIntegrity(
    Insertable<RegistroHabito> instance, {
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
    if (data.containsKey('habito_id')) {
      context.handle(
        _habitoIdMeta,
        habitoId.isAcceptableOrUnknown(data['habito_id']!, _habitoIdMeta),
      );
    } else if (isInserting) {
      context.missing(_habitoIdMeta);
    }
    if (data.containsKey('data_local')) {
      context.handle(
        _dataLocalMeta,
        dataLocal.isAcceptableOrUnknown(data['data_local']!, _dataLocalMeta),
      );
    } else if (isInserting) {
      context.missing(_dataLocalMeta);
    }
    if (data.containsKey('valor')) {
      context.handle(
        _valorMeta,
        valor.isAcceptableOrUnknown(data['valor']!, _valorMeta),
      );
    } else if (isInserting) {
      context.missing(_valorMeta);
    }
    if (data.containsKey('meta_vigente')) {
      context.handle(
        _metaVigenteMeta,
        metaVigente.isAcceptableOrUnknown(
          data['meta_vigente']!,
          _metaVigenteMeta,
        ),
      );
    }
    if (data.containsKey('origem')) {
      context.handle(
        _origemMeta,
        origem.isAcceptableOrUnknown(data['origem']!, _origemMeta),
      );
    }
    if (data.containsKey('instante')) {
      context.handle(
        _instanteMeta,
        instante.isAcceptableOrUnknown(data['instante']!, _instanteMeta),
      );
    } else if (isInserting) {
      context.missing(_instanteMeta);
    }
    if (data.containsKey('fuso')) {
      context.handle(
        _fusoMeta,
        fuso.isAcceptableOrUnknown(data['fuso']!, _fusoMeta),
      );
    } else if (isInserting) {
      context.missing(_fusoMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RegistroHabito map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RegistroHabito(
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
      habitoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}habito_id'],
      )!,
      dataLocal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}data_local'],
      )!,
      valor: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}valor'],
      )!,
      metaVigente: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}meta_vigente'],
      ),
      origem: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}origem'],
      )!,
      instante: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}instante'],
      )!,
      fuso: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fuso'],
      )!,
    );
  }

  @override
  $RegistrosHabitoTable createAlias(String alias) {
    return $RegistrosHabitoTable(attachedDatabase, alias);
  }
}

class RegistroHabito extends DataClass implements Insertable<RegistroHabito> {
  final String id;
  final DateTime criadoEm;
  final DateTime atualizadoEm;
  final DateTime? excluidoEm;
  final int versao;
  final String habitoId;
  final String dataLocal;
  final double valor;
  final double? metaVigente;
  final String origem;
  final DateTime instante;
  final String fuso;
  const RegistroHabito({
    required this.id,
    required this.criadoEm,
    required this.atualizadoEm,
    this.excluidoEm,
    required this.versao,
    required this.habitoId,
    required this.dataLocal,
    required this.valor,
    this.metaVigente,
    required this.origem,
    required this.instante,
    required this.fuso,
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
    map['habito_id'] = Variable<String>(habitoId);
    map['data_local'] = Variable<String>(dataLocal);
    map['valor'] = Variable<double>(valor);
    if (!nullToAbsent || metaVigente != null) {
      map['meta_vigente'] = Variable<double>(metaVigente);
    }
    map['origem'] = Variable<String>(origem);
    map['instante'] = Variable<DateTime>(instante);
    map['fuso'] = Variable<String>(fuso);
    return map;
  }

  RegistrosHabitoCompanion toCompanion(bool nullToAbsent) {
    return RegistrosHabitoCompanion(
      id: Value(id),
      criadoEm: Value(criadoEm),
      atualizadoEm: Value(atualizadoEm),
      excluidoEm: excluidoEm == null && nullToAbsent
          ? const Value.absent()
          : Value(excluidoEm),
      versao: Value(versao),
      habitoId: Value(habitoId),
      dataLocal: Value(dataLocal),
      valor: Value(valor),
      metaVigente: metaVigente == null && nullToAbsent
          ? const Value.absent()
          : Value(metaVigente),
      origem: Value(origem),
      instante: Value(instante),
      fuso: Value(fuso),
    );
  }

  factory RegistroHabito.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RegistroHabito(
      id: serializer.fromJson<String>(json['id']),
      criadoEm: serializer.fromJson<DateTime>(json['criadoEm']),
      atualizadoEm: serializer.fromJson<DateTime>(json['atualizadoEm']),
      excluidoEm: serializer.fromJson<DateTime?>(json['excluidoEm']),
      versao: serializer.fromJson<int>(json['versao']),
      habitoId: serializer.fromJson<String>(json['habitoId']),
      dataLocal: serializer.fromJson<String>(json['dataLocal']),
      valor: serializer.fromJson<double>(json['valor']),
      metaVigente: serializer.fromJson<double?>(json['metaVigente']),
      origem: serializer.fromJson<String>(json['origem']),
      instante: serializer.fromJson<DateTime>(json['instante']),
      fuso: serializer.fromJson<String>(json['fuso']),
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
      'habitoId': serializer.toJson<String>(habitoId),
      'dataLocal': serializer.toJson<String>(dataLocal),
      'valor': serializer.toJson<double>(valor),
      'metaVigente': serializer.toJson<double?>(metaVigente),
      'origem': serializer.toJson<String>(origem),
      'instante': serializer.toJson<DateTime>(instante),
      'fuso': serializer.toJson<String>(fuso),
    };
  }

  RegistroHabito copyWith({
    String? id,
    DateTime? criadoEm,
    DateTime? atualizadoEm,
    Value<DateTime?> excluidoEm = const Value.absent(),
    int? versao,
    String? habitoId,
    String? dataLocal,
    double? valor,
    Value<double?> metaVigente = const Value.absent(),
    String? origem,
    DateTime? instante,
    String? fuso,
  }) => RegistroHabito(
    id: id ?? this.id,
    criadoEm: criadoEm ?? this.criadoEm,
    atualizadoEm: atualizadoEm ?? this.atualizadoEm,
    excluidoEm: excluidoEm.present ? excluidoEm.value : this.excluidoEm,
    versao: versao ?? this.versao,
    habitoId: habitoId ?? this.habitoId,
    dataLocal: dataLocal ?? this.dataLocal,
    valor: valor ?? this.valor,
    metaVigente: metaVigente.present ? metaVigente.value : this.metaVigente,
    origem: origem ?? this.origem,
    instante: instante ?? this.instante,
    fuso: fuso ?? this.fuso,
  );
  RegistroHabito copyWithCompanion(RegistrosHabitoCompanion data) {
    return RegistroHabito(
      id: data.id.present ? data.id.value : this.id,
      criadoEm: data.criadoEm.present ? data.criadoEm.value : this.criadoEm,
      atualizadoEm: data.atualizadoEm.present
          ? data.atualizadoEm.value
          : this.atualizadoEm,
      excluidoEm: data.excluidoEm.present
          ? data.excluidoEm.value
          : this.excluidoEm,
      versao: data.versao.present ? data.versao.value : this.versao,
      habitoId: data.habitoId.present ? data.habitoId.value : this.habitoId,
      dataLocal: data.dataLocal.present ? data.dataLocal.value : this.dataLocal,
      valor: data.valor.present ? data.valor.value : this.valor,
      metaVigente: data.metaVigente.present
          ? data.metaVigente.value
          : this.metaVigente,
      origem: data.origem.present ? data.origem.value : this.origem,
      instante: data.instante.present ? data.instante.value : this.instante,
      fuso: data.fuso.present ? data.fuso.value : this.fuso,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RegistroHabito(')
          ..write('id: $id, ')
          ..write('criadoEm: $criadoEm, ')
          ..write('atualizadoEm: $atualizadoEm, ')
          ..write('excluidoEm: $excluidoEm, ')
          ..write('versao: $versao, ')
          ..write('habitoId: $habitoId, ')
          ..write('dataLocal: $dataLocal, ')
          ..write('valor: $valor, ')
          ..write('metaVigente: $metaVigente, ')
          ..write('origem: $origem, ')
          ..write('instante: $instante, ')
          ..write('fuso: $fuso')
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
    habitoId,
    dataLocal,
    valor,
    metaVigente,
    origem,
    instante,
    fuso,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RegistroHabito &&
          other.id == this.id &&
          other.criadoEm == this.criadoEm &&
          other.atualizadoEm == this.atualizadoEm &&
          other.excluidoEm == this.excluidoEm &&
          other.versao == this.versao &&
          other.habitoId == this.habitoId &&
          other.dataLocal == this.dataLocal &&
          other.valor == this.valor &&
          other.metaVigente == this.metaVigente &&
          other.origem == this.origem &&
          other.instante == this.instante &&
          other.fuso == this.fuso);
}

class RegistrosHabitoCompanion extends UpdateCompanion<RegistroHabito> {
  final Value<String> id;
  final Value<DateTime> criadoEm;
  final Value<DateTime> atualizadoEm;
  final Value<DateTime?> excluidoEm;
  final Value<int> versao;
  final Value<String> habitoId;
  final Value<String> dataLocal;
  final Value<double> valor;
  final Value<double?> metaVigente;
  final Value<String> origem;
  final Value<DateTime> instante;
  final Value<String> fuso;
  final Value<int> rowid;
  const RegistrosHabitoCompanion({
    this.id = const Value.absent(),
    this.criadoEm = const Value.absent(),
    this.atualizadoEm = const Value.absent(),
    this.excluidoEm = const Value.absent(),
    this.versao = const Value.absent(),
    this.habitoId = const Value.absent(),
    this.dataLocal = const Value.absent(),
    this.valor = const Value.absent(),
    this.metaVigente = const Value.absent(),
    this.origem = const Value.absent(),
    this.instante = const Value.absent(),
    this.fuso = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RegistrosHabitoCompanion.insert({
    required String id,
    required DateTime criadoEm,
    required DateTime atualizadoEm,
    this.excluidoEm = const Value.absent(),
    this.versao = const Value.absent(),
    required String habitoId,
    required String dataLocal,
    required double valor,
    this.metaVigente = const Value.absent(),
    this.origem = const Value.absent(),
    required DateTime instante,
    required String fuso,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       criadoEm = Value(criadoEm),
       atualizadoEm = Value(atualizadoEm),
       habitoId = Value(habitoId),
       dataLocal = Value(dataLocal),
       valor = Value(valor),
       instante = Value(instante),
       fuso = Value(fuso);
  static Insertable<RegistroHabito> custom({
    Expression<String>? id,
    Expression<DateTime>? criadoEm,
    Expression<DateTime>? atualizadoEm,
    Expression<DateTime>? excluidoEm,
    Expression<int>? versao,
    Expression<String>? habitoId,
    Expression<String>? dataLocal,
    Expression<double>? valor,
    Expression<double>? metaVigente,
    Expression<String>? origem,
    Expression<DateTime>? instante,
    Expression<String>? fuso,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (criadoEm != null) 'criado_em': criadoEm,
      if (atualizadoEm != null) 'atualizado_em': atualizadoEm,
      if (excluidoEm != null) 'excluido_em': excluidoEm,
      if (versao != null) 'versao': versao,
      if (habitoId != null) 'habito_id': habitoId,
      if (dataLocal != null) 'data_local': dataLocal,
      if (valor != null) 'valor': valor,
      if (metaVigente != null) 'meta_vigente': metaVigente,
      if (origem != null) 'origem': origem,
      if (instante != null) 'instante': instante,
      if (fuso != null) 'fuso': fuso,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RegistrosHabitoCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? criadoEm,
    Value<DateTime>? atualizadoEm,
    Value<DateTime?>? excluidoEm,
    Value<int>? versao,
    Value<String>? habitoId,
    Value<String>? dataLocal,
    Value<double>? valor,
    Value<double?>? metaVigente,
    Value<String>? origem,
    Value<DateTime>? instante,
    Value<String>? fuso,
    Value<int>? rowid,
  }) {
    return RegistrosHabitoCompanion(
      id: id ?? this.id,
      criadoEm: criadoEm ?? this.criadoEm,
      atualizadoEm: atualizadoEm ?? this.atualizadoEm,
      excluidoEm: excluidoEm ?? this.excluidoEm,
      versao: versao ?? this.versao,
      habitoId: habitoId ?? this.habitoId,
      dataLocal: dataLocal ?? this.dataLocal,
      valor: valor ?? this.valor,
      metaVigente: metaVigente ?? this.metaVigente,
      origem: origem ?? this.origem,
      instante: instante ?? this.instante,
      fuso: fuso ?? this.fuso,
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
    if (habitoId.present) {
      map['habito_id'] = Variable<String>(habitoId.value);
    }
    if (dataLocal.present) {
      map['data_local'] = Variable<String>(dataLocal.value);
    }
    if (valor.present) {
      map['valor'] = Variable<double>(valor.value);
    }
    if (metaVigente.present) {
      map['meta_vigente'] = Variable<double>(metaVigente.value);
    }
    if (origem.present) {
      map['origem'] = Variable<String>(origem.value);
    }
    if (instante.present) {
      map['instante'] = Variable<DateTime>(instante.value);
    }
    if (fuso.present) {
      map['fuso'] = Variable<String>(fuso.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RegistrosHabitoCompanion(')
          ..write('id: $id, ')
          ..write('criadoEm: $criadoEm, ')
          ..write('atualizadoEm: $atualizadoEm, ')
          ..write('excluidoEm: $excluidoEm, ')
          ..write('versao: $versao, ')
          ..write('habitoId: $habitoId, ')
          ..write('dataLocal: $dataLocal, ')
          ..write('valor: $valor, ')
          ..write('metaVigente: $metaVigente, ')
          ..write('origem: $origem, ')
          ..write('instante: $instante, ')
          ..write('fuso: $fuso, ')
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
  late final $ExerciciosTable exercicios = $ExerciciosTable(this);
  late final $ModelosTreinoTable modelosTreino = $ModelosTreinoTable(this);
  late final $ItensModeloTable itensModelo = $ItensModeloTable(this);
  late final $SessoesTreinoTable sessoesTreino = $SessoesTreinoTable(this);
  late final $SeriesTable series = $SeriesTable(this);
  late final $ReceitasTable receitas = $ReceitasTable(this);
  late final $IngredientesReceitaTable ingredientesReceita =
      $IngredientesReceitaTable(this);
  late final $PreferenciasTable preferencias = $PreferenciasTable(this);
  late final $AvaliacoesReceitaTable avaliacoesReceita =
      $AvaliacoesReceitaTable(this);
  late final $HabitosTable habitos = $HabitosTable(this);
  late final $RegistrosHabitoTable registrosHabito = $RegistrosHabitoTable(
    this,
  );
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
  late final Index exercicioNome = Index(
    'exercicio_nome',
    'CREATE INDEX exercicio_nome ON exercicios (nome)',
  );
  late final Index itemModeloModelo = Index(
    'item_modelo_modelo',
    'CREATE INDEX item_modelo_modelo ON itens_modelo (modelo_id)',
  );
  late final Index sessaoDataLocal = Index(
    'sessao_data_local',
    'CREATE INDEX sessao_data_local ON sessoes_treino (data_local)',
  );
  late final Index serieSessao = Index(
    'serie_sessao',
    'CREATE INDEX serie_sessao ON series (sessao_id)',
  );
  late final Index serieExercicio = Index(
    'serie_exercicio',
    'CREATE INDEX serie_exercicio ON series (exercicio_id)',
  );
  late final Index receitaNome = Index(
    'receita_nome',
    'CREATE INDEX receita_nome ON receitas (nome)',
  );
  late final Index ingredienteReceitaReceita = Index(
    'ingrediente_receita_receita',
    'CREATE INDEX ingrediente_receita_receita ON ingredientes_receita (receita_id)',
  );
  late final Index avaliacaoReceitaChave = Index(
    'avaliacao_receita_chave',
    'CREATE INDEX avaliacao_receita_chave ON avaliacoes_receita (receita_id, tipo_refeicao, data_local)',
  );
  late final Index registroHabitoChave = Index(
    'registro_habito_chave',
    'CREATE INDEX registro_habito_chave ON registros_habito (habito_id, data_local)',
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
    exercicios,
    modelosTreino,
    itensModelo,
    sessoesTreino,
    series,
    receitas,
    ingredientesReceita,
    preferencias,
    avaliacoesReceita,
    habitos,
    registrosHabito,
    vinculoHcId,
    alimentoCodigoBarras,
    alimentoNome,
    porcaoAlimento,
    metaVigenteDesde,
    refeicaoDataLocal,
    registroRefeicao,
    exercicioNome,
    itemModeloModelo,
    sessaoDataLocal,
    serieSessao,
    serieExercicio,
    receitaNome,
    ingredienteReceitaReceita,
    avaliacaoReceitaChave,
    registroHabitoChave,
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
  Value<String?> nomeCurto,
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
  Value<String?> nomeCurto,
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

  ColumnFilters<String> get nomeCurto => $composableBuilder(
    column: $table.nomeCurto,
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

  ColumnOrderings<String> get nomeCurto => $composableBuilder(
    column: $table.nomeCurto,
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

  GeneratedColumn<String> get nomeCurto =>
      $composableBuilder(column: $table.nomeCurto, builder: (column) => column);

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
                Value<String?> nomeCurto = const Value.absent(),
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
                nomeCurto: nomeCurto,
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
                Value<String?> nomeCurto = const Value.absent(),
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
                nomeCurto: nomeCurto,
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
typedef $$ExerciciosTableCreateCompanionBuilder = ExerciciosCompanion Function({
  required String id,
  required DateTime criadoEm,
  required DateTime atualizadoEm,
  Value<DateTime?> excluidoEm,
  Value<int> versao,
  required String origem,
  Value<String?> origemId,
  required String nome,
  Value<String?> nomeOriginal,
  required String tipo,
  Value<String?> equipamento,
  Value<String> musculosPrimarios,
  Value<String> musculosSecundarios,
  Value<String?> instrucoes,
  Value<bool> oculto,
  Value<int?> descansoS,
  Value<String?> termosBusca,
  Value<String?> versaoCatalogo,
  Value<int> rowid,
});
typedef $$ExerciciosTableUpdateCompanionBuilder = ExerciciosCompanion Function({
  Value<String> id,
  Value<DateTime> criadoEm,
  Value<DateTime> atualizadoEm,
  Value<DateTime?> excluidoEm,
  Value<int> versao,
  Value<String> origem,
  Value<String?> origemId,
  Value<String> nome,
  Value<String?> nomeOriginal,
  Value<String> tipo,
  Value<String?> equipamento,
  Value<String> musculosPrimarios,
  Value<String> musculosSecundarios,
  Value<String?> instrucoes,
  Value<bool> oculto,
  Value<int?> descansoS,
  Value<String?> termosBusca,
  Value<String?> versaoCatalogo,
  Value<int> rowid,
});

final class $$ExerciciosTableReferences
    extends BaseReferences<_$Banco, $ExerciciosTable, Exercicio> {
  $$ExerciciosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$ItensModeloTable, List<ItemModelo>>
  _itensModeloRefsTable(_$Banco db) => MultiTypedResultKey.fromTable(
    db.itensModelo,
    aliasName: 'exercicios__id__itens_modelo__exercicio_id',
  );

  $$ItensModeloTableProcessedTableManager get itensModeloRefs {
    final manager = $$ItensModeloTableTableManager(
      $_db,
      $_db.itensModelo,
    ).filter((f) => f.exercicioId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_itensModeloRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SeriesTable, List<Serie>> _seriesRefsTable(
    _$Banco db,
  ) => MultiTypedResultKey.fromTable(
    db.series,
    aliasName: 'exercicios__id__series__exercicio_id',
  );

  $$SeriesTableProcessedTableManager get seriesRefs {
    final manager = $$SeriesTableTableManager(
      $_db,
      $_db.series,
    ).filter((f) => f.exercicioId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_seriesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ExerciciosTableFilterComposer
    extends Composer<_$Banco, $ExerciciosTable> {
  $$ExerciciosTableFilterComposer({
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

  ColumnFilters<String> get nomeOriginal => $composableBuilder(
    column: $table.nomeOriginal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get equipamento => $composableBuilder(
    column: $table.equipamento,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get musculosPrimarios => $composableBuilder(
    column: $table.musculosPrimarios,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get musculosSecundarios => $composableBuilder(
    column: $table.musculosSecundarios,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get instrucoes => $composableBuilder(
    column: $table.instrucoes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get oculto => $composableBuilder(
    column: $table.oculto,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get descansoS => $composableBuilder(
    column: $table.descansoS,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get termosBusca => $composableBuilder(
    column: $table.termosBusca,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get versaoCatalogo => $composableBuilder(
    column: $table.versaoCatalogo,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> itensModeloRefs(
    Expression<bool> Function($$ItensModeloTableFilterComposer f) f,
  ) {
    final $$ItensModeloTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.itensModelo,
      getReferencedColumn: (t) => t.exercicioId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ItensModeloTableFilterComposer(
            $db: $db,
            $table: $db.itensModelo,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> seriesRefs(
    Expression<bool> Function($$SeriesTableFilterComposer f) f,
  ) {
    final $$SeriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.series,
      getReferencedColumn: (t) => t.exercicioId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SeriesTableFilterComposer(
            $db: $db,
            $table: $db.series,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ExerciciosTableOrderingComposer
    extends Composer<_$Banco, $ExerciciosTable> {
  $$ExerciciosTableOrderingComposer({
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

  ColumnOrderings<String> get nomeOriginal => $composableBuilder(
    column: $table.nomeOriginal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get equipamento => $composableBuilder(
    column: $table.equipamento,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get musculosPrimarios => $composableBuilder(
    column: $table.musculosPrimarios,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get musculosSecundarios => $composableBuilder(
    column: $table.musculosSecundarios,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get instrucoes => $composableBuilder(
    column: $table.instrucoes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get oculto => $composableBuilder(
    column: $table.oculto,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get descansoS => $composableBuilder(
    column: $table.descansoS,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get termosBusca => $composableBuilder(
    column: $table.termosBusca,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get versaoCatalogo => $composableBuilder(
    column: $table.versaoCatalogo,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ExerciciosTableAnnotationComposer
    extends Composer<_$Banco, $ExerciciosTable> {
  $$ExerciciosTableAnnotationComposer({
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

  GeneratedColumn<String> get nomeOriginal => $composableBuilder(
    column: $table.nomeOriginal,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => column);

  GeneratedColumn<String> get equipamento => $composableBuilder(
    column: $table.equipamento,
    builder: (column) => column,
  );

  GeneratedColumn<String> get musculosPrimarios => $composableBuilder(
    column: $table.musculosPrimarios,
    builder: (column) => column,
  );

  GeneratedColumn<String> get musculosSecundarios => $composableBuilder(
    column: $table.musculosSecundarios,
    builder: (column) => column,
  );

  GeneratedColumn<String> get instrucoes => $composableBuilder(
    column: $table.instrucoes,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get oculto =>
      $composableBuilder(column: $table.oculto, builder: (column) => column);

  GeneratedColumn<int> get descansoS =>
      $composableBuilder(column: $table.descansoS, builder: (column) => column);

  GeneratedColumn<String> get termosBusca => $composableBuilder(
    column: $table.termosBusca,
    builder: (column) => column,
  );

  GeneratedColumn<String> get versaoCatalogo => $composableBuilder(
    column: $table.versaoCatalogo,
    builder: (column) => column,
  );

  Expression<T> itensModeloRefs<T extends Object>(
    Expression<T> Function($$ItensModeloTableAnnotationComposer a) f,
  ) {
    final $$ItensModeloTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.itensModelo,
      getReferencedColumn: (t) => t.exercicioId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ItensModeloTableAnnotationComposer(
            $db: $db,
            $table: $db.itensModelo,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> seriesRefs<T extends Object>(
    Expression<T> Function($$SeriesTableAnnotationComposer a) f,
  ) {
    final $$SeriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.series,
      getReferencedColumn: (t) => t.exercicioId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SeriesTableAnnotationComposer(
            $db: $db,
            $table: $db.series,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ExerciciosTableTableManager
    extends
        RootTableManager<
          _$Banco,
          $ExerciciosTable,
          Exercicio,
          $$ExerciciosTableFilterComposer,
          $$ExerciciosTableOrderingComposer,
          $$ExerciciosTableAnnotationComposer,
          $$ExerciciosTableCreateCompanionBuilder,
          $$ExerciciosTableUpdateCompanionBuilder,
          (Exercicio, $$ExerciciosTableReferences),
          Exercicio,
          PrefetchHooks Function({bool itensModeloRefs, bool seriesRefs})
        > {
  $$ExerciciosTableTableManager(_$Banco db, $ExerciciosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExerciciosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExerciciosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExerciciosTableAnnotationComposer($db: db, $table: table),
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
                Value<String?> nomeOriginal = const Value.absent(),
                Value<String> tipo = const Value.absent(),
                Value<String?> equipamento = const Value.absent(),
                Value<String> musculosPrimarios = const Value.absent(),
                Value<String> musculosSecundarios = const Value.absent(),
                Value<String?> instrucoes = const Value.absent(),
                Value<bool> oculto = const Value.absent(),
                Value<int?> descansoS = const Value.absent(),
                Value<String?> termosBusca = const Value.absent(),
                Value<String?> versaoCatalogo = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExerciciosCompanion(
                id: id,
                criadoEm: criadoEm,
                atualizadoEm: atualizadoEm,
                excluidoEm: excluidoEm,
                versao: versao,
                origem: origem,
                origemId: origemId,
                nome: nome,
                nomeOriginal: nomeOriginal,
                tipo: tipo,
                equipamento: equipamento,
                musculosPrimarios: musculosPrimarios,
                musculosSecundarios: musculosSecundarios,
                instrucoes: instrucoes,
                oculto: oculto,
                descansoS: descansoS,
                termosBusca: termosBusca,
                versaoCatalogo: versaoCatalogo,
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
                Value<String?> nomeOriginal = const Value.absent(),
                required String tipo,
                Value<String?> equipamento = const Value.absent(),
                Value<String> musculosPrimarios = const Value.absent(),
                Value<String> musculosSecundarios = const Value.absent(),
                Value<String?> instrucoes = const Value.absent(),
                Value<bool> oculto = const Value.absent(),
                Value<int?> descansoS = const Value.absent(),
                Value<String?> termosBusca = const Value.absent(),
                Value<String?> versaoCatalogo = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExerciciosCompanion.insert(
                id: id,
                criadoEm: criadoEm,
                atualizadoEm: atualizadoEm,
                excluidoEm: excluidoEm,
                versao: versao,
                origem: origem,
                origemId: origemId,
                nome: nome,
                nomeOriginal: nomeOriginal,
                tipo: tipo,
                equipamento: equipamento,
                musculosPrimarios: musculosPrimarios,
                musculosSecundarios: musculosSecundarios,
                instrucoes: instrucoes,
                oculto: oculto,
                descansoS: descansoS,
                termosBusca: termosBusca,
                versaoCatalogo: versaoCatalogo,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ExerciciosTable, Exercicio>(table),
                  $$ExerciciosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({itensModeloRefs = false, seriesRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (itensModeloRefs) db.itensModelo,
                    if (seriesRefs) db.series,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (itensModeloRefs)
                        await $_getPrefetchedDataByColumns<
                          Exercicio,
                          $ExerciciosTable,
                          ItemModelo,
                          $ItensModeloTable
                        >(
                          currentTable: table,
                          referencedTable: $$ExerciciosTableReferences
                              ._itensModeloRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ExerciciosTableReferences(
                                db,
                                table,
                                p0,
                              ).itensModeloRefs,
                          currentColumn: 'id',
                          referencedColumn: 'exercicio_id',
                          typedResults: items,
                        ),
                      if (seriesRefs)
                        await $_getPrefetchedDataByColumns<
                          Exercicio,
                          $ExerciciosTable,
                          Serie,
                          $SeriesTable
                        >(
                          currentTable: table,
                          referencedTable: $$ExerciciosTableReferences
                              ._seriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ExerciciosTableReferences(
                                db,
                                table,
                                p0,
                              ).seriesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'exercicio_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ExerciciosTableProcessedTableManager =
    ProcessedTableManager<
      _$Banco,
      $ExerciciosTable,
      Exercicio,
      $$ExerciciosTableFilterComposer,
      $$ExerciciosTableOrderingComposer,
      $$ExerciciosTableAnnotationComposer,
      $$ExerciciosTableCreateCompanionBuilder,
      $$ExerciciosTableUpdateCompanionBuilder,
      (Exercicio, $$ExerciciosTableReferences),
      Exercicio,
      PrefetchHooks Function({bool itensModeloRefs, bool seriesRefs})
    >;
typedef $$ModelosTreinoTableCreateCompanionBuilder =
    ModelosTreinoCompanion Function({
      required String id,
      required DateTime criadoEm,
      required DateTime atualizadoEm,
      Value<DateTime?> excluidoEm,
      Value<int> versao,
      required String nome,
      Value<int> rowid,
    });
typedef $$ModelosTreinoTableUpdateCompanionBuilder =
    ModelosTreinoCompanion Function({
      Value<String> id,
      Value<DateTime> criadoEm,
      Value<DateTime> atualizadoEm,
      Value<DateTime?> excluidoEm,
      Value<int> versao,
      Value<String> nome,
      Value<int> rowid,
    });

final class $$ModelosTreinoTableReferences
    extends BaseReferences<_$Banco, $ModelosTreinoTable, ModeloTreino> {
  $$ModelosTreinoTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$ItensModeloTable, List<ItemModelo>>
  _itensModeloRefsTable(_$Banco db) => MultiTypedResultKey.fromTable(
    db.itensModelo,
    aliasName: 'modelos_treino__id__itens_modelo__modelo_id',
  );

  $$ItensModeloTableProcessedTableManager get itensModeloRefs {
    final manager = $$ItensModeloTableTableManager(
      $_db,
      $_db.itensModelo,
    ).filter((f) => f.modeloId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_itensModeloRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SessoesTreinoTable, List<SessaoTreino>>
  _sessoesTreinoRefsTable(_$Banco db) => MultiTypedResultKey.fromTable(
    db.sessoesTreino,
    aliasName: 'modelos_treino__id__sessoes_treino__modelo_id',
  );

  $$SessoesTreinoTableProcessedTableManager get sessoesTreinoRefs {
    final manager = $$SessoesTreinoTableTableManager(
      $_db,
      $_db.sessoesTreino,
    ).filter((f) => f.modeloId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_sessoesTreinoRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ModelosTreinoTableFilterComposer
    extends Composer<_$Banco, $ModelosTreinoTable> {
  $$ModelosTreinoTableFilterComposer({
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

  Expression<bool> itensModeloRefs(
    Expression<bool> Function($$ItensModeloTableFilterComposer f) f,
  ) {
    final $$ItensModeloTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.itensModelo,
      getReferencedColumn: (t) => t.modeloId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ItensModeloTableFilterComposer(
            $db: $db,
            $table: $db.itensModelo,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> sessoesTreinoRefs(
    Expression<bool> Function($$SessoesTreinoTableFilterComposer f) f,
  ) {
    final $$SessoesTreinoTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sessoesTreino,
      getReferencedColumn: (t) => t.modeloId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessoesTreinoTableFilterComposer(
            $db: $db,
            $table: $db.sessoesTreino,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ModelosTreinoTableOrderingComposer
    extends Composer<_$Banco, $ModelosTreinoTable> {
  $$ModelosTreinoTableOrderingComposer({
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
}

class $$ModelosTreinoTableAnnotationComposer
    extends Composer<_$Banco, $ModelosTreinoTable> {
  $$ModelosTreinoTableAnnotationComposer({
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

  Expression<T> itensModeloRefs<T extends Object>(
    Expression<T> Function($$ItensModeloTableAnnotationComposer a) f,
  ) {
    final $$ItensModeloTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.itensModelo,
      getReferencedColumn: (t) => t.modeloId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ItensModeloTableAnnotationComposer(
            $db: $db,
            $table: $db.itensModelo,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> sessoesTreinoRefs<T extends Object>(
    Expression<T> Function($$SessoesTreinoTableAnnotationComposer a) f,
  ) {
    final $$SessoesTreinoTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sessoesTreino,
      getReferencedColumn: (t) => t.modeloId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessoesTreinoTableAnnotationComposer(
            $db: $db,
            $table: $db.sessoesTreino,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ModelosTreinoTableTableManager
    extends
        RootTableManager<
          _$Banco,
          $ModelosTreinoTable,
          ModeloTreino,
          $$ModelosTreinoTableFilterComposer,
          $$ModelosTreinoTableOrderingComposer,
          $$ModelosTreinoTableAnnotationComposer,
          $$ModelosTreinoTableCreateCompanionBuilder,
          $$ModelosTreinoTableUpdateCompanionBuilder,
          (ModeloTreino, $$ModelosTreinoTableReferences),
          ModeloTreino,
          PrefetchHooks Function({bool itensModeloRefs, bool sessoesTreinoRefs})
        > {
  $$ModelosTreinoTableTableManager(_$Banco db, $ModelosTreinoTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ModelosTreinoTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ModelosTreinoTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ModelosTreinoTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> criadoEm = const Value.absent(),
                Value<DateTime> atualizadoEm = const Value.absent(),
                Value<DateTime?> excluidoEm = const Value.absent(),
                Value<int> versao = const Value.absent(),
                Value<String> nome = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ModelosTreinoCompanion(
                id: id,
                criadoEm: criadoEm,
                atualizadoEm: atualizadoEm,
                excluidoEm: excluidoEm,
                versao: versao,
                nome: nome,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime criadoEm,
                required DateTime atualizadoEm,
                Value<DateTime?> excluidoEm = const Value.absent(),
                Value<int> versao = const Value.absent(),
                required String nome,
                Value<int> rowid = const Value.absent(),
              }) => ModelosTreinoCompanion.insert(
                id: id,
                criadoEm: criadoEm,
                atualizadoEm: atualizadoEm,
                excluidoEm: excluidoEm,
                versao: versao,
                nome: nome,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ModelosTreinoTable, ModeloTreino>(table),
                  $$ModelosTreinoTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({itensModeloRefs = false, sessoesTreinoRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (itensModeloRefs) db.itensModelo,
                    if (sessoesTreinoRefs) db.sessoesTreino,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (itensModeloRefs)
                        await $_getPrefetchedDataByColumns<
                          ModeloTreino,
                          $ModelosTreinoTable,
                          ItemModelo,
                          $ItensModeloTable
                        >(
                          currentTable: table,
                          referencedTable: $$ModelosTreinoTableReferences
                              ._itensModeloRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ModelosTreinoTableReferences(
                                db,
                                table,
                                p0,
                              ).itensModeloRefs,
                          currentColumn: 'id',
                          referencedColumn: 'modelo_id',
                          typedResults: items,
                        ),
                      if (sessoesTreinoRefs)
                        await $_getPrefetchedDataByColumns<
                          ModeloTreino,
                          $ModelosTreinoTable,
                          SessaoTreino,
                          $SessoesTreinoTable
                        >(
                          currentTable: table,
                          referencedTable: $$ModelosTreinoTableReferences
                              ._sessoesTreinoRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ModelosTreinoTableReferences(
                                db,
                                table,
                                p0,
                              ).sessoesTreinoRefs,
                          currentColumn: 'id',
                          referencedColumn: 'modelo_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ModelosTreinoTableProcessedTableManager =
    ProcessedTableManager<
      _$Banco,
      $ModelosTreinoTable,
      ModeloTreino,
      $$ModelosTreinoTableFilterComposer,
      $$ModelosTreinoTableOrderingComposer,
      $$ModelosTreinoTableAnnotationComposer,
      $$ModelosTreinoTableCreateCompanionBuilder,
      $$ModelosTreinoTableUpdateCompanionBuilder,
      (ModeloTreino, $$ModelosTreinoTableReferences),
      ModeloTreino,
      PrefetchHooks Function({bool itensModeloRefs, bool sessoesTreinoRefs})
    >;
typedef $$ItensModeloTableCreateCompanionBuilder =
    ItensModeloCompanion Function({
      required String id,
      required DateTime criadoEm,
      required DateTime atualizadoEm,
      Value<DateTime?> excluidoEm,
      Value<int> versao,
      required String modeloId,
      required String exercicioId,
      required int ordem,
      Value<int> seriesPlanejadas,
      Value<int?> repsAlvo,
      Value<double?> cargaAlvo,
      Value<int> rowid,
    });
typedef $$ItensModeloTableUpdateCompanionBuilder =
    ItensModeloCompanion Function({
      Value<String> id,
      Value<DateTime> criadoEm,
      Value<DateTime> atualizadoEm,
      Value<DateTime?> excluidoEm,
      Value<int> versao,
      Value<String> modeloId,
      Value<String> exercicioId,
      Value<int> ordem,
      Value<int> seriesPlanejadas,
      Value<int?> repsAlvo,
      Value<double?> cargaAlvo,
      Value<int> rowid,
    });

final class $$ItensModeloTableReferences
    extends BaseReferences<_$Banco, $ItensModeloTable, ItemModelo> {
  $$ItensModeloTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ModelosTreinoTable _modeloIdTable(_$Banco db) => db.modelosTreino
      .createAlias('itens_modelo__modelo_id__modelos_treino__id');

  $$ModelosTreinoTableProcessedTableManager get modeloId {
    final $_column = $_itemColumn<String>('modelo_id')!;

    final manager = $$ModelosTreinoTableTableManager(
      $_db,
      $_db.modelosTreino,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_modeloIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ExerciciosTable _exercicioIdTable(_$Banco db) =>
      db.exercicios.createAlias('itens_modelo__exercicio_id__exercicios__id');

  $$ExerciciosTableProcessedTableManager get exercicioId {
    final $_column = $_itemColumn<String>('exercicio_id')!;

    final manager = $$ExerciciosTableTableManager(
      $_db,
      $_db.exercicios,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_exercicioIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ItensModeloTableFilterComposer
    extends Composer<_$Banco, $ItensModeloTable> {
  $$ItensModeloTableFilterComposer({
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

  ColumnFilters<int> get ordem => $composableBuilder(
    column: $table.ordem,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seriesPlanejadas => $composableBuilder(
    column: $table.seriesPlanejadas,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get repsAlvo => $composableBuilder(
    column: $table.repsAlvo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get cargaAlvo => $composableBuilder(
    column: $table.cargaAlvo,
    builder: (column) => ColumnFilters(column),
  );

  $$ModelosTreinoTableFilterComposer get modeloId {
    final $$ModelosTreinoTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.modeloId,
      referencedTable: $db.modelosTreino,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ModelosTreinoTableFilterComposer(
            $db: $db,
            $table: $db.modelosTreino,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExerciciosTableFilterComposer get exercicioId {
    final $$ExerciciosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exercicioId,
      referencedTable: $db.exercicios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExerciciosTableFilterComposer(
            $db: $db,
            $table: $db.exercicios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ItensModeloTableOrderingComposer
    extends Composer<_$Banco, $ItensModeloTable> {
  $$ItensModeloTableOrderingComposer({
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

  ColumnOrderings<int> get ordem => $composableBuilder(
    column: $table.ordem,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seriesPlanejadas => $composableBuilder(
    column: $table.seriesPlanejadas,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get repsAlvo => $composableBuilder(
    column: $table.repsAlvo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get cargaAlvo => $composableBuilder(
    column: $table.cargaAlvo,
    builder: (column) => ColumnOrderings(column),
  );

  $$ModelosTreinoTableOrderingComposer get modeloId {
    final $$ModelosTreinoTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.modeloId,
      referencedTable: $db.modelosTreino,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ModelosTreinoTableOrderingComposer(
            $db: $db,
            $table: $db.modelosTreino,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExerciciosTableOrderingComposer get exercicioId {
    final $$ExerciciosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exercicioId,
      referencedTable: $db.exercicios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExerciciosTableOrderingComposer(
            $db: $db,
            $table: $db.exercicios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ItensModeloTableAnnotationComposer
    extends Composer<_$Banco, $ItensModeloTable> {
  $$ItensModeloTableAnnotationComposer({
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

  GeneratedColumn<int> get ordem =>
      $composableBuilder(column: $table.ordem, builder: (column) => column);

  GeneratedColumn<int> get seriesPlanejadas => $composableBuilder(
    column: $table.seriesPlanejadas,
    builder: (column) => column,
  );

  GeneratedColumn<int> get repsAlvo =>
      $composableBuilder(column: $table.repsAlvo, builder: (column) => column);

  GeneratedColumn<double> get cargaAlvo =>
      $composableBuilder(column: $table.cargaAlvo, builder: (column) => column);

  $$ModelosTreinoTableAnnotationComposer get modeloId {
    final $$ModelosTreinoTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.modeloId,
      referencedTable: $db.modelosTreino,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ModelosTreinoTableAnnotationComposer(
            $db: $db,
            $table: $db.modelosTreino,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExerciciosTableAnnotationComposer get exercicioId {
    final $$ExerciciosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exercicioId,
      referencedTable: $db.exercicios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExerciciosTableAnnotationComposer(
            $db: $db,
            $table: $db.exercicios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ItensModeloTableTableManager
    extends
        RootTableManager<
          _$Banco,
          $ItensModeloTable,
          ItemModelo,
          $$ItensModeloTableFilterComposer,
          $$ItensModeloTableOrderingComposer,
          $$ItensModeloTableAnnotationComposer,
          $$ItensModeloTableCreateCompanionBuilder,
          $$ItensModeloTableUpdateCompanionBuilder,
          (ItemModelo, $$ItensModeloTableReferences),
          ItemModelo,
          PrefetchHooks Function({bool modeloId, bool exercicioId})
        > {
  $$ItensModeloTableTableManager(_$Banco db, $ItensModeloTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ItensModeloTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ItensModeloTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ItensModeloTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> criadoEm = const Value.absent(),
                Value<DateTime> atualizadoEm = const Value.absent(),
                Value<DateTime?> excluidoEm = const Value.absent(),
                Value<int> versao = const Value.absent(),
                Value<String> modeloId = const Value.absent(),
                Value<String> exercicioId = const Value.absent(),
                Value<int> ordem = const Value.absent(),
                Value<int> seriesPlanejadas = const Value.absent(),
                Value<int?> repsAlvo = const Value.absent(),
                Value<double?> cargaAlvo = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ItensModeloCompanion(
                id: id,
                criadoEm: criadoEm,
                atualizadoEm: atualizadoEm,
                excluidoEm: excluidoEm,
                versao: versao,
                modeloId: modeloId,
                exercicioId: exercicioId,
                ordem: ordem,
                seriesPlanejadas: seriesPlanejadas,
                repsAlvo: repsAlvo,
                cargaAlvo: cargaAlvo,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime criadoEm,
                required DateTime atualizadoEm,
                Value<DateTime?> excluidoEm = const Value.absent(),
                Value<int> versao = const Value.absent(),
                required String modeloId,
                required String exercicioId,
                required int ordem,
                Value<int> seriesPlanejadas = const Value.absent(),
                Value<int?> repsAlvo = const Value.absent(),
                Value<double?> cargaAlvo = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ItensModeloCompanion.insert(
                id: id,
                criadoEm: criadoEm,
                atualizadoEm: atualizadoEm,
                excluidoEm: excluidoEm,
                versao: versao,
                modeloId: modeloId,
                exercicioId: exercicioId,
                ordem: ordem,
                seriesPlanejadas: seriesPlanejadas,
                repsAlvo: repsAlvo,
                cargaAlvo: cargaAlvo,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ItensModeloTable, ItemModelo>(table),
                  $$ItensModeloTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({modeloId = false, exercicioId = false}) {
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
                    if (modeloId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.modeloId,
                        referencedTable: $$ItensModeloTableReferences
                            ._modeloIdTable(db),
                        referencedColumn: $$ItensModeloTableReferences
                            ._modeloIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (exercicioId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.exercicioId,
                        referencedTable: $$ItensModeloTableReferences
                            ._exercicioIdTable(db),
                        referencedColumn: $$ItensModeloTableReferences
                            ._exercicioIdTable(db)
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

typedef $$ItensModeloTableProcessedTableManager =
    ProcessedTableManager<
      _$Banco,
      $ItensModeloTable,
      ItemModelo,
      $$ItensModeloTableFilterComposer,
      $$ItensModeloTableOrderingComposer,
      $$ItensModeloTableAnnotationComposer,
      $$ItensModeloTableCreateCompanionBuilder,
      $$ItensModeloTableUpdateCompanionBuilder,
      (ItemModelo, $$ItensModeloTableReferences),
      ItemModelo,
      PrefetchHooks Function({bool modeloId, bool exercicioId})
    >;
typedef $$SessoesTreinoTableCreateCompanionBuilder =
    SessoesTreinoCompanion Function({
      required String id,
      required DateTime criadoEm,
      required DateTime atualizadoEm,
      Value<DateTime?> excluidoEm,
      Value<int> versao,
      Value<String?> modeloId,
      required String nome,
      required DateTime inicio,
      Value<DateTime?> fim,
      required String dataLocal,
      required String fuso,
      Value<String?> observacao,
      Value<int> rowid,
    });
typedef $$SessoesTreinoTableUpdateCompanionBuilder =
    SessoesTreinoCompanion Function({
      Value<String> id,
      Value<DateTime> criadoEm,
      Value<DateTime> atualizadoEm,
      Value<DateTime?> excluidoEm,
      Value<int> versao,
      Value<String?> modeloId,
      Value<String> nome,
      Value<DateTime> inicio,
      Value<DateTime?> fim,
      Value<String> dataLocal,
      Value<String> fuso,
      Value<String?> observacao,
      Value<int> rowid,
    });

final class $$SessoesTreinoTableReferences
    extends BaseReferences<_$Banco, $SessoesTreinoTable, SessaoTreino> {
  $$SessoesTreinoTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ModelosTreinoTable _modeloIdTable(_$Banco db) => db.modelosTreino
      .createAlias('sessoes_treino__modelo_id__modelos_treino__id');

  $$ModelosTreinoTableProcessedTableManager? get modeloId {
    final $_column = $_itemColumn<String>('modelo_id');
    if ($_column == null) return null;
    final manager = $$ModelosTreinoTableTableManager(
      $_db,
      $_db.modelosTreino,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_modeloIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$SeriesTable, List<Serie>> _seriesRefsTable(
    _$Banco db,
  ) => MultiTypedResultKey.fromTable(
    db.series,
    aliasName: 'sessoes_treino__id__series__sessao_id',
  );

  $$SeriesTableProcessedTableManager get seriesRefs {
    final manager = $$SeriesTableTableManager(
      $_db,
      $_db.series,
    ).filter((f) => f.sessaoId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_seriesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SessoesTreinoTableFilterComposer
    extends Composer<_$Banco, $SessoesTreinoTable> {
  $$SessoesTreinoTableFilterComposer({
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

  ColumnFilters<DateTime> get inicio => $composableBuilder(
    column: $table.inicio,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fim => $composableBuilder(
    column: $table.fim,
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

  $$ModelosTreinoTableFilterComposer get modeloId {
    final $$ModelosTreinoTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.modeloId,
      referencedTable: $db.modelosTreino,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ModelosTreinoTableFilterComposer(
            $db: $db,
            $table: $db.modelosTreino,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> seriesRefs(
    Expression<bool> Function($$SeriesTableFilterComposer f) f,
  ) {
    final $$SeriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.series,
      getReferencedColumn: (t) => t.sessaoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SeriesTableFilterComposer(
            $db: $db,
            $table: $db.series,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SessoesTreinoTableOrderingComposer
    extends Composer<_$Banco, $SessoesTreinoTable> {
  $$SessoesTreinoTableOrderingComposer({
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

  ColumnOrderings<DateTime> get inicio => $composableBuilder(
    column: $table.inicio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fim => $composableBuilder(
    column: $table.fim,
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

  $$ModelosTreinoTableOrderingComposer get modeloId {
    final $$ModelosTreinoTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.modeloId,
      referencedTable: $db.modelosTreino,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ModelosTreinoTableOrderingComposer(
            $db: $db,
            $table: $db.modelosTreino,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SessoesTreinoTableAnnotationComposer
    extends Composer<_$Banco, $SessoesTreinoTable> {
  $$SessoesTreinoTableAnnotationComposer({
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

  GeneratedColumn<DateTime> get inicio =>
      $composableBuilder(column: $table.inicio, builder: (column) => column);

  GeneratedColumn<DateTime> get fim =>
      $composableBuilder(column: $table.fim, builder: (column) => column);

  GeneratedColumn<String> get dataLocal =>
      $composableBuilder(column: $table.dataLocal, builder: (column) => column);

  GeneratedColumn<String> get fuso =>
      $composableBuilder(column: $table.fuso, builder: (column) => column);

  GeneratedColumn<String> get observacao => $composableBuilder(
    column: $table.observacao,
    builder: (column) => column,
  );

  $$ModelosTreinoTableAnnotationComposer get modeloId {
    final $$ModelosTreinoTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.modeloId,
      referencedTable: $db.modelosTreino,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ModelosTreinoTableAnnotationComposer(
            $db: $db,
            $table: $db.modelosTreino,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> seriesRefs<T extends Object>(
    Expression<T> Function($$SeriesTableAnnotationComposer a) f,
  ) {
    final $$SeriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.series,
      getReferencedColumn: (t) => t.sessaoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SeriesTableAnnotationComposer(
            $db: $db,
            $table: $db.series,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SessoesTreinoTableTableManager
    extends
        RootTableManager<
          _$Banco,
          $SessoesTreinoTable,
          SessaoTreino,
          $$SessoesTreinoTableFilterComposer,
          $$SessoesTreinoTableOrderingComposer,
          $$SessoesTreinoTableAnnotationComposer,
          $$SessoesTreinoTableCreateCompanionBuilder,
          $$SessoesTreinoTableUpdateCompanionBuilder,
          (SessaoTreino, $$SessoesTreinoTableReferences),
          SessaoTreino,
          PrefetchHooks Function({bool modeloId, bool seriesRefs})
        > {
  $$SessoesTreinoTableTableManager(_$Banco db, $SessoesTreinoTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SessoesTreinoTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SessoesTreinoTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SessoesTreinoTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> criadoEm = const Value.absent(),
                Value<DateTime> atualizadoEm = const Value.absent(),
                Value<DateTime?> excluidoEm = const Value.absent(),
                Value<int> versao = const Value.absent(),
                Value<String?> modeloId = const Value.absent(),
                Value<String> nome = const Value.absent(),
                Value<DateTime> inicio = const Value.absent(),
                Value<DateTime?> fim = const Value.absent(),
                Value<String> dataLocal = const Value.absent(),
                Value<String> fuso = const Value.absent(),
                Value<String?> observacao = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SessoesTreinoCompanion(
                id: id,
                criadoEm: criadoEm,
                atualizadoEm: atualizadoEm,
                excluidoEm: excluidoEm,
                versao: versao,
                modeloId: modeloId,
                nome: nome,
                inicio: inicio,
                fim: fim,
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
                Value<String?> modeloId = const Value.absent(),
                required String nome,
                required DateTime inicio,
                Value<DateTime?> fim = const Value.absent(),
                required String dataLocal,
                required String fuso,
                Value<String?> observacao = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SessoesTreinoCompanion.insert(
                id: id,
                criadoEm: criadoEm,
                atualizadoEm: atualizadoEm,
                excluidoEm: excluidoEm,
                versao: versao,
                modeloId: modeloId,
                nome: nome,
                inicio: inicio,
                fim: fim,
                dataLocal: dataLocal,
                fuso: fuso,
                observacao: observacao,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SessoesTreinoTable, SessaoTreino>(table),
                  $$SessoesTreinoTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({modeloId = false, seriesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (seriesRefs) db.series],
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
                    if (modeloId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.modeloId,
                        referencedTable: $$SessoesTreinoTableReferences
                            ._modeloIdTable(db),
                        referencedColumn: $$SessoesTreinoTableReferences
                            ._modeloIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (seriesRefs)
                    await $_getPrefetchedDataByColumns<
                      SessaoTreino,
                      $SessoesTreinoTable,
                      Serie,
                      $SeriesTable
                    >(
                      currentTable: table,
                      referencedTable: $$SessoesTreinoTableReferences
                          ._seriesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$SessoesTreinoTableReferences(
                            db,
                            table,
                            p0,
                          ).seriesRefs,
                      currentColumn: 'id',
                      referencedColumn: 'sessao_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$SessoesTreinoTableProcessedTableManager =
    ProcessedTableManager<
      _$Banco,
      $SessoesTreinoTable,
      SessaoTreino,
      $$SessoesTreinoTableFilterComposer,
      $$SessoesTreinoTableOrderingComposer,
      $$SessoesTreinoTableAnnotationComposer,
      $$SessoesTreinoTableCreateCompanionBuilder,
      $$SessoesTreinoTableUpdateCompanionBuilder,
      (SessaoTreino, $$SessoesTreinoTableReferences),
      SessaoTreino,
      PrefetchHooks Function({bool modeloId, bool seriesRefs})
    >;
typedef $$SeriesTableCreateCompanionBuilder = SeriesCompanion Function({
  required String id,
  required DateTime criadoEm,
  required DateTime atualizadoEm,
  Value<DateTime?> excluidoEm,
  Value<int> versao,
  required String sessaoId,
  required String exercicioId,
  required int ordem,
  Value<String> tipo,
  Value<double?> cargaKg,
  Value<int?> repeticoes,
  Value<double?> rpe,
  Value<bool> concluida,
  Value<int?> duracaoS,
  Value<double?> distanciaM,
  Value<int> rowid,
});
typedef $$SeriesTableUpdateCompanionBuilder = SeriesCompanion Function({
  Value<String> id,
  Value<DateTime> criadoEm,
  Value<DateTime> atualizadoEm,
  Value<DateTime?> excluidoEm,
  Value<int> versao,
  Value<String> sessaoId,
  Value<String> exercicioId,
  Value<int> ordem,
  Value<String> tipo,
  Value<double?> cargaKg,
  Value<int?> repeticoes,
  Value<double?> rpe,
  Value<bool> concluida,
  Value<int?> duracaoS,
  Value<double?> distanciaM,
  Value<int> rowid,
});

final class $$SeriesTableReferences
    extends BaseReferences<_$Banco, $SeriesTable, Serie> {
  $$SeriesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $SessoesTreinoTable _sessaoIdTable(_$Banco db) =>
      db.sessoesTreino.createAlias('series__sessao_id__sessoes_treino__id');

  $$SessoesTreinoTableProcessedTableManager get sessaoId {
    final $_column = $_itemColumn<String>('sessao_id')!;

    final manager = $$SessoesTreinoTableTableManager(
      $_db,
      $_db.sessoesTreino,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sessaoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ExerciciosTable _exercicioIdTable(_$Banco db) =>
      db.exercicios.createAlias('series__exercicio_id__exercicios__id');

  $$ExerciciosTableProcessedTableManager get exercicioId {
    final $_column = $_itemColumn<String>('exercicio_id')!;

    final manager = $$ExerciciosTableTableManager(
      $_db,
      $_db.exercicios,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_exercicioIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SeriesTableFilterComposer extends Composer<_$Banco, $SeriesTable> {
  $$SeriesTableFilterComposer({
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

  ColumnFilters<int> get ordem => $composableBuilder(
    column: $table.ordem,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get cargaKg => $composableBuilder(
    column: $table.cargaKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get repeticoes => $composableBuilder(
    column: $table.repeticoes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get rpe => $composableBuilder(
    column: $table.rpe,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get concluida => $composableBuilder(
    column: $table.concluida,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get duracaoS => $composableBuilder(
    column: $table.duracaoS,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get distanciaM => $composableBuilder(
    column: $table.distanciaM,
    builder: (column) => ColumnFilters(column),
  );

  $$SessoesTreinoTableFilterComposer get sessaoId {
    final $$SessoesTreinoTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessaoId,
      referencedTable: $db.sessoesTreino,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessoesTreinoTableFilterComposer(
            $db: $db,
            $table: $db.sessoesTreino,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExerciciosTableFilterComposer get exercicioId {
    final $$ExerciciosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exercicioId,
      referencedTable: $db.exercicios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExerciciosTableFilterComposer(
            $db: $db,
            $table: $db.exercicios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SeriesTableOrderingComposer extends Composer<_$Banco, $SeriesTable> {
  $$SeriesTableOrderingComposer({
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

  ColumnOrderings<int> get ordem => $composableBuilder(
    column: $table.ordem,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get cargaKg => $composableBuilder(
    column: $table.cargaKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get repeticoes => $composableBuilder(
    column: $table.repeticoes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get rpe => $composableBuilder(
    column: $table.rpe,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get concluida => $composableBuilder(
    column: $table.concluida,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get duracaoS => $composableBuilder(
    column: $table.duracaoS,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get distanciaM => $composableBuilder(
    column: $table.distanciaM,
    builder: (column) => ColumnOrderings(column),
  );

  $$SessoesTreinoTableOrderingComposer get sessaoId {
    final $$SessoesTreinoTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessaoId,
      referencedTable: $db.sessoesTreino,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessoesTreinoTableOrderingComposer(
            $db: $db,
            $table: $db.sessoesTreino,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExerciciosTableOrderingComposer get exercicioId {
    final $$ExerciciosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exercicioId,
      referencedTable: $db.exercicios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExerciciosTableOrderingComposer(
            $db: $db,
            $table: $db.exercicios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SeriesTableAnnotationComposer extends Composer<_$Banco, $SeriesTable> {
  $$SeriesTableAnnotationComposer({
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

  GeneratedColumn<int> get ordem =>
      $composableBuilder(column: $table.ordem, builder: (column) => column);

  GeneratedColumn<String> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => column);

  GeneratedColumn<double> get cargaKg =>
      $composableBuilder(column: $table.cargaKg, builder: (column) => column);

  GeneratedColumn<int> get repeticoes => $composableBuilder(
    column: $table.repeticoes,
    builder: (column) => column,
  );

  GeneratedColumn<double> get rpe =>
      $composableBuilder(column: $table.rpe, builder: (column) => column);

  GeneratedColumn<bool> get concluida =>
      $composableBuilder(column: $table.concluida, builder: (column) => column);

  GeneratedColumn<int> get duracaoS =>
      $composableBuilder(column: $table.duracaoS, builder: (column) => column);

  GeneratedColumn<double> get distanciaM => $composableBuilder(
    column: $table.distanciaM,
    builder: (column) => column,
  );

  $$SessoesTreinoTableAnnotationComposer get sessaoId {
    final $$SessoesTreinoTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessaoId,
      referencedTable: $db.sessoesTreino,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessoesTreinoTableAnnotationComposer(
            $db: $db,
            $table: $db.sessoesTreino,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExerciciosTableAnnotationComposer get exercicioId {
    final $$ExerciciosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exercicioId,
      referencedTable: $db.exercicios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExerciciosTableAnnotationComposer(
            $db: $db,
            $table: $db.exercicios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SeriesTableTableManager
    extends
        RootTableManager<
          _$Banco,
          $SeriesTable,
          Serie,
          $$SeriesTableFilterComposer,
          $$SeriesTableOrderingComposer,
          $$SeriesTableAnnotationComposer,
          $$SeriesTableCreateCompanionBuilder,
          $$SeriesTableUpdateCompanionBuilder,
          (Serie, $$SeriesTableReferences),
          Serie,
          PrefetchHooks Function({bool sessaoId, bool exercicioId})
        > {
  $$SeriesTableTableManager(_$Banco db, $SeriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SeriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SeriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SeriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> criadoEm = const Value.absent(),
                Value<DateTime> atualizadoEm = const Value.absent(),
                Value<DateTime?> excluidoEm = const Value.absent(),
                Value<int> versao = const Value.absent(),
                Value<String> sessaoId = const Value.absent(),
                Value<String> exercicioId = const Value.absent(),
                Value<int> ordem = const Value.absent(),
                Value<String> tipo = const Value.absent(),
                Value<double?> cargaKg = const Value.absent(),
                Value<int?> repeticoes = const Value.absent(),
                Value<double?> rpe = const Value.absent(),
                Value<bool> concluida = const Value.absent(),
                Value<int?> duracaoS = const Value.absent(),
                Value<double?> distanciaM = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SeriesCompanion(
                id: id,
                criadoEm: criadoEm,
                atualizadoEm: atualizadoEm,
                excluidoEm: excluidoEm,
                versao: versao,
                sessaoId: sessaoId,
                exercicioId: exercicioId,
                ordem: ordem,
                tipo: tipo,
                cargaKg: cargaKg,
                repeticoes: repeticoes,
                rpe: rpe,
                concluida: concluida,
                duracaoS: duracaoS,
                distanciaM: distanciaM,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime criadoEm,
                required DateTime atualizadoEm,
                Value<DateTime?> excluidoEm = const Value.absent(),
                Value<int> versao = const Value.absent(),
                required String sessaoId,
                required String exercicioId,
                required int ordem,
                Value<String> tipo = const Value.absent(),
                Value<double?> cargaKg = const Value.absent(),
                Value<int?> repeticoes = const Value.absent(),
                Value<double?> rpe = const Value.absent(),
                Value<bool> concluida = const Value.absent(),
                Value<int?> duracaoS = const Value.absent(),
                Value<double?> distanciaM = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SeriesCompanion.insert(
                id: id,
                criadoEm: criadoEm,
                atualizadoEm: atualizadoEm,
                excluidoEm: excluidoEm,
                versao: versao,
                sessaoId: sessaoId,
                exercicioId: exercicioId,
                ordem: ordem,
                tipo: tipo,
                cargaKg: cargaKg,
                repeticoes: repeticoes,
                rpe: rpe,
                concluida: concluida,
                duracaoS: duracaoS,
                distanciaM: distanciaM,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SeriesTable, Serie>(table),
                  $$SeriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({sessaoId = false, exercicioId = false}) {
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
                    if (sessaoId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.sessaoId,
                        referencedTable: $$SeriesTableReferences._sessaoIdTable(
                          db,
                        ),
                        referencedColumn: $$SeriesTableReferences
                            ._sessaoIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (exercicioId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.exercicioId,
                        referencedTable: $$SeriesTableReferences
                            ._exercicioIdTable(db),
                        referencedColumn: $$SeriesTableReferences
                            ._exercicioIdTable(db)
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

typedef $$SeriesTableProcessedTableManager =
    ProcessedTableManager<
      _$Banco,
      $SeriesTable,
      Serie,
      $$SeriesTableFilterComposer,
      $$SeriesTableOrderingComposer,
      $$SeriesTableAnnotationComposer,
      $$SeriesTableCreateCompanionBuilder,
      $$SeriesTableUpdateCompanionBuilder,
      (Serie, $$SeriesTableReferences),
      Serie,
      PrefetchHooks Function({bool sessaoId, bool exercicioId})
    >;
typedef $$ReceitasTableCreateCompanionBuilder = ReceitasCompanion Function({
  required String id,
  required DateTime criadoEm,
  required DateTime atualizadoEm,
  Value<DateTime?> excluidoEm,
  Value<int> versao,
  required String origem,
  required String nome,
  Value<String> tiposRefeicao,
  Value<double> porcoes,
  required double pesoG,
  Value<double?> kcal,
  Value<double?> proteinaG,
  Value<double?> carboidratoG,
  Value<double?> gorduraG,
  Value<String?> modoPreparo,
  Value<String> alergenos,
  Value<bool> estimado,
  Value<bool> completa,
  Value<bool> nuncaMostrar,
  Value<String?> versaoCatalogo,
  Value<int> rowid,
});
typedef $$ReceitasTableUpdateCompanionBuilder = ReceitasCompanion Function({
  Value<String> id,
  Value<DateTime> criadoEm,
  Value<DateTime> atualizadoEm,
  Value<DateTime?> excluidoEm,
  Value<int> versao,
  Value<String> origem,
  Value<String> nome,
  Value<String> tiposRefeicao,
  Value<double> porcoes,
  Value<double> pesoG,
  Value<double?> kcal,
  Value<double?> proteinaG,
  Value<double?> carboidratoG,
  Value<double?> gorduraG,
  Value<String?> modoPreparo,
  Value<String> alergenos,
  Value<bool> estimado,
  Value<bool> completa,
  Value<bool> nuncaMostrar,
  Value<String?> versaoCatalogo,
  Value<int> rowid,
});

final class $$ReceitasTableReferences
    extends BaseReferences<_$Banco, $ReceitasTable, Receita> {
  $$ReceitasTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<
    $IngredientesReceitaTable,
    List<IngredienteReceita>
  >
  _ingredientesReceitaRefsTable(_$Banco db) => MultiTypedResultKey.fromTable(
    db.ingredientesReceita,
    aliasName: 'receitas__id__ingredientes_receita__receita_id',
  );

  $$IngredientesReceitaTableProcessedTableManager get ingredientesReceitaRefs {
    final manager = $$IngredientesReceitaTableTableManager(
      $_db,
      $_db.ingredientesReceita,
    ).filter((f) => f.receitaId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _ingredientesReceitaRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$AvaliacoesReceitaTable, List<AvaliacaoReceita>>
  _avaliacoesReceitaRefsTable(_$Banco db) => MultiTypedResultKey.fromTable(
    db.avaliacoesReceita,
    aliasName: 'receitas__id__avaliacoes_receita__receita_id',
  );

  $$AvaliacoesReceitaTableProcessedTableManager get avaliacoesReceitaRefs {
    final manager = $$AvaliacoesReceitaTableTableManager(
      $_db,
      $_db.avaliacoesReceita,
    ).filter((f) => f.receitaId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _avaliacoesReceitaRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ReceitasTableFilterComposer extends Composer<_$Banco, $ReceitasTable> {
  $$ReceitasTableFilterComposer({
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

  ColumnFilters<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tiposRefeicao => $composableBuilder(
    column: $table.tiposRefeicao,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get porcoes => $composableBuilder(
    column: $table.porcoes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get pesoG => $composableBuilder(
    column: $table.pesoG,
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

  ColumnFilters<String> get modoPreparo => $composableBuilder(
    column: $table.modoPreparo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get alergenos => $composableBuilder(
    column: $table.alergenos,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get estimado => $composableBuilder(
    column: $table.estimado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get completa => $composableBuilder(
    column: $table.completa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get nuncaMostrar => $composableBuilder(
    column: $table.nuncaMostrar,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get versaoCatalogo => $composableBuilder(
    column: $table.versaoCatalogo,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> ingredientesReceitaRefs(
    Expression<bool> Function($$IngredientesReceitaTableFilterComposer f) f,
  ) {
    final $$IngredientesReceitaTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.ingredientesReceita,
      getReferencedColumn: (t) => t.receitaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IngredientesReceitaTableFilterComposer(
            $db: $db,
            $table: $db.ingredientesReceita,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> avaliacoesReceitaRefs(
    Expression<bool> Function($$AvaliacoesReceitaTableFilterComposer f) f,
  ) {
    final $$AvaliacoesReceitaTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.avaliacoesReceita,
      getReferencedColumn: (t) => t.receitaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AvaliacoesReceitaTableFilterComposer(
            $db: $db,
            $table: $db.avaliacoesReceita,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ReceitasTableOrderingComposer
    extends Composer<_$Banco, $ReceitasTable> {
  $$ReceitasTableOrderingComposer({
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

  ColumnOrderings<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tiposRefeicao => $composableBuilder(
    column: $table.tiposRefeicao,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get porcoes => $composableBuilder(
    column: $table.porcoes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get pesoG => $composableBuilder(
    column: $table.pesoG,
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

  ColumnOrderings<String> get modoPreparo => $composableBuilder(
    column: $table.modoPreparo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get alergenos => $composableBuilder(
    column: $table.alergenos,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get estimado => $composableBuilder(
    column: $table.estimado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get completa => $composableBuilder(
    column: $table.completa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get nuncaMostrar => $composableBuilder(
    column: $table.nuncaMostrar,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get versaoCatalogo => $composableBuilder(
    column: $table.versaoCatalogo,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ReceitasTableAnnotationComposer
    extends Composer<_$Banco, $ReceitasTable> {
  $$ReceitasTableAnnotationComposer({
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

  GeneratedColumn<String> get nome =>
      $composableBuilder(column: $table.nome, builder: (column) => column);

  GeneratedColumn<String> get tiposRefeicao => $composableBuilder(
    column: $table.tiposRefeicao,
    builder: (column) => column,
  );

  GeneratedColumn<double> get porcoes =>
      $composableBuilder(column: $table.porcoes, builder: (column) => column);

  GeneratedColumn<double> get pesoG =>
      $composableBuilder(column: $table.pesoG, builder: (column) => column);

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

  GeneratedColumn<String> get modoPreparo => $composableBuilder(
    column: $table.modoPreparo,
    builder: (column) => column,
  );

  GeneratedColumn<String> get alergenos =>
      $composableBuilder(column: $table.alergenos, builder: (column) => column);

  GeneratedColumn<bool> get estimado =>
      $composableBuilder(column: $table.estimado, builder: (column) => column);

  GeneratedColumn<bool> get completa =>
      $composableBuilder(column: $table.completa, builder: (column) => column);

  GeneratedColumn<bool> get nuncaMostrar => $composableBuilder(
    column: $table.nuncaMostrar,
    builder: (column) => column,
  );

  GeneratedColumn<String> get versaoCatalogo => $composableBuilder(
    column: $table.versaoCatalogo,
    builder: (column) => column,
  );

  Expression<T> ingredientesReceitaRefs<T extends Object>(
    Expression<T> Function($$IngredientesReceitaTableAnnotationComposer a) f,
  ) {
    final $$IngredientesReceitaTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.ingredientesReceita,
          getReferencedColumn: (t) => t.receitaId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$IngredientesReceitaTableAnnotationComposer(
                $db: $db,
                $table: $db.ingredientesReceita,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> avaliacoesReceitaRefs<T extends Object>(
    Expression<T> Function($$AvaliacoesReceitaTableAnnotationComposer a) f,
  ) {
    final $$AvaliacoesReceitaTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.avaliacoesReceita,
          getReferencedColumn: (t) => t.receitaId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$AvaliacoesReceitaTableAnnotationComposer(
                $db: $db,
                $table: $db.avaliacoesReceita,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ReceitasTableTableManager
    extends
        RootTableManager<
          _$Banco,
          $ReceitasTable,
          Receita,
          $$ReceitasTableFilterComposer,
          $$ReceitasTableOrderingComposer,
          $$ReceitasTableAnnotationComposer,
          $$ReceitasTableCreateCompanionBuilder,
          $$ReceitasTableUpdateCompanionBuilder,
          (Receita, $$ReceitasTableReferences),
          Receita,
          PrefetchHooks Function({
            bool ingredientesReceitaRefs,
            bool avaliacoesReceitaRefs,
          })
        > {
  $$ReceitasTableTableManager(_$Banco db, $ReceitasTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReceitasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReceitasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReceitasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> criadoEm = const Value.absent(),
                Value<DateTime> atualizadoEm = const Value.absent(),
                Value<DateTime?> excluidoEm = const Value.absent(),
                Value<int> versao = const Value.absent(),
                Value<String> origem = const Value.absent(),
                Value<String> nome = const Value.absent(),
                Value<String> tiposRefeicao = const Value.absent(),
                Value<double> porcoes = const Value.absent(),
                Value<double> pesoG = const Value.absent(),
                Value<double?> kcal = const Value.absent(),
                Value<double?> proteinaG = const Value.absent(),
                Value<double?> carboidratoG = const Value.absent(),
                Value<double?> gorduraG = const Value.absent(),
                Value<String?> modoPreparo = const Value.absent(),
                Value<String> alergenos = const Value.absent(),
                Value<bool> estimado = const Value.absent(),
                Value<bool> completa = const Value.absent(),
                Value<bool> nuncaMostrar = const Value.absent(),
                Value<String?> versaoCatalogo = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ReceitasCompanion(
                id: id,
                criadoEm: criadoEm,
                atualizadoEm: atualizadoEm,
                excluidoEm: excluidoEm,
                versao: versao,
                origem: origem,
                nome: nome,
                tiposRefeicao: tiposRefeicao,
                porcoes: porcoes,
                pesoG: pesoG,
                kcal: kcal,
                proteinaG: proteinaG,
                carboidratoG: carboidratoG,
                gorduraG: gorduraG,
                modoPreparo: modoPreparo,
                alergenos: alergenos,
                estimado: estimado,
                completa: completa,
                nuncaMostrar: nuncaMostrar,
                versaoCatalogo: versaoCatalogo,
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
                required String nome,
                Value<String> tiposRefeicao = const Value.absent(),
                Value<double> porcoes = const Value.absent(),
                required double pesoG,
                Value<double?> kcal = const Value.absent(),
                Value<double?> proteinaG = const Value.absent(),
                Value<double?> carboidratoG = const Value.absent(),
                Value<double?> gorduraG = const Value.absent(),
                Value<String?> modoPreparo = const Value.absent(),
                Value<String> alergenos = const Value.absent(),
                Value<bool> estimado = const Value.absent(),
                Value<bool> completa = const Value.absent(),
                Value<bool> nuncaMostrar = const Value.absent(),
                Value<String?> versaoCatalogo = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ReceitasCompanion.insert(
                id: id,
                criadoEm: criadoEm,
                atualizadoEm: atualizadoEm,
                excluidoEm: excluidoEm,
                versao: versao,
                origem: origem,
                nome: nome,
                tiposRefeicao: tiposRefeicao,
                porcoes: porcoes,
                pesoG: pesoG,
                kcal: kcal,
                proteinaG: proteinaG,
                carboidratoG: carboidratoG,
                gorduraG: gorduraG,
                modoPreparo: modoPreparo,
                alergenos: alergenos,
                estimado: estimado,
                completa: completa,
                nuncaMostrar: nuncaMostrar,
                versaoCatalogo: versaoCatalogo,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ReceitasTable, Receita>(table),
                  $$ReceitasTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                ingredientesReceitaRefs = false,
                avaliacoesReceitaRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (ingredientesReceitaRefs) db.ingredientesReceita,
                    if (avaliacoesReceitaRefs) db.avaliacoesReceita,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (ingredientesReceitaRefs)
                        await $_getPrefetchedDataByColumns<
                          Receita,
                          $ReceitasTable,
                          IngredienteReceita,
                          $IngredientesReceitaTable
                        >(
                          currentTable: table,
                          referencedTable: $$ReceitasTableReferences
                              ._ingredientesReceitaRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ReceitasTableReferences(
                                db,
                                table,
                                p0,
                              ).ingredientesReceitaRefs,
                          currentColumn: 'id',
                          referencedColumn: 'receita_id',
                          typedResults: items,
                        ),
                      if (avaliacoesReceitaRefs)
                        await $_getPrefetchedDataByColumns<
                          Receita,
                          $ReceitasTable,
                          AvaliacaoReceita,
                          $AvaliacoesReceitaTable
                        >(
                          currentTable: table,
                          referencedTable: $$ReceitasTableReferences
                              ._avaliacoesReceitaRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ReceitasTableReferences(
                                db,
                                table,
                                p0,
                              ).avaliacoesReceitaRefs,
                          currentColumn: 'id',
                          referencedColumn: 'receita_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ReceitasTableProcessedTableManager =
    ProcessedTableManager<
      _$Banco,
      $ReceitasTable,
      Receita,
      $$ReceitasTableFilterComposer,
      $$ReceitasTableOrderingComposer,
      $$ReceitasTableAnnotationComposer,
      $$ReceitasTableCreateCompanionBuilder,
      $$ReceitasTableUpdateCompanionBuilder,
      (Receita, $$ReceitasTableReferences),
      Receita,
      PrefetchHooks Function({
        bool ingredientesReceitaRefs,
        bool avaliacoesReceitaRefs,
      })
    >;
typedef $$IngredientesReceitaTableCreateCompanionBuilder =
    IngredientesReceitaCompanion Function({
      required String id,
      required DateTime criadoEm,
      required DateTime atualizadoEm,
      Value<DateTime?> excluidoEm,
      Value<int> versao,
      required String receitaId,
      Value<String?> alimentoId,
      required String descricao,
      required double gramas,
      required int ordem,
      Value<int> rowid,
    });
typedef $$IngredientesReceitaTableUpdateCompanionBuilder =
    IngredientesReceitaCompanion Function({
      Value<String> id,
      Value<DateTime> criadoEm,
      Value<DateTime> atualizadoEm,
      Value<DateTime?> excluidoEm,
      Value<int> versao,
      Value<String> receitaId,
      Value<String?> alimentoId,
      Value<String> descricao,
      Value<double> gramas,
      Value<int> ordem,
      Value<int> rowid,
    });

final class $$IngredientesReceitaTableReferences
    extends
        BaseReferences<_$Banco, $IngredientesReceitaTable, IngredienteReceita> {
  $$IngredientesReceitaTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ReceitasTable _receitaIdTable(_$Banco db) =>
      db.receitas.createAlias('ingredientes_receita__receita_id__receitas__id');

  $$ReceitasTableProcessedTableManager get receitaId {
    final $_column = $_itemColumn<String>('receita_id')!;

    final manager = $$ReceitasTableTableManager(
      $_db,
      $_db.receitas,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_receitaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$IngredientesReceitaTableFilterComposer
    extends Composer<_$Banco, $IngredientesReceitaTable> {
  $$IngredientesReceitaTableFilterComposer({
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

  ColumnFilters<String> get alimentoId => $composableBuilder(
    column: $table.alimentoId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get descricao => $composableBuilder(
    column: $table.descricao,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get gramas => $composableBuilder(
    column: $table.gramas,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ordem => $composableBuilder(
    column: $table.ordem,
    builder: (column) => ColumnFilters(column),
  );

  $$ReceitasTableFilterComposer get receitaId {
    final $$ReceitasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.receitaId,
      referencedTable: $db.receitas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReceitasTableFilterComposer(
            $db: $db,
            $table: $db.receitas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$IngredientesReceitaTableOrderingComposer
    extends Composer<_$Banco, $IngredientesReceitaTable> {
  $$IngredientesReceitaTableOrderingComposer({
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

  ColumnOrderings<String> get alimentoId => $composableBuilder(
    column: $table.alimentoId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get descricao => $composableBuilder(
    column: $table.descricao,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get gramas => $composableBuilder(
    column: $table.gramas,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ordem => $composableBuilder(
    column: $table.ordem,
    builder: (column) => ColumnOrderings(column),
  );

  $$ReceitasTableOrderingComposer get receitaId {
    final $$ReceitasTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.receitaId,
      referencedTable: $db.receitas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReceitasTableOrderingComposer(
            $db: $db,
            $table: $db.receitas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$IngredientesReceitaTableAnnotationComposer
    extends Composer<_$Banco, $IngredientesReceitaTable> {
  $$IngredientesReceitaTableAnnotationComposer({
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

  GeneratedColumn<String> get alimentoId => $composableBuilder(
    column: $table.alimentoId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get descricao =>
      $composableBuilder(column: $table.descricao, builder: (column) => column);

  GeneratedColumn<double> get gramas =>
      $composableBuilder(column: $table.gramas, builder: (column) => column);

  GeneratedColumn<int> get ordem =>
      $composableBuilder(column: $table.ordem, builder: (column) => column);

  $$ReceitasTableAnnotationComposer get receitaId {
    final $$ReceitasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.receitaId,
      referencedTable: $db.receitas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReceitasTableAnnotationComposer(
            $db: $db,
            $table: $db.receitas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$IngredientesReceitaTableTableManager
    extends
        RootTableManager<
          _$Banco,
          $IngredientesReceitaTable,
          IngredienteReceita,
          $$IngredientesReceitaTableFilterComposer,
          $$IngredientesReceitaTableOrderingComposer,
          $$IngredientesReceitaTableAnnotationComposer,
          $$IngredientesReceitaTableCreateCompanionBuilder,
          $$IngredientesReceitaTableUpdateCompanionBuilder,
          (IngredienteReceita, $$IngredientesReceitaTableReferences),
          IngredienteReceita,
          PrefetchHooks Function({bool receitaId})
        > {
  $$IngredientesReceitaTableTableManager(
    _$Banco db,
    $IngredientesReceitaTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$IngredientesReceitaTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$IngredientesReceitaTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$IngredientesReceitaTableAnnotationComposer(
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
                Value<String> receitaId = const Value.absent(),
                Value<String?> alimentoId = const Value.absent(),
                Value<String> descricao = const Value.absent(),
                Value<double> gramas = const Value.absent(),
                Value<int> ordem = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => IngredientesReceitaCompanion(
                id: id,
                criadoEm: criadoEm,
                atualizadoEm: atualizadoEm,
                excluidoEm: excluidoEm,
                versao: versao,
                receitaId: receitaId,
                alimentoId: alimentoId,
                descricao: descricao,
                gramas: gramas,
                ordem: ordem,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime criadoEm,
                required DateTime atualizadoEm,
                Value<DateTime?> excluidoEm = const Value.absent(),
                Value<int> versao = const Value.absent(),
                required String receitaId,
                Value<String?> alimentoId = const Value.absent(),
                required String descricao,
                required double gramas,
                required int ordem,
                Value<int> rowid = const Value.absent(),
              }) => IngredientesReceitaCompanion.insert(
                id: id,
                criadoEm: criadoEm,
                atualizadoEm: atualizadoEm,
                excluidoEm: excluidoEm,
                versao: versao,
                receitaId: receitaId,
                alimentoId: alimentoId,
                descricao: descricao,
                gramas: gramas,
                ordem: ordem,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$IngredientesReceitaTable, IngredienteReceita>(
                    table,
                  ),
                  $$IngredientesReceitaTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({receitaId = false}) {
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
                    if (receitaId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.receitaId,
                        referencedTable: $$IngredientesReceitaTableReferences
                            ._receitaIdTable(db),
                        referencedColumn: $$IngredientesReceitaTableReferences
                            ._receitaIdTable(db)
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

typedef $$IngredientesReceitaTableProcessedTableManager =
    ProcessedTableManager<
      _$Banco,
      $IngredientesReceitaTable,
      IngredienteReceita,
      $$IngredientesReceitaTableFilterComposer,
      $$IngredientesReceitaTableOrderingComposer,
      $$IngredientesReceitaTableAnnotationComposer,
      $$IngredientesReceitaTableCreateCompanionBuilder,
      $$IngredientesReceitaTableUpdateCompanionBuilder,
      (IngredienteReceita, $$IngredientesReceitaTableReferences),
      IngredienteReceita,
      PrefetchHooks Function({bool receitaId})
    >;
typedef $$PreferenciasTableCreateCompanionBuilder =
    PreferenciasCompanion Function({
      required String id,
      required DateTime criadoEm,
      required DateTime atualizadoEm,
      Value<DateTime?> excluidoEm,
      Value<int> versao,
      required String alvoTipo,
      required String alvo,
      required String rotulo,
      required String tipo,
      Value<int> rowid,
    });
typedef $$PreferenciasTableUpdateCompanionBuilder =
    PreferenciasCompanion Function({
      Value<String> id,
      Value<DateTime> criadoEm,
      Value<DateTime> atualizadoEm,
      Value<DateTime?> excluidoEm,
      Value<int> versao,
      Value<String> alvoTipo,
      Value<String> alvo,
      Value<String> rotulo,
      Value<String> tipo,
      Value<int> rowid,
    });

class $$PreferenciasTableFilterComposer
    extends Composer<_$Banco, $PreferenciasTable> {
  $$PreferenciasTableFilterComposer({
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

  ColumnFilters<String> get alvoTipo => $composableBuilder(
    column: $table.alvoTipo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get alvo => $composableBuilder(
    column: $table.alvo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rotulo => $composableBuilder(
    column: $table.rotulo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PreferenciasTableOrderingComposer
    extends Composer<_$Banco, $PreferenciasTable> {
  $$PreferenciasTableOrderingComposer({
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

  ColumnOrderings<String> get alvoTipo => $composableBuilder(
    column: $table.alvoTipo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get alvo => $composableBuilder(
    column: $table.alvo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rotulo => $composableBuilder(
    column: $table.rotulo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PreferenciasTableAnnotationComposer
    extends Composer<_$Banco, $PreferenciasTable> {
  $$PreferenciasTableAnnotationComposer({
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

  GeneratedColumn<String> get alvoTipo =>
      $composableBuilder(column: $table.alvoTipo, builder: (column) => column);

  GeneratedColumn<String> get alvo =>
      $composableBuilder(column: $table.alvo, builder: (column) => column);

  GeneratedColumn<String> get rotulo =>
      $composableBuilder(column: $table.rotulo, builder: (column) => column);

  GeneratedColumn<String> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => column);
}

class $$PreferenciasTableTableManager
    extends
        RootTableManager<
          _$Banco,
          $PreferenciasTable,
          Preferencia,
          $$PreferenciasTableFilterComposer,
          $$PreferenciasTableOrderingComposer,
          $$PreferenciasTableAnnotationComposer,
          $$PreferenciasTableCreateCompanionBuilder,
          $$PreferenciasTableUpdateCompanionBuilder,
          (
            Preferencia,
            BaseReferences<_$Banco, $PreferenciasTable, Preferencia>,
          ),
          Preferencia,
          PrefetchHooks Function()
        > {
  $$PreferenciasTableTableManager(_$Banco db, $PreferenciasTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PreferenciasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PreferenciasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PreferenciasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> criadoEm = const Value.absent(),
                Value<DateTime> atualizadoEm = const Value.absent(),
                Value<DateTime?> excluidoEm = const Value.absent(),
                Value<int> versao = const Value.absent(),
                Value<String> alvoTipo = const Value.absent(),
                Value<String> alvo = const Value.absent(),
                Value<String> rotulo = const Value.absent(),
                Value<String> tipo = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PreferenciasCompanion(
                id: id,
                criadoEm: criadoEm,
                atualizadoEm: atualizadoEm,
                excluidoEm: excluidoEm,
                versao: versao,
                alvoTipo: alvoTipo,
                alvo: alvo,
                rotulo: rotulo,
                tipo: tipo,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime criadoEm,
                required DateTime atualizadoEm,
                Value<DateTime?> excluidoEm = const Value.absent(),
                Value<int> versao = const Value.absent(),
                required String alvoTipo,
                required String alvo,
                required String rotulo,
                required String tipo,
                Value<int> rowid = const Value.absent(),
              }) => PreferenciasCompanion.insert(
                id: id,
                criadoEm: criadoEm,
                atualizadoEm: atualizadoEm,
                excluidoEm: excluidoEm,
                versao: versao,
                alvoTipo: alvoTipo,
                alvo: alvo,
                rotulo: rotulo,
                tipo: tipo,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PreferenciasTable, Preferencia>(table),
                  BaseReferences<_$Banco, $PreferenciasTable, Preferencia>(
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

typedef $$PreferenciasTableProcessedTableManager =
    ProcessedTableManager<
      _$Banco,
      $PreferenciasTable,
      Preferencia,
      $$PreferenciasTableFilterComposer,
      $$PreferenciasTableOrderingComposer,
      $$PreferenciasTableAnnotationComposer,
      $$PreferenciasTableCreateCompanionBuilder,
      $$PreferenciasTableUpdateCompanionBuilder,
      (Preferencia, BaseReferences<_$Banco, $PreferenciasTable, Preferencia>),
      Preferencia,
      PrefetchHooks Function()
    >;
typedef $$AvaliacoesReceitaTableCreateCompanionBuilder =
    AvaliacoesReceitaCompanion Function({
      required String id,
      required DateTime criadoEm,
      required DateTime atualizadoEm,
      Value<DateTime?> excluidoEm,
      Value<int> versao,
      required String receitaId,
      required String tipoRefeicao,
      required String acao,
      required DateTime instante,
      required String dataLocal,
      Value<int> rowid,
    });
typedef $$AvaliacoesReceitaTableUpdateCompanionBuilder =
    AvaliacoesReceitaCompanion Function({
      Value<String> id,
      Value<DateTime> criadoEm,
      Value<DateTime> atualizadoEm,
      Value<DateTime?> excluidoEm,
      Value<int> versao,
      Value<String> receitaId,
      Value<String> tipoRefeicao,
      Value<String> acao,
      Value<DateTime> instante,
      Value<String> dataLocal,
      Value<int> rowid,
    });

final class $$AvaliacoesReceitaTableReferences
    extends BaseReferences<_$Banco, $AvaliacoesReceitaTable, AvaliacaoReceita> {
  $$AvaliacoesReceitaTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ReceitasTable _receitaIdTable(_$Banco db) =>
      db.receitas.createAlias('avaliacoes_receita__receita_id__receitas__id');

  $$ReceitasTableProcessedTableManager get receitaId {
    final $_column = $_itemColumn<String>('receita_id')!;

    final manager = $$ReceitasTableTableManager(
      $_db,
      $_db.receitas,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_receitaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$AvaliacoesReceitaTableFilterComposer
    extends Composer<_$Banco, $AvaliacoesReceitaTable> {
  $$AvaliacoesReceitaTableFilterComposer({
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

  ColumnFilters<String> get tipoRefeicao => $composableBuilder(
    column: $table.tipoRefeicao,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get acao => $composableBuilder(
    column: $table.acao,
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

  $$ReceitasTableFilterComposer get receitaId {
    final $$ReceitasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.receitaId,
      referencedTable: $db.receitas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReceitasTableFilterComposer(
            $db: $db,
            $table: $db.receitas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AvaliacoesReceitaTableOrderingComposer
    extends Composer<_$Banco, $AvaliacoesReceitaTable> {
  $$AvaliacoesReceitaTableOrderingComposer({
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

  ColumnOrderings<String> get tipoRefeicao => $composableBuilder(
    column: $table.tipoRefeicao,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get acao => $composableBuilder(
    column: $table.acao,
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

  $$ReceitasTableOrderingComposer get receitaId {
    final $$ReceitasTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.receitaId,
      referencedTable: $db.receitas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReceitasTableOrderingComposer(
            $db: $db,
            $table: $db.receitas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AvaliacoesReceitaTableAnnotationComposer
    extends Composer<_$Banco, $AvaliacoesReceitaTable> {
  $$AvaliacoesReceitaTableAnnotationComposer({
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

  GeneratedColumn<String> get tipoRefeicao => $composableBuilder(
    column: $table.tipoRefeicao,
    builder: (column) => column,
  );

  GeneratedColumn<String> get acao =>
      $composableBuilder(column: $table.acao, builder: (column) => column);

  GeneratedColumn<DateTime> get instante =>
      $composableBuilder(column: $table.instante, builder: (column) => column);

  GeneratedColumn<String> get dataLocal =>
      $composableBuilder(column: $table.dataLocal, builder: (column) => column);

  $$ReceitasTableAnnotationComposer get receitaId {
    final $$ReceitasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.receitaId,
      referencedTable: $db.receitas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReceitasTableAnnotationComposer(
            $db: $db,
            $table: $db.receitas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AvaliacoesReceitaTableTableManager
    extends
        RootTableManager<
          _$Banco,
          $AvaliacoesReceitaTable,
          AvaliacaoReceita,
          $$AvaliacoesReceitaTableFilterComposer,
          $$AvaliacoesReceitaTableOrderingComposer,
          $$AvaliacoesReceitaTableAnnotationComposer,
          $$AvaliacoesReceitaTableCreateCompanionBuilder,
          $$AvaliacoesReceitaTableUpdateCompanionBuilder,
          (AvaliacaoReceita, $$AvaliacoesReceitaTableReferences),
          AvaliacaoReceita,
          PrefetchHooks Function({bool receitaId})
        > {
  $$AvaliacoesReceitaTableTableManager(
    _$Banco db,
    $AvaliacoesReceitaTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AvaliacoesReceitaTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AvaliacoesReceitaTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AvaliacoesReceitaTableAnnotationComposer(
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
                Value<String> receitaId = const Value.absent(),
                Value<String> tipoRefeicao = const Value.absent(),
                Value<String> acao = const Value.absent(),
                Value<DateTime> instante = const Value.absent(),
                Value<String> dataLocal = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AvaliacoesReceitaCompanion(
                id: id,
                criadoEm: criadoEm,
                atualizadoEm: atualizadoEm,
                excluidoEm: excluidoEm,
                versao: versao,
                receitaId: receitaId,
                tipoRefeicao: tipoRefeicao,
                acao: acao,
                instante: instante,
                dataLocal: dataLocal,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime criadoEm,
                required DateTime atualizadoEm,
                Value<DateTime?> excluidoEm = const Value.absent(),
                Value<int> versao = const Value.absent(),
                required String receitaId,
                required String tipoRefeicao,
                required String acao,
                required DateTime instante,
                required String dataLocal,
                Value<int> rowid = const Value.absent(),
              }) => AvaliacoesReceitaCompanion.insert(
                id: id,
                criadoEm: criadoEm,
                atualizadoEm: atualizadoEm,
                excluidoEm: excluidoEm,
                versao: versao,
                receitaId: receitaId,
                tipoRefeicao: tipoRefeicao,
                acao: acao,
                instante: instante,
                dataLocal: dataLocal,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AvaliacoesReceitaTable, AvaliacaoReceita>(table),
                  $$AvaliacoesReceitaTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({receitaId = false}) {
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
                    if (receitaId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.receitaId,
                        referencedTable: $$AvaliacoesReceitaTableReferences
                            ._receitaIdTable(db),
                        referencedColumn: $$AvaliacoesReceitaTableReferences
                            ._receitaIdTable(db)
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

typedef $$AvaliacoesReceitaTableProcessedTableManager =
    ProcessedTableManager<
      _$Banco,
      $AvaliacoesReceitaTable,
      AvaliacaoReceita,
      $$AvaliacoesReceitaTableFilterComposer,
      $$AvaliacoesReceitaTableOrderingComposer,
      $$AvaliacoesReceitaTableAnnotationComposer,
      $$AvaliacoesReceitaTableCreateCompanionBuilder,
      $$AvaliacoesReceitaTableUpdateCompanionBuilder,
      (AvaliacaoReceita, $$AvaliacoesReceitaTableReferences),
      AvaliacaoReceita,
      PrefetchHooks Function({bool receitaId})
    >;
typedef $$HabitosTableCreateCompanionBuilder = HabitosCompanion Function({
  required String id,
  required DateTime criadoEm,
  required DateTime atualizadoEm,
  Value<DateTime?> excluidoEm,
  Value<int> versao,
  required String nome,
  Value<String?> icone,
  required String tipo,
  Value<String?> unidade,
  Value<double?> meta,
  Value<String> direcao,
  Value<String> frequencia,
  Value<String> diasSemana,
  Value<int?> vezesSemana,
  Value<String> fonte,
  Value<String?> modelo,
  Value<DateTime?> arquivadoEm,
  Value<int> rowid,
});
typedef $$HabitosTableUpdateCompanionBuilder = HabitosCompanion Function({
  Value<String> id,
  Value<DateTime> criadoEm,
  Value<DateTime> atualizadoEm,
  Value<DateTime?> excluidoEm,
  Value<int> versao,
  Value<String> nome,
  Value<String?> icone,
  Value<String> tipo,
  Value<String?> unidade,
  Value<double?> meta,
  Value<String> direcao,
  Value<String> frequencia,
  Value<String> diasSemana,
  Value<int?> vezesSemana,
  Value<String> fonte,
  Value<String?> modelo,
  Value<DateTime?> arquivadoEm,
  Value<int> rowid,
});

final class $$HabitosTableReferences
    extends BaseReferences<_$Banco, $HabitosTable, Habito> {
  $$HabitosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$RegistrosHabitoTable, List<RegistroHabito>>
  _registrosHabitoRefsTable(_$Banco db) => MultiTypedResultKey.fromTable(
    db.registrosHabito,
    aliasName: 'habitos__id__registros_habito__habito_id',
  );

  $$RegistrosHabitoTableProcessedTableManager get registrosHabitoRefs {
    final manager = $$RegistrosHabitoTableTableManager(
      $_db,
      $_db.registrosHabito,
    ).filter((f) => f.habitoId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _registrosHabitoRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$HabitosTableFilterComposer extends Composer<_$Banco, $HabitosTable> {
  $$HabitosTableFilterComposer({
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

  ColumnFilters<String> get icone => $composableBuilder(
    column: $table.icone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unidade => $composableBuilder(
    column: $table.unidade,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get meta => $composableBuilder(
    column: $table.meta,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get direcao => $composableBuilder(
    column: $table.direcao,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get frequencia => $composableBuilder(
    column: $table.frequencia,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get diasSemana => $composableBuilder(
    column: $table.diasSemana,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get vezesSemana => $composableBuilder(
    column: $table.vezesSemana,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fonte => $composableBuilder(
    column: $table.fonte,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get modelo => $composableBuilder(
    column: $table.modelo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get arquivadoEm => $composableBuilder(
    column: $table.arquivadoEm,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> registrosHabitoRefs(
    Expression<bool> Function($$RegistrosHabitoTableFilterComposer f) f,
  ) {
    final $$RegistrosHabitoTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.registrosHabito,
      getReferencedColumn: (t) => t.habitoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RegistrosHabitoTableFilterComposer(
            $db: $db,
            $table: $db.registrosHabito,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$HabitosTableOrderingComposer extends Composer<_$Banco, $HabitosTable> {
  $$HabitosTableOrderingComposer({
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

  ColumnOrderings<String> get icone => $composableBuilder(
    column: $table.icone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unidade => $composableBuilder(
    column: $table.unidade,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get meta => $composableBuilder(
    column: $table.meta,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get direcao => $composableBuilder(
    column: $table.direcao,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get frequencia => $composableBuilder(
    column: $table.frequencia,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get diasSemana => $composableBuilder(
    column: $table.diasSemana,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get vezesSemana => $composableBuilder(
    column: $table.vezesSemana,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fonte => $composableBuilder(
    column: $table.fonte,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get modelo => $composableBuilder(
    column: $table.modelo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get arquivadoEm => $composableBuilder(
    column: $table.arquivadoEm,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$HabitosTableAnnotationComposer
    extends Composer<_$Banco, $HabitosTable> {
  $$HabitosTableAnnotationComposer({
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

  GeneratedColumn<String> get icone =>
      $composableBuilder(column: $table.icone, builder: (column) => column);

  GeneratedColumn<String> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => column);

  GeneratedColumn<String> get unidade =>
      $composableBuilder(column: $table.unidade, builder: (column) => column);

  GeneratedColumn<double> get meta =>
      $composableBuilder(column: $table.meta, builder: (column) => column);

  GeneratedColumn<String> get direcao =>
      $composableBuilder(column: $table.direcao, builder: (column) => column);

  GeneratedColumn<String> get frequencia => $composableBuilder(
    column: $table.frequencia,
    builder: (column) => column,
  );

  GeneratedColumn<String> get diasSemana => $composableBuilder(
    column: $table.diasSemana,
    builder: (column) => column,
  );

  GeneratedColumn<int> get vezesSemana => $composableBuilder(
    column: $table.vezesSemana,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fonte =>
      $composableBuilder(column: $table.fonte, builder: (column) => column);

  GeneratedColumn<String> get modelo =>
      $composableBuilder(column: $table.modelo, builder: (column) => column);

  GeneratedColumn<DateTime> get arquivadoEm => $composableBuilder(
    column: $table.arquivadoEm,
    builder: (column) => column,
  );

  Expression<T> registrosHabitoRefs<T extends Object>(
    Expression<T> Function($$RegistrosHabitoTableAnnotationComposer a) f,
  ) {
    final $$RegistrosHabitoTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.registrosHabito,
      getReferencedColumn: (t) => t.habitoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RegistrosHabitoTableAnnotationComposer(
            $db: $db,
            $table: $db.registrosHabito,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$HabitosTableTableManager
    extends
        RootTableManager<
          _$Banco,
          $HabitosTable,
          Habito,
          $$HabitosTableFilterComposer,
          $$HabitosTableOrderingComposer,
          $$HabitosTableAnnotationComposer,
          $$HabitosTableCreateCompanionBuilder,
          $$HabitosTableUpdateCompanionBuilder,
          (Habito, $$HabitosTableReferences),
          Habito,
          PrefetchHooks Function({bool registrosHabitoRefs})
        > {
  $$HabitosTableTableManager(_$Banco db, $HabitosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HabitosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HabitosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HabitosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> criadoEm = const Value.absent(),
                Value<DateTime> atualizadoEm = const Value.absent(),
                Value<DateTime?> excluidoEm = const Value.absent(),
                Value<int> versao = const Value.absent(),
                Value<String> nome = const Value.absent(),
                Value<String?> icone = const Value.absent(),
                Value<String> tipo = const Value.absent(),
                Value<String?> unidade = const Value.absent(),
                Value<double?> meta = const Value.absent(),
                Value<String> direcao = const Value.absent(),
                Value<String> frequencia = const Value.absent(),
                Value<String> diasSemana = const Value.absent(),
                Value<int?> vezesSemana = const Value.absent(),
                Value<String> fonte = const Value.absent(),
                Value<String?> modelo = const Value.absent(),
                Value<DateTime?> arquivadoEm = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HabitosCompanion(
                id: id,
                criadoEm: criadoEm,
                atualizadoEm: atualizadoEm,
                excluidoEm: excluidoEm,
                versao: versao,
                nome: nome,
                icone: icone,
                tipo: tipo,
                unidade: unidade,
                meta: meta,
                direcao: direcao,
                frequencia: frequencia,
                diasSemana: diasSemana,
                vezesSemana: vezesSemana,
                fonte: fonte,
                modelo: modelo,
                arquivadoEm: arquivadoEm,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime criadoEm,
                required DateTime atualizadoEm,
                Value<DateTime?> excluidoEm = const Value.absent(),
                Value<int> versao = const Value.absent(),
                required String nome,
                Value<String?> icone = const Value.absent(),
                required String tipo,
                Value<String?> unidade = const Value.absent(),
                Value<double?> meta = const Value.absent(),
                Value<String> direcao = const Value.absent(),
                Value<String> frequencia = const Value.absent(),
                Value<String> diasSemana = const Value.absent(),
                Value<int?> vezesSemana = const Value.absent(),
                Value<String> fonte = const Value.absent(),
                Value<String?> modelo = const Value.absent(),
                Value<DateTime?> arquivadoEm = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HabitosCompanion.insert(
                id: id,
                criadoEm: criadoEm,
                atualizadoEm: atualizadoEm,
                excluidoEm: excluidoEm,
                versao: versao,
                nome: nome,
                icone: icone,
                tipo: tipo,
                unidade: unidade,
                meta: meta,
                direcao: direcao,
                frequencia: frequencia,
                diasSemana: diasSemana,
                vezesSemana: vezesSemana,
                fonte: fonte,
                modelo: modelo,
                arquivadoEm: arquivadoEm,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$HabitosTable, Habito>(table),
                  $$HabitosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({registrosHabitoRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (registrosHabitoRefs) db.registrosHabito,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (registrosHabitoRefs)
                    await $_getPrefetchedDataByColumns<
                      Habito,
                      $HabitosTable,
                      RegistroHabito,
                      $RegistrosHabitoTable
                    >(
                      currentTable: table,
                      referencedTable: $$HabitosTableReferences
                          ._registrosHabitoRefsTable(db),
                      managerFromTypedResult: (p0) => $$HabitosTableReferences(
                        db,
                        table,
                        p0,
                      ).registrosHabitoRefs,
                      currentColumn: 'id',
                      referencedColumn: 'habito_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$HabitosTableProcessedTableManager =
    ProcessedTableManager<
      _$Banco,
      $HabitosTable,
      Habito,
      $$HabitosTableFilterComposer,
      $$HabitosTableOrderingComposer,
      $$HabitosTableAnnotationComposer,
      $$HabitosTableCreateCompanionBuilder,
      $$HabitosTableUpdateCompanionBuilder,
      (Habito, $$HabitosTableReferences),
      Habito,
      PrefetchHooks Function({bool registrosHabitoRefs})
    >;
typedef $$RegistrosHabitoTableCreateCompanionBuilder =
    RegistrosHabitoCompanion Function({
      required String id,
      required DateTime criadoEm,
      required DateTime atualizadoEm,
      Value<DateTime?> excluidoEm,
      Value<int> versao,
      required String habitoId,
      required String dataLocal,
      required double valor,
      Value<double?> metaVigente,
      Value<String> origem,
      required DateTime instante,
      required String fuso,
      Value<int> rowid,
    });
typedef $$RegistrosHabitoTableUpdateCompanionBuilder =
    RegistrosHabitoCompanion Function({
      Value<String> id,
      Value<DateTime> criadoEm,
      Value<DateTime> atualizadoEm,
      Value<DateTime?> excluidoEm,
      Value<int> versao,
      Value<String> habitoId,
      Value<String> dataLocal,
      Value<double> valor,
      Value<double?> metaVigente,
      Value<String> origem,
      Value<DateTime> instante,
      Value<String> fuso,
      Value<int> rowid,
    });

final class $$RegistrosHabitoTableReferences
    extends BaseReferences<_$Banco, $RegistrosHabitoTable, RegistroHabito> {
  $$RegistrosHabitoTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $HabitosTable _habitoIdTable(_$Banco db) =>
      db.habitos.createAlias('registros_habito__habito_id__habitos__id');

  $$HabitosTableProcessedTableManager get habitoId {
    final $_column = $_itemColumn<String>('habito_id')!;

    final manager = $$HabitosTableTableManager(
      $_db,
      $_db.habitos,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_habitoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$RegistrosHabitoTableFilterComposer
    extends Composer<_$Banco, $RegistrosHabitoTable> {
  $$RegistrosHabitoTableFilterComposer({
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

  ColumnFilters<String> get dataLocal => $composableBuilder(
    column: $table.dataLocal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get valor => $composableBuilder(
    column: $table.valor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get metaVigente => $composableBuilder(
    column: $table.metaVigente,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get origem => $composableBuilder(
    column: $table.origem,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get instante => $composableBuilder(
    column: $table.instante,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fuso => $composableBuilder(
    column: $table.fuso,
    builder: (column) => ColumnFilters(column),
  );

  $$HabitosTableFilterComposer get habitoId {
    final $$HabitosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.habitoId,
      referencedTable: $db.habitos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HabitosTableFilterComposer(
            $db: $db,
            $table: $db.habitos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RegistrosHabitoTableOrderingComposer
    extends Composer<_$Banco, $RegistrosHabitoTable> {
  $$RegistrosHabitoTableOrderingComposer({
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

  ColumnOrderings<String> get dataLocal => $composableBuilder(
    column: $table.dataLocal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get valor => $composableBuilder(
    column: $table.valor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get metaVigente => $composableBuilder(
    column: $table.metaVigente,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get origem => $composableBuilder(
    column: $table.origem,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get instante => $composableBuilder(
    column: $table.instante,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fuso => $composableBuilder(
    column: $table.fuso,
    builder: (column) => ColumnOrderings(column),
  );

  $$HabitosTableOrderingComposer get habitoId {
    final $$HabitosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.habitoId,
      referencedTable: $db.habitos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HabitosTableOrderingComposer(
            $db: $db,
            $table: $db.habitos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RegistrosHabitoTableAnnotationComposer
    extends Composer<_$Banco, $RegistrosHabitoTable> {
  $$RegistrosHabitoTableAnnotationComposer({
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

  GeneratedColumn<String> get dataLocal =>
      $composableBuilder(column: $table.dataLocal, builder: (column) => column);

  GeneratedColumn<double> get valor =>
      $composableBuilder(column: $table.valor, builder: (column) => column);

  GeneratedColumn<double> get metaVigente => $composableBuilder(
    column: $table.metaVigente,
    builder: (column) => column,
  );

  GeneratedColumn<String> get origem =>
      $composableBuilder(column: $table.origem, builder: (column) => column);

  GeneratedColumn<DateTime> get instante =>
      $composableBuilder(column: $table.instante, builder: (column) => column);

  GeneratedColumn<String> get fuso =>
      $composableBuilder(column: $table.fuso, builder: (column) => column);

  $$HabitosTableAnnotationComposer get habitoId {
    final $$HabitosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.habitoId,
      referencedTable: $db.habitos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HabitosTableAnnotationComposer(
            $db: $db,
            $table: $db.habitos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RegistrosHabitoTableTableManager
    extends
        RootTableManager<
          _$Banco,
          $RegistrosHabitoTable,
          RegistroHabito,
          $$RegistrosHabitoTableFilterComposer,
          $$RegistrosHabitoTableOrderingComposer,
          $$RegistrosHabitoTableAnnotationComposer,
          $$RegistrosHabitoTableCreateCompanionBuilder,
          $$RegistrosHabitoTableUpdateCompanionBuilder,
          (RegistroHabito, $$RegistrosHabitoTableReferences),
          RegistroHabito,
          PrefetchHooks Function({bool habitoId})
        > {
  $$RegistrosHabitoTableTableManager(_$Banco db, $RegistrosHabitoTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RegistrosHabitoTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RegistrosHabitoTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RegistrosHabitoTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> criadoEm = const Value.absent(),
                Value<DateTime> atualizadoEm = const Value.absent(),
                Value<DateTime?> excluidoEm = const Value.absent(),
                Value<int> versao = const Value.absent(),
                Value<String> habitoId = const Value.absent(),
                Value<String> dataLocal = const Value.absent(),
                Value<double> valor = const Value.absent(),
                Value<double?> metaVigente = const Value.absent(),
                Value<String> origem = const Value.absent(),
                Value<DateTime> instante = const Value.absent(),
                Value<String> fuso = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RegistrosHabitoCompanion(
                id: id,
                criadoEm: criadoEm,
                atualizadoEm: atualizadoEm,
                excluidoEm: excluidoEm,
                versao: versao,
                habitoId: habitoId,
                dataLocal: dataLocal,
                valor: valor,
                metaVigente: metaVigente,
                origem: origem,
                instante: instante,
                fuso: fuso,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime criadoEm,
                required DateTime atualizadoEm,
                Value<DateTime?> excluidoEm = const Value.absent(),
                Value<int> versao = const Value.absent(),
                required String habitoId,
                required String dataLocal,
                required double valor,
                Value<double?> metaVigente = const Value.absent(),
                Value<String> origem = const Value.absent(),
                required DateTime instante,
                required String fuso,
                Value<int> rowid = const Value.absent(),
              }) => RegistrosHabitoCompanion.insert(
                id: id,
                criadoEm: criadoEm,
                atualizadoEm: atualizadoEm,
                excluidoEm: excluidoEm,
                versao: versao,
                habitoId: habitoId,
                dataLocal: dataLocal,
                valor: valor,
                metaVigente: metaVigente,
                origem: origem,
                instante: instante,
                fuso: fuso,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RegistrosHabitoTable, RegistroHabito>(table),
                  $$RegistrosHabitoTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({habitoId = false}) {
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
                    if (habitoId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.habitoId,
                        referencedTable: $$RegistrosHabitoTableReferences
                            ._habitoIdTable(db),
                        referencedColumn: $$RegistrosHabitoTableReferences
                            ._habitoIdTable(db)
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

typedef $$RegistrosHabitoTableProcessedTableManager =
    ProcessedTableManager<
      _$Banco,
      $RegistrosHabitoTable,
      RegistroHabito,
      $$RegistrosHabitoTableFilterComposer,
      $$RegistrosHabitoTableOrderingComposer,
      $$RegistrosHabitoTableAnnotationComposer,
      $$RegistrosHabitoTableCreateCompanionBuilder,
      $$RegistrosHabitoTableUpdateCompanionBuilder,
      (RegistroHabito, $$RegistrosHabitoTableReferences),
      RegistroHabito,
      PrefetchHooks Function({bool habitoId})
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
  $$ExerciciosTableTableManager get exercicios =>
      $$ExerciciosTableTableManager(_db, _db.exercicios);
  $$ModelosTreinoTableTableManager get modelosTreino =>
      $$ModelosTreinoTableTableManager(_db, _db.modelosTreino);
  $$ItensModeloTableTableManager get itensModelo =>
      $$ItensModeloTableTableManager(_db, _db.itensModelo);
  $$SessoesTreinoTableTableManager get sessoesTreino =>
      $$SessoesTreinoTableTableManager(_db, _db.sessoesTreino);
  $$SeriesTableTableManager get series =>
      $$SeriesTableTableManager(_db, _db.series);
  $$ReceitasTableTableManager get receitas =>
      $$ReceitasTableTableManager(_db, _db.receitas);
  $$IngredientesReceitaTableTableManager get ingredientesReceita =>
      $$IngredientesReceitaTableTableManager(_db, _db.ingredientesReceita);
  $$PreferenciasTableTableManager get preferencias =>
      $$PreferenciasTableTableManager(_db, _db.preferencias);
  $$AvaliacoesReceitaTableTableManager get avaliacoesReceita =>
      $$AvaliacoesReceitaTableTableManager(_db, _db.avaliacoesReceita);
  $$HabitosTableTableManager get habitos =>
      $$HabitosTableTableManager(_db, _db.habitos);
  $$RegistrosHabitoTableTableManager get registrosHabito =>
      $$RegistrosHabitoTableTableManager(_db, _db.registrosHabito);
}
