// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_state_database.dart';

// ignore_for_file: type=lint
class $FarmsTable extends Farms with TableInfo<$FarmsTable, FarmRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FarmsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _provinceIdMeta = const VerificationMeta(
    'provinceId',
  );
  @override
  late final GeneratedColumn<int> provinceId = GeneratedColumn<int>(
    'province_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _areaJeribMeta = const VerificationMeta(
    'areaJerib',
  );
  @override
  late final GeneratedColumn<double> areaJerib = GeneratedColumn<double>(
    'area_jerib',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _soilTypeIdMeta = const VerificationMeta(
    'soilTypeId',
  );
  @override
  late final GeneratedColumn<int> soilTypeId = GeneratedColumn<int>(
    'soil_type_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _climateOverrideMeta = const VerificationMeta(
    'climateOverride',
  );
  @override
  late final GeneratedColumn<String> climateOverride = GeneratedColumn<String>(
    'climate_override',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: DateTime.now,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    provinceId,
    areaJerib,
    soilTypeId,
    climateOverride,
    createdAt,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'farms';
  @override
  VerificationContext validateIntegrity(
    Insertable<FarmRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('province_id')) {
      context.handle(
        _provinceIdMeta,
        provinceId.isAcceptableOrUnknown(data['province_id']!, _provinceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_provinceIdMeta);
    }
    if (data.containsKey('area_jerib')) {
      context.handle(
        _areaJeribMeta,
        areaJerib.isAcceptableOrUnknown(data['area_jerib']!, _areaJeribMeta),
      );
    } else if (isInserting) {
      context.missing(_areaJeribMeta);
    }
    if (data.containsKey('soil_type_id')) {
      context.handle(
        _soilTypeIdMeta,
        soilTypeId.isAcceptableOrUnknown(
          data['soil_type_id']!,
          _soilTypeIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_soilTypeIdMeta);
    }
    if (data.containsKey('climate_override')) {
      context.handle(
        _climateOverrideMeta,
        climateOverride.isAcceptableOrUnknown(
          data['climate_override']!,
          _climateOverrideMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FarmRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FarmRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      provinceId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}province_id'],
      )!,
      areaJerib: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}area_jerib'],
      )!,
      soilTypeId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}soil_type_id'],
      )!,
      climateOverride: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}climate_override'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $FarmsTable createAlias(String alias) {
    return $FarmsTable(attachedDatabase, alias);
  }
}

class FarmRow extends DataClass implements Insertable<FarmRow> {
  final int id;
  final String name;
  final int provinceId;
  final double areaJerib;
  final int soilTypeId;
  final String? climateOverride;
  final DateTime createdAt;
  final String? notes;
  const FarmRow({
    required this.id,
    required this.name,
    required this.provinceId,
    required this.areaJerib,
    required this.soilTypeId,
    this.climateOverride,
    required this.createdAt,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['province_id'] = Variable<int>(provinceId);
    map['area_jerib'] = Variable<double>(areaJerib);
    map['soil_type_id'] = Variable<int>(soilTypeId);
    if (!nullToAbsent || climateOverride != null) {
      map['climate_override'] = Variable<String>(climateOverride);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  FarmsCompanion toCompanion(bool nullToAbsent) {
    return FarmsCompanion(
      id: Value(id),
      name: Value(name),
      provinceId: Value(provinceId),
      areaJerib: Value(areaJerib),
      soilTypeId: Value(soilTypeId),
      climateOverride: climateOverride == null && nullToAbsent
          ? const Value.absent()
          : Value(climateOverride),
      createdAt: Value(createdAt),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory FarmRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FarmRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      provinceId: serializer.fromJson<int>(json['provinceId']),
      areaJerib: serializer.fromJson<double>(json['areaJerib']),
      soilTypeId: serializer.fromJson<int>(json['soilTypeId']),
      climateOverride: serializer.fromJson<String?>(json['climateOverride']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'provinceId': serializer.toJson<int>(provinceId),
      'areaJerib': serializer.toJson<double>(areaJerib),
      'soilTypeId': serializer.toJson<int>(soilTypeId),
      'climateOverride': serializer.toJson<String?>(climateOverride),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  FarmRow copyWith({
    int? id,
    String? name,
    int? provinceId,
    double? areaJerib,
    int? soilTypeId,
    Value<String?> climateOverride = const Value.absent(),
    DateTime? createdAt,
    Value<String?> notes = const Value.absent(),
  }) => FarmRow(
    id: id ?? this.id,
    name: name ?? this.name,
    provinceId: provinceId ?? this.provinceId,
    areaJerib: areaJerib ?? this.areaJerib,
    soilTypeId: soilTypeId ?? this.soilTypeId,
    climateOverride: climateOverride.present
        ? climateOverride.value
        : this.climateOverride,
    createdAt: createdAt ?? this.createdAt,
    notes: notes.present ? notes.value : this.notes,
  );
  FarmRow copyWithCompanion(FarmsCompanion data) {
    return FarmRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      provinceId: data.provinceId.present
          ? data.provinceId.value
          : this.provinceId,
      areaJerib: data.areaJerib.present ? data.areaJerib.value : this.areaJerib,
      soilTypeId: data.soilTypeId.present
          ? data.soilTypeId.value
          : this.soilTypeId,
      climateOverride: data.climateOverride.present
          ? data.climateOverride.value
          : this.climateOverride,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FarmRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('provinceId: $provinceId, ')
          ..write('areaJerib: $areaJerib, ')
          ..write('soilTypeId: $soilTypeId, ')
          ..write('climateOverride: $climateOverride, ')
          ..write('createdAt: $createdAt, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    provinceId,
    areaJerib,
    soilTypeId,
    climateOverride,
    createdAt,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FarmRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.provinceId == this.provinceId &&
          other.areaJerib == this.areaJerib &&
          other.soilTypeId == this.soilTypeId &&
          other.climateOverride == this.climateOverride &&
          other.createdAt == this.createdAt &&
          other.notes == this.notes);
}

class FarmsCompanion extends UpdateCompanion<FarmRow> {
  final Value<int> id;
  final Value<String> name;
  final Value<int> provinceId;
  final Value<double> areaJerib;
  final Value<int> soilTypeId;
  final Value<String?> climateOverride;
  final Value<DateTime> createdAt;
  final Value<String?> notes;
  const FarmsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.provinceId = const Value.absent(),
    this.areaJerib = const Value.absent(),
    this.soilTypeId = const Value.absent(),
    this.climateOverride = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.notes = const Value.absent(),
  });
  FarmsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required int provinceId,
    required double areaJerib,
    required int soilTypeId,
    this.climateOverride = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.notes = const Value.absent(),
  }) : name = Value(name),
       provinceId = Value(provinceId),
       areaJerib = Value(areaJerib),
       soilTypeId = Value(soilTypeId);
  static Insertable<FarmRow> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? provinceId,
    Expression<double>? areaJerib,
    Expression<int>? soilTypeId,
    Expression<String>? climateOverride,
    Expression<DateTime>? createdAt,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (provinceId != null) 'province_id': provinceId,
      if (areaJerib != null) 'area_jerib': areaJerib,
      if (soilTypeId != null) 'soil_type_id': soilTypeId,
      if (climateOverride != null) 'climate_override': climateOverride,
      if (createdAt != null) 'created_at': createdAt,
      if (notes != null) 'notes': notes,
    });
  }

  FarmsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<int>? provinceId,
    Value<double>? areaJerib,
    Value<int>? soilTypeId,
    Value<String?>? climateOverride,
    Value<DateTime>? createdAt,
    Value<String?>? notes,
  }) {
    return FarmsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      provinceId: provinceId ?? this.provinceId,
      areaJerib: areaJerib ?? this.areaJerib,
      soilTypeId: soilTypeId ?? this.soilTypeId,
      climateOverride: climateOverride ?? this.climateOverride,
      createdAt: createdAt ?? this.createdAt,
      notes: notes ?? this.notes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (provinceId.present) {
      map['province_id'] = Variable<int>(provinceId.value);
    }
    if (areaJerib.present) {
      map['area_jerib'] = Variable<double>(areaJerib.value);
    }
    if (soilTypeId.present) {
      map['soil_type_id'] = Variable<int>(soilTypeId.value);
    }
    if (climateOverride.present) {
      map['climate_override'] = Variable<String>(climateOverride.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FarmsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('provinceId: $provinceId, ')
          ..write('areaJerib: $areaJerib, ')
          ..write('soilTypeId: $soilTypeId, ')
          ..write('climateOverride: $climateOverride, ')
          ..write('createdAt: $createdAt, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

class $CropDiaryEntriesTable extends CropDiaryEntries
    with TableInfo<$CropDiaryEntriesTable, CropDiaryEntryRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CropDiaryEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _farmIdMeta = const VerificationMeta('farmId');
  @override
  late final GeneratedColumn<int> farmId = GeneratedColumn<int>(
    'farm_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES farms (id)',
    ),
  );
  static const VerificationMeta _cropIdMeta = const VerificationMeta('cropId');
  @override
  late final GeneratedColumn<int> cropId = GeneratedColumn<int>(
    'crop_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _plantedOnMeta = const VerificationMeta(
    'plantedOn',
  );
  @override
  late final GeneratedColumn<DateTime> plantedOn = GeneratedColumn<DateTime>(
    'planted_on',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _expectedHarvestOnMeta = const VerificationMeta(
    'expectedHarvestOn',
  );
  @override
  late final GeneratedColumn<DateTime> expectedHarvestOn =
      GeneratedColumn<DateTime>(
        'expected_harvest_on',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _actualYieldTMeta = const VerificationMeta(
    'actualYieldT',
  );
  @override
  late final GeneratedColumn<double> actualYieldT = GeneratedColumn<double>(
    'actual_yield_t',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _photoPathMeta = const VerificationMeta(
    'photoPath',
  );
  @override
  late final GeneratedColumn<String> photoPath = GeneratedColumn<String>(
    'photo_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    farmId,
    cropId,
    plantedOn,
    expectedHarvestOn,
    actualYieldT,
    notes,
    photoPath,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'crop_diary_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<CropDiaryEntryRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('farm_id')) {
      context.handle(
        _farmIdMeta,
        farmId.isAcceptableOrUnknown(data['farm_id']!, _farmIdMeta),
      );
    } else if (isInserting) {
      context.missing(_farmIdMeta);
    }
    if (data.containsKey('crop_id')) {
      context.handle(
        _cropIdMeta,
        cropId.isAcceptableOrUnknown(data['crop_id']!, _cropIdMeta),
      );
    } else if (isInserting) {
      context.missing(_cropIdMeta);
    }
    if (data.containsKey('planted_on')) {
      context.handle(
        _plantedOnMeta,
        plantedOn.isAcceptableOrUnknown(data['planted_on']!, _plantedOnMeta),
      );
    } else if (isInserting) {
      context.missing(_plantedOnMeta);
    }
    if (data.containsKey('expected_harvest_on')) {
      context.handle(
        _expectedHarvestOnMeta,
        expectedHarvestOn.isAcceptableOrUnknown(
          data['expected_harvest_on']!,
          _expectedHarvestOnMeta,
        ),
      );
    }
    if (data.containsKey('actual_yield_t')) {
      context.handle(
        _actualYieldTMeta,
        actualYieldT.isAcceptableOrUnknown(
          data['actual_yield_t']!,
          _actualYieldTMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('photo_path')) {
      context.handle(
        _photoPathMeta,
        photoPath.isAcceptableOrUnknown(data['photo_path']!, _photoPathMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CropDiaryEntryRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CropDiaryEntryRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      farmId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}farm_id'],
      )!,
      cropId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}crop_id'],
      )!,
      plantedOn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}planted_on'],
      )!,
      expectedHarvestOn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}expected_harvest_on'],
      ),
      actualYieldT: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}actual_yield_t'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      photoPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}photo_path'],
      ),
    );
  }

  @override
  $CropDiaryEntriesTable createAlias(String alias) {
    return $CropDiaryEntriesTable(attachedDatabase, alias);
  }
}

class CropDiaryEntryRow extends DataClass
    implements Insertable<CropDiaryEntryRow> {
  final int id;
  final int farmId;
  final int cropId;
  final DateTime plantedOn;
  final DateTime? expectedHarvestOn;
  final double? actualYieldT;
  final String? notes;
  final String? photoPath;
  const CropDiaryEntryRow({
    required this.id,
    required this.farmId,
    required this.cropId,
    required this.plantedOn,
    this.expectedHarvestOn,
    this.actualYieldT,
    this.notes,
    this.photoPath,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['farm_id'] = Variable<int>(farmId);
    map['crop_id'] = Variable<int>(cropId);
    map['planted_on'] = Variable<DateTime>(plantedOn);
    if (!nullToAbsent || expectedHarvestOn != null) {
      map['expected_harvest_on'] = Variable<DateTime>(expectedHarvestOn);
    }
    if (!nullToAbsent || actualYieldT != null) {
      map['actual_yield_t'] = Variable<double>(actualYieldT);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || photoPath != null) {
      map['photo_path'] = Variable<String>(photoPath);
    }
    return map;
  }

  CropDiaryEntriesCompanion toCompanion(bool nullToAbsent) {
    return CropDiaryEntriesCompanion(
      id: Value(id),
      farmId: Value(farmId),
      cropId: Value(cropId),
      plantedOn: Value(plantedOn),
      expectedHarvestOn: expectedHarvestOn == null && nullToAbsent
          ? const Value.absent()
          : Value(expectedHarvestOn),
      actualYieldT: actualYieldT == null && nullToAbsent
          ? const Value.absent()
          : Value(actualYieldT),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      photoPath: photoPath == null && nullToAbsent
          ? const Value.absent()
          : Value(photoPath),
    );
  }

  factory CropDiaryEntryRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CropDiaryEntryRow(
      id: serializer.fromJson<int>(json['id']),
      farmId: serializer.fromJson<int>(json['farmId']),
      cropId: serializer.fromJson<int>(json['cropId']),
      plantedOn: serializer.fromJson<DateTime>(json['plantedOn']),
      expectedHarvestOn: serializer.fromJson<DateTime?>(
        json['expectedHarvestOn'],
      ),
      actualYieldT: serializer.fromJson<double?>(json['actualYieldT']),
      notes: serializer.fromJson<String?>(json['notes']),
      photoPath: serializer.fromJson<String?>(json['photoPath']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'farmId': serializer.toJson<int>(farmId),
      'cropId': serializer.toJson<int>(cropId),
      'plantedOn': serializer.toJson<DateTime>(plantedOn),
      'expectedHarvestOn': serializer.toJson<DateTime?>(expectedHarvestOn),
      'actualYieldT': serializer.toJson<double?>(actualYieldT),
      'notes': serializer.toJson<String?>(notes),
      'photoPath': serializer.toJson<String?>(photoPath),
    };
  }

  CropDiaryEntryRow copyWith({
    int? id,
    int? farmId,
    int? cropId,
    DateTime? plantedOn,
    Value<DateTime?> expectedHarvestOn = const Value.absent(),
    Value<double?> actualYieldT = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    Value<String?> photoPath = const Value.absent(),
  }) => CropDiaryEntryRow(
    id: id ?? this.id,
    farmId: farmId ?? this.farmId,
    cropId: cropId ?? this.cropId,
    plantedOn: plantedOn ?? this.plantedOn,
    expectedHarvestOn: expectedHarvestOn.present
        ? expectedHarvestOn.value
        : this.expectedHarvestOn,
    actualYieldT: actualYieldT.present ? actualYieldT.value : this.actualYieldT,
    notes: notes.present ? notes.value : this.notes,
    photoPath: photoPath.present ? photoPath.value : this.photoPath,
  );
  CropDiaryEntryRow copyWithCompanion(CropDiaryEntriesCompanion data) {
    return CropDiaryEntryRow(
      id: data.id.present ? data.id.value : this.id,
      farmId: data.farmId.present ? data.farmId.value : this.farmId,
      cropId: data.cropId.present ? data.cropId.value : this.cropId,
      plantedOn: data.plantedOn.present ? data.plantedOn.value : this.plantedOn,
      expectedHarvestOn: data.expectedHarvestOn.present
          ? data.expectedHarvestOn.value
          : this.expectedHarvestOn,
      actualYieldT: data.actualYieldT.present
          ? data.actualYieldT.value
          : this.actualYieldT,
      notes: data.notes.present ? data.notes.value : this.notes,
      photoPath: data.photoPath.present ? data.photoPath.value : this.photoPath,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CropDiaryEntryRow(')
          ..write('id: $id, ')
          ..write('farmId: $farmId, ')
          ..write('cropId: $cropId, ')
          ..write('plantedOn: $plantedOn, ')
          ..write('expectedHarvestOn: $expectedHarvestOn, ')
          ..write('actualYieldT: $actualYieldT, ')
          ..write('notes: $notes, ')
          ..write('photoPath: $photoPath')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    farmId,
    cropId,
    plantedOn,
    expectedHarvestOn,
    actualYieldT,
    notes,
    photoPath,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CropDiaryEntryRow &&
          other.id == this.id &&
          other.farmId == this.farmId &&
          other.cropId == this.cropId &&
          other.plantedOn == this.plantedOn &&
          other.expectedHarvestOn == this.expectedHarvestOn &&
          other.actualYieldT == this.actualYieldT &&
          other.notes == this.notes &&
          other.photoPath == this.photoPath);
}

class CropDiaryEntriesCompanion extends UpdateCompanion<CropDiaryEntryRow> {
  final Value<int> id;
  final Value<int> farmId;
  final Value<int> cropId;
  final Value<DateTime> plantedOn;
  final Value<DateTime?> expectedHarvestOn;
  final Value<double?> actualYieldT;
  final Value<String?> notes;
  final Value<String?> photoPath;
  const CropDiaryEntriesCompanion({
    this.id = const Value.absent(),
    this.farmId = const Value.absent(),
    this.cropId = const Value.absent(),
    this.plantedOn = const Value.absent(),
    this.expectedHarvestOn = const Value.absent(),
    this.actualYieldT = const Value.absent(),
    this.notes = const Value.absent(),
    this.photoPath = const Value.absent(),
  });
  CropDiaryEntriesCompanion.insert({
    this.id = const Value.absent(),
    required int farmId,
    required int cropId,
    required DateTime plantedOn,
    this.expectedHarvestOn = const Value.absent(),
    this.actualYieldT = const Value.absent(),
    this.notes = const Value.absent(),
    this.photoPath = const Value.absent(),
  }) : farmId = Value(farmId),
       cropId = Value(cropId),
       plantedOn = Value(plantedOn);
  static Insertable<CropDiaryEntryRow> custom({
    Expression<int>? id,
    Expression<int>? farmId,
    Expression<int>? cropId,
    Expression<DateTime>? plantedOn,
    Expression<DateTime>? expectedHarvestOn,
    Expression<double>? actualYieldT,
    Expression<String>? notes,
    Expression<String>? photoPath,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (farmId != null) 'farm_id': farmId,
      if (cropId != null) 'crop_id': cropId,
      if (plantedOn != null) 'planted_on': plantedOn,
      if (expectedHarvestOn != null) 'expected_harvest_on': expectedHarvestOn,
      if (actualYieldT != null) 'actual_yield_t': actualYieldT,
      if (notes != null) 'notes': notes,
      if (photoPath != null) 'photo_path': photoPath,
    });
  }

  CropDiaryEntriesCompanion copyWith({
    Value<int>? id,
    Value<int>? farmId,
    Value<int>? cropId,
    Value<DateTime>? plantedOn,
    Value<DateTime?>? expectedHarvestOn,
    Value<double?>? actualYieldT,
    Value<String?>? notes,
    Value<String?>? photoPath,
  }) {
    return CropDiaryEntriesCompanion(
      id: id ?? this.id,
      farmId: farmId ?? this.farmId,
      cropId: cropId ?? this.cropId,
      plantedOn: plantedOn ?? this.plantedOn,
      expectedHarvestOn: expectedHarvestOn ?? this.expectedHarvestOn,
      actualYieldT: actualYieldT ?? this.actualYieldT,
      notes: notes ?? this.notes,
      photoPath: photoPath ?? this.photoPath,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (farmId.present) {
      map['farm_id'] = Variable<int>(farmId.value);
    }
    if (cropId.present) {
      map['crop_id'] = Variable<int>(cropId.value);
    }
    if (plantedOn.present) {
      map['planted_on'] = Variable<DateTime>(plantedOn.value);
    }
    if (expectedHarvestOn.present) {
      map['expected_harvest_on'] = Variable<DateTime>(expectedHarvestOn.value);
    }
    if (actualYieldT.present) {
      map['actual_yield_t'] = Variable<double>(actualYieldT.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (photoPath.present) {
      map['photo_path'] = Variable<String>(photoPath.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CropDiaryEntriesCompanion(')
          ..write('id: $id, ')
          ..write('farmId: $farmId, ')
          ..write('cropId: $cropId, ')
          ..write('plantedOn: $plantedOn, ')
          ..write('expectedHarvestOn: $expectedHarvestOn, ')
          ..write('actualYieldT: $actualYieldT, ')
          ..write('notes: $notes, ')
          ..write('photoPath: $photoPath')
          ..write(')'))
        .toString();
  }
}

class $RecommendationsTable extends Recommendations
    with TableInfo<$RecommendationsTable, RecommendationRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RecommendationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _farmIdMeta = const VerificationMeta('farmId');
  @override
  late final GeneratedColumn<int> farmId = GeneratedColumn<int>(
    'farm_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES farms (id)',
    ),
  );
  static const VerificationMeta _cropIdMeta = const VerificationMeta('cropId');
  @override
  late final GeneratedColumn<int> cropId = GeneratedColumn<int>(
    'crop_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _generatedAtMeta = const VerificationMeta(
    'generatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> generatedAt = GeneratedColumn<DateTime>(
    'generated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: DateTime.now,
  );
  static const VerificationMeta _languageMeta = const VerificationMeta(
    'language',
  );
  @override
  late final GeneratedColumn<String> language = GeneratedColumn<String>(
    'language',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadJsonMeta = const VerificationMeta(
    'payloadJson',
  );
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
    'payload_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _planVersionMeta = const VerificationMeta(
    'planVersion',
  );
  @override
  late final GeneratedColumn<int> planVersion = GeneratedColumn<int>(
    'plan_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    farmId,
    cropId,
    generatedAt,
    language,
    payloadJson,
    planVersion,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recommendations';
  @override
  VerificationContext validateIntegrity(
    Insertable<RecommendationRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('farm_id')) {
      context.handle(
        _farmIdMeta,
        farmId.isAcceptableOrUnknown(data['farm_id']!, _farmIdMeta),
      );
    }
    if (data.containsKey('crop_id')) {
      context.handle(
        _cropIdMeta,
        cropId.isAcceptableOrUnknown(data['crop_id']!, _cropIdMeta),
      );
    } else if (isInserting) {
      context.missing(_cropIdMeta);
    }
    if (data.containsKey('generated_at')) {
      context.handle(
        _generatedAtMeta,
        generatedAt.isAcceptableOrUnknown(
          data['generated_at']!,
          _generatedAtMeta,
        ),
      );
    }
    if (data.containsKey('language')) {
      context.handle(
        _languageMeta,
        language.isAcceptableOrUnknown(data['language']!, _languageMeta),
      );
    } else if (isInserting) {
      context.missing(_languageMeta);
    }
    if (data.containsKey('payload_json')) {
      context.handle(
        _payloadJsonMeta,
        payloadJson.isAcceptableOrUnknown(
          data['payload_json']!,
          _payloadJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    if (data.containsKey('plan_version')) {
      context.handle(
        _planVersionMeta,
        planVersion.isAcceptableOrUnknown(
          data['plan_version']!,
          _planVersionMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RecommendationRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RecommendationRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      farmId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}farm_id'],
      ),
      cropId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}crop_id'],
      )!,
      generatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}generated_at'],
      )!,
      language: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}language'],
      )!,
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      )!,
      planVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}plan_version'],
      )!,
    );
  }

  @override
  $RecommendationsTable createAlias(String alias) {
    return $RecommendationsTable(attachedDatabase, alias);
  }
}

class RecommendationRow extends DataClass
    implements Insertable<RecommendationRow> {
  final int id;
  final int? farmId;
  final int cropId;
  final DateTime generatedAt;
  final String language;
  final String payloadJson;
  final int planVersion;
  const RecommendationRow({
    required this.id,
    this.farmId,
    required this.cropId,
    required this.generatedAt,
    required this.language,
    required this.payloadJson,
    required this.planVersion,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || farmId != null) {
      map['farm_id'] = Variable<int>(farmId);
    }
    map['crop_id'] = Variable<int>(cropId);
    map['generated_at'] = Variable<DateTime>(generatedAt);
    map['language'] = Variable<String>(language);
    map['payload_json'] = Variable<String>(payloadJson);
    map['plan_version'] = Variable<int>(planVersion);
    return map;
  }

  RecommendationsCompanion toCompanion(bool nullToAbsent) {
    return RecommendationsCompanion(
      id: Value(id),
      farmId: farmId == null && nullToAbsent
          ? const Value.absent()
          : Value(farmId),
      cropId: Value(cropId),
      generatedAt: Value(generatedAt),
      language: Value(language),
      payloadJson: Value(payloadJson),
      planVersion: Value(planVersion),
    );
  }

  factory RecommendationRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RecommendationRow(
      id: serializer.fromJson<int>(json['id']),
      farmId: serializer.fromJson<int?>(json['farmId']),
      cropId: serializer.fromJson<int>(json['cropId']),
      generatedAt: serializer.fromJson<DateTime>(json['generatedAt']),
      language: serializer.fromJson<String>(json['language']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      planVersion: serializer.fromJson<int>(json['planVersion']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'farmId': serializer.toJson<int?>(farmId),
      'cropId': serializer.toJson<int>(cropId),
      'generatedAt': serializer.toJson<DateTime>(generatedAt),
      'language': serializer.toJson<String>(language),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'planVersion': serializer.toJson<int>(planVersion),
    };
  }

  RecommendationRow copyWith({
    int? id,
    Value<int?> farmId = const Value.absent(),
    int? cropId,
    DateTime? generatedAt,
    String? language,
    String? payloadJson,
    int? planVersion,
  }) => RecommendationRow(
    id: id ?? this.id,
    farmId: farmId.present ? farmId.value : this.farmId,
    cropId: cropId ?? this.cropId,
    generatedAt: generatedAt ?? this.generatedAt,
    language: language ?? this.language,
    payloadJson: payloadJson ?? this.payloadJson,
    planVersion: planVersion ?? this.planVersion,
  );
  RecommendationRow copyWithCompanion(RecommendationsCompanion data) {
    return RecommendationRow(
      id: data.id.present ? data.id.value : this.id,
      farmId: data.farmId.present ? data.farmId.value : this.farmId,
      cropId: data.cropId.present ? data.cropId.value : this.cropId,
      generatedAt: data.generatedAt.present
          ? data.generatedAt.value
          : this.generatedAt,
      language: data.language.present ? data.language.value : this.language,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
      planVersion: data.planVersion.present
          ? data.planVersion.value
          : this.planVersion,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RecommendationRow(')
          ..write('id: $id, ')
          ..write('farmId: $farmId, ')
          ..write('cropId: $cropId, ')
          ..write('generatedAt: $generatedAt, ')
          ..write('language: $language, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('planVersion: $planVersion')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    farmId,
    cropId,
    generatedAt,
    language,
    payloadJson,
    planVersion,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RecommendationRow &&
          other.id == this.id &&
          other.farmId == this.farmId &&
          other.cropId == this.cropId &&
          other.generatedAt == this.generatedAt &&
          other.language == this.language &&
          other.payloadJson == this.payloadJson &&
          other.planVersion == this.planVersion);
}

class RecommendationsCompanion extends UpdateCompanion<RecommendationRow> {
  final Value<int> id;
  final Value<int?> farmId;
  final Value<int> cropId;
  final Value<DateTime> generatedAt;
  final Value<String> language;
  final Value<String> payloadJson;
  final Value<int> planVersion;
  const RecommendationsCompanion({
    this.id = const Value.absent(),
    this.farmId = const Value.absent(),
    this.cropId = const Value.absent(),
    this.generatedAt = const Value.absent(),
    this.language = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.planVersion = const Value.absent(),
  });
  RecommendationsCompanion.insert({
    this.id = const Value.absent(),
    this.farmId = const Value.absent(),
    required int cropId,
    this.generatedAt = const Value.absent(),
    required String language,
    required String payloadJson,
    this.planVersion = const Value.absent(),
  }) : cropId = Value(cropId),
       language = Value(language),
       payloadJson = Value(payloadJson);
  static Insertable<RecommendationRow> custom({
    Expression<int>? id,
    Expression<int>? farmId,
    Expression<int>? cropId,
    Expression<DateTime>? generatedAt,
    Expression<String>? language,
    Expression<String>? payloadJson,
    Expression<int>? planVersion,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (farmId != null) 'farm_id': farmId,
      if (cropId != null) 'crop_id': cropId,
      if (generatedAt != null) 'generated_at': generatedAt,
      if (language != null) 'language': language,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (planVersion != null) 'plan_version': planVersion,
    });
  }

  RecommendationsCompanion copyWith({
    Value<int>? id,
    Value<int?>? farmId,
    Value<int>? cropId,
    Value<DateTime>? generatedAt,
    Value<String>? language,
    Value<String>? payloadJson,
    Value<int>? planVersion,
  }) {
    return RecommendationsCompanion(
      id: id ?? this.id,
      farmId: farmId ?? this.farmId,
      cropId: cropId ?? this.cropId,
      generatedAt: generatedAt ?? this.generatedAt,
      language: language ?? this.language,
      payloadJson: payloadJson ?? this.payloadJson,
      planVersion: planVersion ?? this.planVersion,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (farmId.present) {
      map['farm_id'] = Variable<int>(farmId.value);
    }
    if (cropId.present) {
      map['crop_id'] = Variable<int>(cropId.value);
    }
    if (generatedAt.present) {
      map['generated_at'] = Variable<DateTime>(generatedAt.value);
    }
    if (language.present) {
      map['language'] = Variable<String>(language.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (planVersion.present) {
      map['plan_version'] = Variable<int>(planVersion.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecommendationsCompanion(')
          ..write('id: $id, ')
          ..write('farmId: $farmId, ')
          ..write('cropId: $cropId, ')
          ..write('generatedAt: $generatedAt, ')
          ..write('language: $language, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('planVersion: $planVersion')
          ..write(')'))
        .toString();
  }
}

class $RecommendationsPdfTable extends RecommendationsPdf
    with TableInfo<$RecommendationsPdfTable, RecommendationPdfRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RecommendationsPdfTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _recommendationIdMeta = const VerificationMeta(
    'recommendationId',
  );
  @override
  late final GeneratedColumn<int> recommendationId = GeneratedColumn<int>(
    'recommendation_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES recommendations (id)',
    ),
  );
  static const VerificationMeta _filePathMeta = const VerificationMeta(
    'filePath',
  );
  @override
  late final GeneratedColumn<String> filePath = GeneratedColumn<String>(
    'file_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, recommendationId, filePath];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recommendations_pdf';
  @override
  VerificationContext validateIntegrity(
    Insertable<RecommendationPdfRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('recommendation_id')) {
      context.handle(
        _recommendationIdMeta,
        recommendationId.isAcceptableOrUnknown(
          data['recommendation_id']!,
          _recommendationIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_recommendationIdMeta);
    }
    if (data.containsKey('file_path')) {
      context.handle(
        _filePathMeta,
        filePath.isAcceptableOrUnknown(data['file_path']!, _filePathMeta),
      );
    } else if (isInserting) {
      context.missing(_filePathMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RecommendationPdfRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RecommendationPdfRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      recommendationId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}recommendation_id'],
      )!,
      filePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}file_path'],
      )!,
    );
  }

  @override
  $RecommendationsPdfTable createAlias(String alias) {
    return $RecommendationsPdfTable(attachedDatabase, alias);
  }
}

class RecommendationPdfRow extends DataClass
    implements Insertable<RecommendationPdfRow> {
  final int id;
  final int recommendationId;
  final String filePath;
  const RecommendationPdfRow({
    required this.id,
    required this.recommendationId,
    required this.filePath,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['recommendation_id'] = Variable<int>(recommendationId);
    map['file_path'] = Variable<String>(filePath);
    return map;
  }

  RecommendationsPdfCompanion toCompanion(bool nullToAbsent) {
    return RecommendationsPdfCompanion(
      id: Value(id),
      recommendationId: Value(recommendationId),
      filePath: Value(filePath),
    );
  }

  factory RecommendationPdfRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RecommendationPdfRow(
      id: serializer.fromJson<int>(json['id']),
      recommendationId: serializer.fromJson<int>(json['recommendationId']),
      filePath: serializer.fromJson<String>(json['filePath']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'recommendationId': serializer.toJson<int>(recommendationId),
      'filePath': serializer.toJson<String>(filePath),
    };
  }

  RecommendationPdfRow copyWith({
    int? id,
    int? recommendationId,
    String? filePath,
  }) => RecommendationPdfRow(
    id: id ?? this.id,
    recommendationId: recommendationId ?? this.recommendationId,
    filePath: filePath ?? this.filePath,
  );
  RecommendationPdfRow copyWithCompanion(RecommendationsPdfCompanion data) {
    return RecommendationPdfRow(
      id: data.id.present ? data.id.value : this.id,
      recommendationId: data.recommendationId.present
          ? data.recommendationId.value
          : this.recommendationId,
      filePath: data.filePath.present ? data.filePath.value : this.filePath,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RecommendationPdfRow(')
          ..write('id: $id, ')
          ..write('recommendationId: $recommendationId, ')
          ..write('filePath: $filePath')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, recommendationId, filePath);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RecommendationPdfRow &&
          other.id == this.id &&
          other.recommendationId == this.recommendationId &&
          other.filePath == this.filePath);
}

class RecommendationsPdfCompanion
    extends UpdateCompanion<RecommendationPdfRow> {
  final Value<int> id;
  final Value<int> recommendationId;
  final Value<String> filePath;
  const RecommendationsPdfCompanion({
    this.id = const Value.absent(),
    this.recommendationId = const Value.absent(),
    this.filePath = const Value.absent(),
  });
  RecommendationsPdfCompanion.insert({
    this.id = const Value.absent(),
    required int recommendationId,
    required String filePath,
  }) : recommendationId = Value(recommendationId),
       filePath = Value(filePath);
  static Insertable<RecommendationPdfRow> custom({
    Expression<int>? id,
    Expression<int>? recommendationId,
    Expression<String>? filePath,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (recommendationId != null) 'recommendation_id': recommendationId,
      if (filePath != null) 'file_path': filePath,
    });
  }

  RecommendationsPdfCompanion copyWith({
    Value<int>? id,
    Value<int>? recommendationId,
    Value<String>? filePath,
  }) {
    return RecommendationsPdfCompanion(
      id: id ?? this.id,
      recommendationId: recommendationId ?? this.recommendationId,
      filePath: filePath ?? this.filePath,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (recommendationId.present) {
      map['recommendation_id'] = Variable<int>(recommendationId.value);
    }
    if (filePath.present) {
      map['file_path'] = Variable<String>(filePath.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecommendationsPdfCompanion(')
          ..write('id: $id, ')
          ..write('recommendationId: $recommendationId, ')
          ..write('filePath: $filePath')
          ..write(')'))
        .toString();
  }
}

class $NotificationsLogTable extends NotificationsLog
    with TableInfo<$NotificationsLogTable, NotificationLogRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NotificationsLogTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _farmIdMeta = const VerificationMeta('farmId');
  @override
  late final GeneratedColumn<int> farmId = GeneratedColumn<int>(
    'farm_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES farms (id)',
    ),
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scheduledForMeta = const VerificationMeta(
    'scheduledFor',
  );
  @override
  late final GeneratedColumn<DateTime> scheduledFor = GeneratedColumn<DateTime>(
    'scheduled_for',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _firedAtMeta = const VerificationMeta(
    'firedAt',
  );
  @override
  late final GeneratedColumn<DateTime> firedAt = GeneratedColumn<DateTime>(
    'fired_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dismissedAtMeta = const VerificationMeta(
    'dismissedAt',
  );
  @override
  late final GeneratedColumn<DateTime> dismissedAt = GeneratedColumn<DateTime>(
    'dismissed_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    farmId,
    kind,
    scheduledFor,
    firedAt,
    dismissedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'notifications_log';
  @override
  VerificationContext validateIntegrity(
    Insertable<NotificationLogRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('farm_id')) {
      context.handle(
        _farmIdMeta,
        farmId.isAcceptableOrUnknown(data['farm_id']!, _farmIdMeta),
      );
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('scheduled_for')) {
      context.handle(
        _scheduledForMeta,
        scheduledFor.isAcceptableOrUnknown(
          data['scheduled_for']!,
          _scheduledForMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_scheduledForMeta);
    }
    if (data.containsKey('fired_at')) {
      context.handle(
        _firedAtMeta,
        firedAt.isAcceptableOrUnknown(data['fired_at']!, _firedAtMeta),
      );
    }
    if (data.containsKey('dismissed_at')) {
      context.handle(
        _dismissedAtMeta,
        dismissedAt.isAcceptableOrUnknown(
          data['dismissed_at']!,
          _dismissedAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  NotificationLogRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NotificationLogRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      farmId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}farm_id'],
      ),
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      scheduledFor: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}scheduled_for'],
      )!,
      firedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fired_at'],
      ),
      dismissedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}dismissed_at'],
      ),
    );
  }

  @override
  $NotificationsLogTable createAlias(String alias) {
    return $NotificationsLogTable(attachedDatabase, alias);
  }
}

class NotificationLogRow extends DataClass
    implements Insertable<NotificationLogRow> {
  final int id;
  final int? farmId;
  final String kind;
  final DateTime scheduledFor;
  final DateTime? firedAt;
  final DateTime? dismissedAt;
  const NotificationLogRow({
    required this.id,
    this.farmId,
    required this.kind,
    required this.scheduledFor,
    this.firedAt,
    this.dismissedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || farmId != null) {
      map['farm_id'] = Variable<int>(farmId);
    }
    map['kind'] = Variable<String>(kind);
    map['scheduled_for'] = Variable<DateTime>(scheduledFor);
    if (!nullToAbsent || firedAt != null) {
      map['fired_at'] = Variable<DateTime>(firedAt);
    }
    if (!nullToAbsent || dismissedAt != null) {
      map['dismissed_at'] = Variable<DateTime>(dismissedAt);
    }
    return map;
  }

  NotificationsLogCompanion toCompanion(bool nullToAbsent) {
    return NotificationsLogCompanion(
      id: Value(id),
      farmId: farmId == null && nullToAbsent
          ? const Value.absent()
          : Value(farmId),
      kind: Value(kind),
      scheduledFor: Value(scheduledFor),
      firedAt: firedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(firedAt),
      dismissedAt: dismissedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(dismissedAt),
    );
  }

  factory NotificationLogRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NotificationLogRow(
      id: serializer.fromJson<int>(json['id']),
      farmId: serializer.fromJson<int?>(json['farmId']),
      kind: serializer.fromJson<String>(json['kind']),
      scheduledFor: serializer.fromJson<DateTime>(json['scheduledFor']),
      firedAt: serializer.fromJson<DateTime?>(json['firedAt']),
      dismissedAt: serializer.fromJson<DateTime?>(json['dismissedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'farmId': serializer.toJson<int?>(farmId),
      'kind': serializer.toJson<String>(kind),
      'scheduledFor': serializer.toJson<DateTime>(scheduledFor),
      'firedAt': serializer.toJson<DateTime?>(firedAt),
      'dismissedAt': serializer.toJson<DateTime?>(dismissedAt),
    };
  }

  NotificationLogRow copyWith({
    int? id,
    Value<int?> farmId = const Value.absent(),
    String? kind,
    DateTime? scheduledFor,
    Value<DateTime?> firedAt = const Value.absent(),
    Value<DateTime?> dismissedAt = const Value.absent(),
  }) => NotificationLogRow(
    id: id ?? this.id,
    farmId: farmId.present ? farmId.value : this.farmId,
    kind: kind ?? this.kind,
    scheduledFor: scheduledFor ?? this.scheduledFor,
    firedAt: firedAt.present ? firedAt.value : this.firedAt,
    dismissedAt: dismissedAt.present ? dismissedAt.value : this.dismissedAt,
  );
  NotificationLogRow copyWithCompanion(NotificationsLogCompanion data) {
    return NotificationLogRow(
      id: data.id.present ? data.id.value : this.id,
      farmId: data.farmId.present ? data.farmId.value : this.farmId,
      kind: data.kind.present ? data.kind.value : this.kind,
      scheduledFor: data.scheduledFor.present
          ? data.scheduledFor.value
          : this.scheduledFor,
      firedAt: data.firedAt.present ? data.firedAt.value : this.firedAt,
      dismissedAt: data.dismissedAt.present
          ? data.dismissedAt.value
          : this.dismissedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NotificationLogRow(')
          ..write('id: $id, ')
          ..write('farmId: $farmId, ')
          ..write('kind: $kind, ')
          ..write('scheduledFor: $scheduledFor, ')
          ..write('firedAt: $firedAt, ')
          ..write('dismissedAt: $dismissedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, farmId, kind, scheduledFor, firedAt, dismissedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NotificationLogRow &&
          other.id == this.id &&
          other.farmId == this.farmId &&
          other.kind == this.kind &&
          other.scheduledFor == this.scheduledFor &&
          other.firedAt == this.firedAt &&
          other.dismissedAt == this.dismissedAt);
}

class NotificationsLogCompanion extends UpdateCompanion<NotificationLogRow> {
  final Value<int> id;
  final Value<int?> farmId;
  final Value<String> kind;
  final Value<DateTime> scheduledFor;
  final Value<DateTime?> firedAt;
  final Value<DateTime?> dismissedAt;
  const NotificationsLogCompanion({
    this.id = const Value.absent(),
    this.farmId = const Value.absent(),
    this.kind = const Value.absent(),
    this.scheduledFor = const Value.absent(),
    this.firedAt = const Value.absent(),
    this.dismissedAt = const Value.absent(),
  });
  NotificationsLogCompanion.insert({
    this.id = const Value.absent(),
    this.farmId = const Value.absent(),
    required String kind,
    required DateTime scheduledFor,
    this.firedAt = const Value.absent(),
    this.dismissedAt = const Value.absent(),
  }) : kind = Value(kind),
       scheduledFor = Value(scheduledFor);
  static Insertable<NotificationLogRow> custom({
    Expression<int>? id,
    Expression<int>? farmId,
    Expression<String>? kind,
    Expression<DateTime>? scheduledFor,
    Expression<DateTime>? firedAt,
    Expression<DateTime>? dismissedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (farmId != null) 'farm_id': farmId,
      if (kind != null) 'kind': kind,
      if (scheduledFor != null) 'scheduled_for': scheduledFor,
      if (firedAt != null) 'fired_at': firedAt,
      if (dismissedAt != null) 'dismissed_at': dismissedAt,
    });
  }

  NotificationsLogCompanion copyWith({
    Value<int>? id,
    Value<int?>? farmId,
    Value<String>? kind,
    Value<DateTime>? scheduledFor,
    Value<DateTime?>? firedAt,
    Value<DateTime?>? dismissedAt,
  }) {
    return NotificationsLogCompanion(
      id: id ?? this.id,
      farmId: farmId ?? this.farmId,
      kind: kind ?? this.kind,
      scheduledFor: scheduledFor ?? this.scheduledFor,
      firedAt: firedAt ?? this.firedAt,
      dismissedAt: dismissedAt ?? this.dismissedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (farmId.present) {
      map['farm_id'] = Variable<int>(farmId.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (scheduledFor.present) {
      map['scheduled_for'] = Variable<DateTime>(scheduledFor.value);
    }
    if (firedAt.present) {
      map['fired_at'] = Variable<DateTime>(firedAt.value);
    }
    if (dismissedAt.present) {
      map['dismissed_at'] = Variable<DateTime>(dismissedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NotificationsLogCompanion(')
          ..write('id: $id, ')
          ..write('farmId: $farmId, ')
          ..write('kind: $kind, ')
          ..write('scheduledFor: $scheduledFor, ')
          ..write('firedAt: $firedAt, ')
          ..write('dismissedAt: $dismissedAt')
          ..write(')'))
        .toString();
  }
}

class $EvaluationEventsTable extends EvaluationEvents
    with TableInfo<$EvaluationEventsTable, EvaluationEventRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EvaluationEventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _tsMeta = const VerificationMeta('ts');
  @override
  late final GeneratedColumn<DateTime> ts = GeneratedColumn<DateTime>(
    'ts',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: DateTime.now,
  );
  static const VerificationMeta _eventTypeMeta = const VerificationMeta(
    'eventType',
  );
  @override
  late final GeneratedColumn<String> eventType = GeneratedColumn<String>(
    'event_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadJsonMeta = const VerificationMeta(
    'payloadJson',
  );
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
    'payload_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, ts, eventType, payloadJson];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'evaluation_events';
  @override
  VerificationContext validateIntegrity(
    Insertable<EvaluationEventRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('ts')) {
      context.handle(_tsMeta, ts.isAcceptableOrUnknown(data['ts']!, _tsMeta));
    }
    if (data.containsKey('event_type')) {
      context.handle(
        _eventTypeMeta,
        eventType.isAcceptableOrUnknown(data['event_type']!, _eventTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_eventTypeMeta);
    }
    if (data.containsKey('payload_json')) {
      context.handle(
        _payloadJsonMeta,
        payloadJson.isAcceptableOrUnknown(
          data['payload_json']!,
          _payloadJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  EvaluationEventRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EvaluationEventRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      ts: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ts'],
      )!,
      eventType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}event_type'],
      )!,
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      )!,
    );
  }

  @override
  $EvaluationEventsTable createAlias(String alias) {
    return $EvaluationEventsTable(attachedDatabase, alias);
  }
}

class EvaluationEventRow extends DataClass
    implements Insertable<EvaluationEventRow> {
  final int id;
  final DateTime ts;
  final String eventType;
  final String payloadJson;
  const EvaluationEventRow({
    required this.id,
    required this.ts,
    required this.eventType,
    required this.payloadJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['ts'] = Variable<DateTime>(ts);
    map['event_type'] = Variable<String>(eventType);
    map['payload_json'] = Variable<String>(payloadJson);
    return map;
  }

  EvaluationEventsCompanion toCompanion(bool nullToAbsent) {
    return EvaluationEventsCompanion(
      id: Value(id),
      ts: Value(ts),
      eventType: Value(eventType),
      payloadJson: Value(payloadJson),
    );
  }

  factory EvaluationEventRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EvaluationEventRow(
      id: serializer.fromJson<int>(json['id']),
      ts: serializer.fromJson<DateTime>(json['ts']),
      eventType: serializer.fromJson<String>(json['eventType']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'ts': serializer.toJson<DateTime>(ts),
      'eventType': serializer.toJson<String>(eventType),
      'payloadJson': serializer.toJson<String>(payloadJson),
    };
  }

  EvaluationEventRow copyWith({
    int? id,
    DateTime? ts,
    String? eventType,
    String? payloadJson,
  }) => EvaluationEventRow(
    id: id ?? this.id,
    ts: ts ?? this.ts,
    eventType: eventType ?? this.eventType,
    payloadJson: payloadJson ?? this.payloadJson,
  );
  EvaluationEventRow copyWithCompanion(EvaluationEventsCompanion data) {
    return EvaluationEventRow(
      id: data.id.present ? data.id.value : this.id,
      ts: data.ts.present ? data.ts.value : this.ts,
      eventType: data.eventType.present ? data.eventType.value : this.eventType,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EvaluationEventRow(')
          ..write('id: $id, ')
          ..write('ts: $ts, ')
          ..write('eventType: $eventType, ')
          ..write('payloadJson: $payloadJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, ts, eventType, payloadJson);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EvaluationEventRow &&
          other.id == this.id &&
          other.ts == this.ts &&
          other.eventType == this.eventType &&
          other.payloadJson == this.payloadJson);
}

class EvaluationEventsCompanion extends UpdateCompanion<EvaluationEventRow> {
  final Value<int> id;
  final Value<DateTime> ts;
  final Value<String> eventType;
  final Value<String> payloadJson;
  const EvaluationEventsCompanion({
    this.id = const Value.absent(),
    this.ts = const Value.absent(),
    this.eventType = const Value.absent(),
    this.payloadJson = const Value.absent(),
  });
  EvaluationEventsCompanion.insert({
    this.id = const Value.absent(),
    this.ts = const Value.absent(),
    required String eventType,
    required String payloadJson,
  }) : eventType = Value(eventType),
       payloadJson = Value(payloadJson);
  static Insertable<EvaluationEventRow> custom({
    Expression<int>? id,
    Expression<DateTime>? ts,
    Expression<String>? eventType,
    Expression<String>? payloadJson,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (ts != null) 'ts': ts,
      if (eventType != null) 'event_type': eventType,
      if (payloadJson != null) 'payload_json': payloadJson,
    });
  }

  EvaluationEventsCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? ts,
    Value<String>? eventType,
    Value<String>? payloadJson,
  }) {
    return EvaluationEventsCompanion(
      id: id ?? this.id,
      ts: ts ?? this.ts,
      eventType: eventType ?? this.eventType,
      payloadJson: payloadJson ?? this.payloadJson,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (ts.present) {
      map['ts'] = Variable<DateTime>(ts.value);
    }
    if (eventType.present) {
      map['event_type'] = Variable<String>(eventType.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EvaluationEventsCompanion(')
          ..write('id: $id, ')
          ..write('ts: $ts, ')
          ..write('eventType: $eventType, ')
          ..write('payloadJson: $payloadJson')
          ..write(')'))
        .toString();
  }
}

class $AppSettingsTable extends AppSettings
    with TableInfo<$AppSettingsTable, AppSettingRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppSettingRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  AppSettingRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSettingRow(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      ),
    );
  }

  @override
  $AppSettingsTable createAlias(String alias) {
    return $AppSettingsTable(attachedDatabase, alias);
  }
}

class AppSettingRow extends DataClass implements Insertable<AppSettingRow> {
  final String key;
  final String? value;
  const AppSettingRow({required this.key, this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    if (!nullToAbsent || value != null) {
      map['value'] = Variable<String>(value);
    }
    return map;
  }

  AppSettingsCompanion toCompanion(bool nullToAbsent) {
    return AppSettingsCompanion(
      key: Value(key),
      value: value == null && nullToAbsent
          ? const Value.absent()
          : Value(value),
    );
  }

  factory AppSettingRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSettingRow(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String?>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String?>(value),
    };
  }

  AppSettingRow copyWith({
    String? key,
    Value<String?> value = const Value.absent(),
  }) => AppSettingRow(
    key: key ?? this.key,
    value: value.present ? value.value : this.value,
  );
  AppSettingRow copyWithCompanion(AppSettingsCompanion data) {
    return AppSettingRow(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingRow(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppSettingRow &&
          other.key == this.key &&
          other.value == this.value);
}

class AppSettingsCompanion extends UpdateCompanion<AppSettingRow> {
  final Value<String> key;
  final Value<String?> value;
  final Value<int> rowid;
  const AppSettingsCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AppSettingsCompanion.insert({
    required String key,
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : key = Value(key);
  static Insertable<AppSettingRow> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AppSettingsCompanion copyWith({
    Value<String>? key,
    Value<String?>? value,
    Value<int>? rowid,
  }) {
    return AppSettingsCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$UserStateDatabase extends GeneratedDatabase {
  _$UserStateDatabase(QueryExecutor e) : super(e);
  $UserStateDatabaseManager get managers => $UserStateDatabaseManager(this);
  late final $FarmsTable farms = $FarmsTable(this);
  late final $CropDiaryEntriesTable cropDiaryEntries = $CropDiaryEntriesTable(
    this,
  );
  late final $RecommendationsTable recommendations = $RecommendationsTable(
    this,
  );
  late final $RecommendationsPdfTable recommendationsPdf =
      $RecommendationsPdfTable(this);
  late final $NotificationsLogTable notificationsLog = $NotificationsLogTable(
    this,
  );
  late final $EvaluationEventsTable evaluationEvents = $EvaluationEventsTable(
    this,
  );
  late final $AppSettingsTable appSettings = $AppSettingsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    farms,
    cropDiaryEntries,
    recommendations,
    recommendationsPdf,
    notificationsLog,
    evaluationEvents,
    appSettings,
  ];
}

typedef $$FarmsTableCreateCompanionBuilder =
    FarmsCompanion Function({
      Value<int> id,
      required String name,
      required int provinceId,
      required double areaJerib,
      required int soilTypeId,
      Value<String?> climateOverride,
      Value<DateTime> createdAt,
      Value<String?> notes,
    });
typedef $$FarmsTableUpdateCompanionBuilder =
    FarmsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<int> provinceId,
      Value<double> areaJerib,
      Value<int> soilTypeId,
      Value<String?> climateOverride,
      Value<DateTime> createdAt,
      Value<String?> notes,
    });

final class $$FarmsTableReferences
    extends BaseReferences<_$UserStateDatabase, $FarmsTable, FarmRow> {
  $$FarmsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$CropDiaryEntriesTable, List<CropDiaryEntryRow>>
  _cropDiaryEntriesRefsTable(_$UserStateDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.cropDiaryEntries,
        aliasName: $_aliasNameGenerator(
          db.farms.id,
          db.cropDiaryEntries.farmId,
        ),
      );

  $$CropDiaryEntriesTableProcessedTableManager get cropDiaryEntriesRefs {
    final manager = $$CropDiaryEntriesTableTableManager(
      $_db,
      $_db.cropDiaryEntries,
    ).filter((f) => f.farmId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _cropDiaryEntriesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$RecommendationsTable, List<RecommendationRow>>
  _recommendationsRefsTable(_$UserStateDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.recommendations,
        aliasName: $_aliasNameGenerator(db.farms.id, db.recommendations.farmId),
      );

  $$RecommendationsTableProcessedTableManager get recommendationsRefs {
    final manager = $$RecommendationsTableTableManager(
      $_db,
      $_db.recommendations,
    ).filter((f) => f.farmId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _recommendationsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$NotificationsLogTable, List<NotificationLogRow>>
  _notificationsLogRefsTable(_$UserStateDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.notificationsLog,
        aliasName: $_aliasNameGenerator(
          db.farms.id,
          db.notificationsLog.farmId,
        ),
      );

  $$NotificationsLogTableProcessedTableManager get notificationsLogRefs {
    final manager = $$NotificationsLogTableTableManager(
      $_db,
      $_db.notificationsLog,
    ).filter((f) => f.farmId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _notificationsLogRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$FarmsTableFilterComposer
    extends Composer<_$UserStateDatabase, $FarmsTable> {
  $$FarmsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get provinceId => $composableBuilder(
    column: $table.provinceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get areaJerib => $composableBuilder(
    column: $table.areaJerib,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get soilTypeId => $composableBuilder(
    column: $table.soilTypeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get climateOverride => $composableBuilder(
    column: $table.climateOverride,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> cropDiaryEntriesRefs(
    Expression<bool> Function($$CropDiaryEntriesTableFilterComposer f) f,
  ) {
    final $$CropDiaryEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.cropDiaryEntries,
      getReferencedColumn: (t) => t.farmId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CropDiaryEntriesTableFilterComposer(
            $db: $db,
            $table: $db.cropDiaryEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> recommendationsRefs(
    Expression<bool> Function($$RecommendationsTableFilterComposer f) f,
  ) {
    final $$RecommendationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.recommendations,
      getReferencedColumn: (t) => t.farmId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecommendationsTableFilterComposer(
            $db: $db,
            $table: $db.recommendations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> notificationsLogRefs(
    Expression<bool> Function($$NotificationsLogTableFilterComposer f) f,
  ) {
    final $$NotificationsLogTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.notificationsLog,
      getReferencedColumn: (t) => t.farmId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NotificationsLogTableFilterComposer(
            $db: $db,
            $table: $db.notificationsLog,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$FarmsTableOrderingComposer
    extends Composer<_$UserStateDatabase, $FarmsTable> {
  $$FarmsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get provinceId => $composableBuilder(
    column: $table.provinceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get areaJerib => $composableBuilder(
    column: $table.areaJerib,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get soilTypeId => $composableBuilder(
    column: $table.soilTypeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get climateOverride => $composableBuilder(
    column: $table.climateOverride,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FarmsTableAnnotationComposer
    extends Composer<_$UserStateDatabase, $FarmsTable> {
  $$FarmsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get provinceId => $composableBuilder(
    column: $table.provinceId,
    builder: (column) => column,
  );

  GeneratedColumn<double> get areaJerib =>
      $composableBuilder(column: $table.areaJerib, builder: (column) => column);

  GeneratedColumn<int> get soilTypeId => $composableBuilder(
    column: $table.soilTypeId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get climateOverride => $composableBuilder(
    column: $table.climateOverride,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  Expression<T> cropDiaryEntriesRefs<T extends Object>(
    Expression<T> Function($$CropDiaryEntriesTableAnnotationComposer a) f,
  ) {
    final $$CropDiaryEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.cropDiaryEntries,
      getReferencedColumn: (t) => t.farmId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CropDiaryEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.cropDiaryEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> recommendationsRefs<T extends Object>(
    Expression<T> Function($$RecommendationsTableAnnotationComposer a) f,
  ) {
    final $$RecommendationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.recommendations,
      getReferencedColumn: (t) => t.farmId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecommendationsTableAnnotationComposer(
            $db: $db,
            $table: $db.recommendations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> notificationsLogRefs<T extends Object>(
    Expression<T> Function($$NotificationsLogTableAnnotationComposer a) f,
  ) {
    final $$NotificationsLogTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.notificationsLog,
      getReferencedColumn: (t) => t.farmId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NotificationsLogTableAnnotationComposer(
            $db: $db,
            $table: $db.notificationsLog,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$FarmsTableTableManager
    extends
        RootTableManager<
          _$UserStateDatabase,
          $FarmsTable,
          FarmRow,
          $$FarmsTableFilterComposer,
          $$FarmsTableOrderingComposer,
          $$FarmsTableAnnotationComposer,
          $$FarmsTableCreateCompanionBuilder,
          $$FarmsTableUpdateCompanionBuilder,
          (FarmRow, $$FarmsTableReferences),
          FarmRow,
          PrefetchHooks Function({
            bool cropDiaryEntriesRefs,
            bool recommendationsRefs,
            bool notificationsLogRefs,
          })
        > {
  $$FarmsTableTableManager(_$UserStateDatabase db, $FarmsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FarmsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FarmsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FarmsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> provinceId = const Value.absent(),
                Value<double> areaJerib = const Value.absent(),
                Value<int> soilTypeId = const Value.absent(),
                Value<String?> climateOverride = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => FarmsCompanion(
                id: id,
                name: name,
                provinceId: provinceId,
                areaJerib: areaJerib,
                soilTypeId: soilTypeId,
                climateOverride: climateOverride,
                createdAt: createdAt,
                notes: notes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required int provinceId,
                required double areaJerib,
                required int soilTypeId,
                Value<String?> climateOverride = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => FarmsCompanion.insert(
                id: id,
                name: name,
                provinceId: provinceId,
                areaJerib: areaJerib,
                soilTypeId: soilTypeId,
                climateOverride: climateOverride,
                createdAt: createdAt,
                notes: notes,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$FarmsTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                cropDiaryEntriesRefs = false,
                recommendationsRefs = false,
                notificationsLogRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (cropDiaryEntriesRefs) db.cropDiaryEntries,
                    if (recommendationsRefs) db.recommendations,
                    if (notificationsLogRefs) db.notificationsLog,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (cropDiaryEntriesRefs)
                        await $_getPrefetchedData<
                          FarmRow,
                          $FarmsTable,
                          CropDiaryEntryRow
                        >(
                          currentTable: table,
                          referencedTable: $$FarmsTableReferences
                              ._cropDiaryEntriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$FarmsTableReferences(
                                db,
                                table,
                                p0,
                              ).cropDiaryEntriesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.farmId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (recommendationsRefs)
                        await $_getPrefetchedData<
                          FarmRow,
                          $FarmsTable,
                          RecommendationRow
                        >(
                          currentTable: table,
                          referencedTable: $$FarmsTableReferences
                              ._recommendationsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$FarmsTableReferences(
                                db,
                                table,
                                p0,
                              ).recommendationsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.farmId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (notificationsLogRefs)
                        await $_getPrefetchedData<
                          FarmRow,
                          $FarmsTable,
                          NotificationLogRow
                        >(
                          currentTable: table,
                          referencedTable: $$FarmsTableReferences
                              ._notificationsLogRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$FarmsTableReferences(
                                db,
                                table,
                                p0,
                              ).notificationsLogRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.farmId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$FarmsTableProcessedTableManager =
    ProcessedTableManager<
      _$UserStateDatabase,
      $FarmsTable,
      FarmRow,
      $$FarmsTableFilterComposer,
      $$FarmsTableOrderingComposer,
      $$FarmsTableAnnotationComposer,
      $$FarmsTableCreateCompanionBuilder,
      $$FarmsTableUpdateCompanionBuilder,
      (FarmRow, $$FarmsTableReferences),
      FarmRow,
      PrefetchHooks Function({
        bool cropDiaryEntriesRefs,
        bool recommendationsRefs,
        bool notificationsLogRefs,
      })
    >;
typedef $$CropDiaryEntriesTableCreateCompanionBuilder =
    CropDiaryEntriesCompanion Function({
      Value<int> id,
      required int farmId,
      required int cropId,
      required DateTime plantedOn,
      Value<DateTime?> expectedHarvestOn,
      Value<double?> actualYieldT,
      Value<String?> notes,
      Value<String?> photoPath,
    });
typedef $$CropDiaryEntriesTableUpdateCompanionBuilder =
    CropDiaryEntriesCompanion Function({
      Value<int> id,
      Value<int> farmId,
      Value<int> cropId,
      Value<DateTime> plantedOn,
      Value<DateTime?> expectedHarvestOn,
      Value<double?> actualYieldT,
      Value<String?> notes,
      Value<String?> photoPath,
    });

final class $$CropDiaryEntriesTableReferences
    extends
        BaseReferences<
          _$UserStateDatabase,
          $CropDiaryEntriesTable,
          CropDiaryEntryRow
        > {
  $$CropDiaryEntriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $FarmsTable _farmIdTable(_$UserStateDatabase db) =>
      db.farms.createAlias(
        $_aliasNameGenerator(db.cropDiaryEntries.farmId, db.farms.id),
      );

  $$FarmsTableProcessedTableManager get farmId {
    final $_column = $_itemColumn<int>('farm_id')!;

    final manager = $$FarmsTableTableManager(
      $_db,
      $_db.farms,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_farmIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CropDiaryEntriesTableFilterComposer
    extends Composer<_$UserStateDatabase, $CropDiaryEntriesTable> {
  $$CropDiaryEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cropId => $composableBuilder(
    column: $table.cropId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get plantedOn => $composableBuilder(
    column: $table.plantedOn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get expectedHarvestOn => $composableBuilder(
    column: $table.expectedHarvestOn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get actualYieldT => $composableBuilder(
    column: $table.actualYieldT,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnFilters(column),
  );

  $$FarmsTableFilterComposer get farmId {
    final $$FarmsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.farmId,
      referencedTable: $db.farms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FarmsTableFilterComposer(
            $db: $db,
            $table: $db.farms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CropDiaryEntriesTableOrderingComposer
    extends Composer<_$UserStateDatabase, $CropDiaryEntriesTable> {
  $$CropDiaryEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cropId => $composableBuilder(
    column: $table.cropId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get plantedOn => $composableBuilder(
    column: $table.plantedOn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get expectedHarvestOn => $composableBuilder(
    column: $table.expectedHarvestOn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get actualYieldT => $composableBuilder(
    column: $table.actualYieldT,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnOrderings(column),
  );

  $$FarmsTableOrderingComposer get farmId {
    final $$FarmsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.farmId,
      referencedTable: $db.farms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FarmsTableOrderingComposer(
            $db: $db,
            $table: $db.farms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CropDiaryEntriesTableAnnotationComposer
    extends Composer<_$UserStateDatabase, $CropDiaryEntriesTable> {
  $$CropDiaryEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get cropId =>
      $composableBuilder(column: $table.cropId, builder: (column) => column);

  GeneratedColumn<DateTime> get plantedOn =>
      $composableBuilder(column: $table.plantedOn, builder: (column) => column);

  GeneratedColumn<DateTime> get expectedHarvestOn => $composableBuilder(
    column: $table.expectedHarvestOn,
    builder: (column) => column,
  );

  GeneratedColumn<double> get actualYieldT => $composableBuilder(
    column: $table.actualYieldT,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get photoPath =>
      $composableBuilder(column: $table.photoPath, builder: (column) => column);

  $$FarmsTableAnnotationComposer get farmId {
    final $$FarmsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.farmId,
      referencedTable: $db.farms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FarmsTableAnnotationComposer(
            $db: $db,
            $table: $db.farms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CropDiaryEntriesTableTableManager
    extends
        RootTableManager<
          _$UserStateDatabase,
          $CropDiaryEntriesTable,
          CropDiaryEntryRow,
          $$CropDiaryEntriesTableFilterComposer,
          $$CropDiaryEntriesTableOrderingComposer,
          $$CropDiaryEntriesTableAnnotationComposer,
          $$CropDiaryEntriesTableCreateCompanionBuilder,
          $$CropDiaryEntriesTableUpdateCompanionBuilder,
          (CropDiaryEntryRow, $$CropDiaryEntriesTableReferences),
          CropDiaryEntryRow,
          PrefetchHooks Function({bool farmId})
        > {
  $$CropDiaryEntriesTableTableManager(
    _$UserStateDatabase db,
    $CropDiaryEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CropDiaryEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CropDiaryEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CropDiaryEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> farmId = const Value.absent(),
                Value<int> cropId = const Value.absent(),
                Value<DateTime> plantedOn = const Value.absent(),
                Value<DateTime?> expectedHarvestOn = const Value.absent(),
                Value<double?> actualYieldT = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> photoPath = const Value.absent(),
              }) => CropDiaryEntriesCompanion(
                id: id,
                farmId: farmId,
                cropId: cropId,
                plantedOn: plantedOn,
                expectedHarvestOn: expectedHarvestOn,
                actualYieldT: actualYieldT,
                notes: notes,
                photoPath: photoPath,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int farmId,
                required int cropId,
                required DateTime plantedOn,
                Value<DateTime?> expectedHarvestOn = const Value.absent(),
                Value<double?> actualYieldT = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> photoPath = const Value.absent(),
              }) => CropDiaryEntriesCompanion.insert(
                id: id,
                farmId: farmId,
                cropId: cropId,
                plantedOn: plantedOn,
                expectedHarvestOn: expectedHarvestOn,
                actualYieldT: actualYieldT,
                notes: notes,
                photoPath: photoPath,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$CropDiaryEntriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({farmId = false}) {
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
                    if (farmId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.farmId,
                                referencedTable:
                                    $$CropDiaryEntriesTableReferences
                                        ._farmIdTable(db),
                                referencedColumn:
                                    $$CropDiaryEntriesTableReferences
                                        ._farmIdTable(db)
                                        .id,
                              )
                              as T;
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

typedef $$CropDiaryEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$UserStateDatabase,
      $CropDiaryEntriesTable,
      CropDiaryEntryRow,
      $$CropDiaryEntriesTableFilterComposer,
      $$CropDiaryEntriesTableOrderingComposer,
      $$CropDiaryEntriesTableAnnotationComposer,
      $$CropDiaryEntriesTableCreateCompanionBuilder,
      $$CropDiaryEntriesTableUpdateCompanionBuilder,
      (CropDiaryEntryRow, $$CropDiaryEntriesTableReferences),
      CropDiaryEntryRow,
      PrefetchHooks Function({bool farmId})
    >;
typedef $$RecommendationsTableCreateCompanionBuilder =
    RecommendationsCompanion Function({
      Value<int> id,
      Value<int?> farmId,
      required int cropId,
      Value<DateTime> generatedAt,
      required String language,
      required String payloadJson,
      Value<int> planVersion,
    });
typedef $$RecommendationsTableUpdateCompanionBuilder =
    RecommendationsCompanion Function({
      Value<int> id,
      Value<int?> farmId,
      Value<int> cropId,
      Value<DateTime> generatedAt,
      Value<String> language,
      Value<String> payloadJson,
      Value<int> planVersion,
    });

final class $$RecommendationsTableReferences
    extends
        BaseReferences<
          _$UserStateDatabase,
          $RecommendationsTable,
          RecommendationRow
        > {
  $$RecommendationsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $FarmsTable _farmIdTable(_$UserStateDatabase db) =>
      db.farms.createAlias(
        $_aliasNameGenerator(db.recommendations.farmId, db.farms.id),
      );

  $$FarmsTableProcessedTableManager? get farmId {
    final $_column = $_itemColumn<int>('farm_id');
    if ($_column == null) return null;
    final manager = $$FarmsTableTableManager(
      $_db,
      $_db.farms,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_farmIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $RecommendationsPdfTable,
    List<RecommendationPdfRow>
  >
  _recommendationsPdfRefsTable(_$UserStateDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.recommendationsPdf,
        aliasName: $_aliasNameGenerator(
          db.recommendations.id,
          db.recommendationsPdf.recommendationId,
        ),
      );

  $$RecommendationsPdfTableProcessedTableManager get recommendationsPdfRefs {
    final manager = $$RecommendationsPdfTableTableManager(
      $_db,
      $_db.recommendationsPdf,
    ).filter((f) => f.recommendationId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _recommendationsPdfRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$RecommendationsTableFilterComposer
    extends Composer<_$UserStateDatabase, $RecommendationsTable> {
  $$RecommendationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cropId => $composableBuilder(
    column: $table.cropId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get generatedAt => $composableBuilder(
    column: $table.generatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get language => $composableBuilder(
    column: $table.language,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get planVersion => $composableBuilder(
    column: $table.planVersion,
    builder: (column) => ColumnFilters(column),
  );

  $$FarmsTableFilterComposer get farmId {
    final $$FarmsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.farmId,
      referencedTable: $db.farms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FarmsTableFilterComposer(
            $db: $db,
            $table: $db.farms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> recommendationsPdfRefs(
    Expression<bool> Function($$RecommendationsPdfTableFilterComposer f) f,
  ) {
    final $$RecommendationsPdfTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.recommendationsPdf,
      getReferencedColumn: (t) => t.recommendationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecommendationsPdfTableFilterComposer(
            $db: $db,
            $table: $db.recommendationsPdf,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RecommendationsTableOrderingComposer
    extends Composer<_$UserStateDatabase, $RecommendationsTable> {
  $$RecommendationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cropId => $composableBuilder(
    column: $table.cropId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get generatedAt => $composableBuilder(
    column: $table.generatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get language => $composableBuilder(
    column: $table.language,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get planVersion => $composableBuilder(
    column: $table.planVersion,
    builder: (column) => ColumnOrderings(column),
  );

  $$FarmsTableOrderingComposer get farmId {
    final $$FarmsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.farmId,
      referencedTable: $db.farms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FarmsTableOrderingComposer(
            $db: $db,
            $table: $db.farms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecommendationsTableAnnotationComposer
    extends Composer<_$UserStateDatabase, $RecommendationsTable> {
  $$RecommendationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get cropId =>
      $composableBuilder(column: $table.cropId, builder: (column) => column);

  GeneratedColumn<DateTime> get generatedAt => $composableBuilder(
    column: $table.generatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get language =>
      $composableBuilder(column: $table.language, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get planVersion => $composableBuilder(
    column: $table.planVersion,
    builder: (column) => column,
  );

  $$FarmsTableAnnotationComposer get farmId {
    final $$FarmsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.farmId,
      referencedTable: $db.farms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FarmsTableAnnotationComposer(
            $db: $db,
            $table: $db.farms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> recommendationsPdfRefs<T extends Object>(
    Expression<T> Function($$RecommendationsPdfTableAnnotationComposer a) f,
  ) {
    final $$RecommendationsPdfTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.recommendationsPdf,
          getReferencedColumn: (t) => t.recommendationId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$RecommendationsPdfTableAnnotationComposer(
                $db: $db,
                $table: $db.recommendationsPdf,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$RecommendationsTableTableManager
    extends
        RootTableManager<
          _$UserStateDatabase,
          $RecommendationsTable,
          RecommendationRow,
          $$RecommendationsTableFilterComposer,
          $$RecommendationsTableOrderingComposer,
          $$RecommendationsTableAnnotationComposer,
          $$RecommendationsTableCreateCompanionBuilder,
          $$RecommendationsTableUpdateCompanionBuilder,
          (RecommendationRow, $$RecommendationsTableReferences),
          RecommendationRow,
          PrefetchHooks Function({bool farmId, bool recommendationsPdfRefs})
        > {
  $$RecommendationsTableTableManager(
    _$UserStateDatabase db,
    $RecommendationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RecommendationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RecommendationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RecommendationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> farmId = const Value.absent(),
                Value<int> cropId = const Value.absent(),
                Value<DateTime> generatedAt = const Value.absent(),
                Value<String> language = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<int> planVersion = const Value.absent(),
              }) => RecommendationsCompanion(
                id: id,
                farmId: farmId,
                cropId: cropId,
                generatedAt: generatedAt,
                language: language,
                payloadJson: payloadJson,
                planVersion: planVersion,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> farmId = const Value.absent(),
                required int cropId,
                Value<DateTime> generatedAt = const Value.absent(),
                required String language,
                required String payloadJson,
                Value<int> planVersion = const Value.absent(),
              }) => RecommendationsCompanion.insert(
                id: id,
                farmId: farmId,
                cropId: cropId,
                generatedAt: generatedAt,
                language: language,
                payloadJson: payloadJson,
                planVersion: planVersion,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$RecommendationsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({farmId = false, recommendationsPdfRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (recommendationsPdfRefs) db.recommendationsPdf,
                  ],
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
                        if (farmId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.farmId,
                                    referencedTable:
                                        $$RecommendationsTableReferences
                                            ._farmIdTable(db),
                                    referencedColumn:
                                        $$RecommendationsTableReferences
                                            ._farmIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (recommendationsPdfRefs)
                        await $_getPrefetchedData<
                          RecommendationRow,
                          $RecommendationsTable,
                          RecommendationPdfRow
                        >(
                          currentTable: table,
                          referencedTable: $$RecommendationsTableReferences
                              ._recommendationsPdfRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$RecommendationsTableReferences(
                                db,
                                table,
                                p0,
                              ).recommendationsPdfRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.recommendationId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$RecommendationsTableProcessedTableManager =
    ProcessedTableManager<
      _$UserStateDatabase,
      $RecommendationsTable,
      RecommendationRow,
      $$RecommendationsTableFilterComposer,
      $$RecommendationsTableOrderingComposer,
      $$RecommendationsTableAnnotationComposer,
      $$RecommendationsTableCreateCompanionBuilder,
      $$RecommendationsTableUpdateCompanionBuilder,
      (RecommendationRow, $$RecommendationsTableReferences),
      RecommendationRow,
      PrefetchHooks Function({bool farmId, bool recommendationsPdfRefs})
    >;
typedef $$RecommendationsPdfTableCreateCompanionBuilder =
    RecommendationsPdfCompanion Function({
      Value<int> id,
      required int recommendationId,
      required String filePath,
    });
typedef $$RecommendationsPdfTableUpdateCompanionBuilder =
    RecommendationsPdfCompanion Function({
      Value<int> id,
      Value<int> recommendationId,
      Value<String> filePath,
    });

final class $$RecommendationsPdfTableReferences
    extends
        BaseReferences<
          _$UserStateDatabase,
          $RecommendationsPdfTable,
          RecommendationPdfRow
        > {
  $$RecommendationsPdfTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $RecommendationsTable _recommendationIdTable(_$UserStateDatabase db) =>
      db.recommendations.createAlias(
        $_aliasNameGenerator(
          db.recommendationsPdf.recommendationId,
          db.recommendations.id,
        ),
      );

  $$RecommendationsTableProcessedTableManager get recommendationId {
    final $_column = $_itemColumn<int>('recommendation_id')!;

    final manager = $$RecommendationsTableTableManager(
      $_db,
      $_db.recommendations,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_recommendationIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$RecommendationsPdfTableFilterComposer
    extends Composer<_$UserStateDatabase, $RecommendationsPdfTable> {
  $$RecommendationsPdfTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get filePath => $composableBuilder(
    column: $table.filePath,
    builder: (column) => ColumnFilters(column),
  );

  $$RecommendationsTableFilterComposer get recommendationId {
    final $$RecommendationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recommendationId,
      referencedTable: $db.recommendations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecommendationsTableFilterComposer(
            $db: $db,
            $table: $db.recommendations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecommendationsPdfTableOrderingComposer
    extends Composer<_$UserStateDatabase, $RecommendationsPdfTable> {
  $$RecommendationsPdfTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get filePath => $composableBuilder(
    column: $table.filePath,
    builder: (column) => ColumnOrderings(column),
  );

  $$RecommendationsTableOrderingComposer get recommendationId {
    final $$RecommendationsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recommendationId,
      referencedTable: $db.recommendations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecommendationsTableOrderingComposer(
            $db: $db,
            $table: $db.recommendations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecommendationsPdfTableAnnotationComposer
    extends Composer<_$UserStateDatabase, $RecommendationsPdfTable> {
  $$RecommendationsPdfTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get filePath =>
      $composableBuilder(column: $table.filePath, builder: (column) => column);

  $$RecommendationsTableAnnotationComposer get recommendationId {
    final $$RecommendationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recommendationId,
      referencedTable: $db.recommendations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecommendationsTableAnnotationComposer(
            $db: $db,
            $table: $db.recommendations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecommendationsPdfTableTableManager
    extends
        RootTableManager<
          _$UserStateDatabase,
          $RecommendationsPdfTable,
          RecommendationPdfRow,
          $$RecommendationsPdfTableFilterComposer,
          $$RecommendationsPdfTableOrderingComposer,
          $$RecommendationsPdfTableAnnotationComposer,
          $$RecommendationsPdfTableCreateCompanionBuilder,
          $$RecommendationsPdfTableUpdateCompanionBuilder,
          (RecommendationPdfRow, $$RecommendationsPdfTableReferences),
          RecommendationPdfRow,
          PrefetchHooks Function({bool recommendationId})
        > {
  $$RecommendationsPdfTableTableManager(
    _$UserStateDatabase db,
    $RecommendationsPdfTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RecommendationsPdfTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RecommendationsPdfTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RecommendationsPdfTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> recommendationId = const Value.absent(),
                Value<String> filePath = const Value.absent(),
              }) => RecommendationsPdfCompanion(
                id: id,
                recommendationId: recommendationId,
                filePath: filePath,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int recommendationId,
                required String filePath,
              }) => RecommendationsPdfCompanion.insert(
                id: id,
                recommendationId: recommendationId,
                filePath: filePath,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$RecommendationsPdfTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({recommendationId = false}) {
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
                    if (recommendationId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.recommendationId,
                                referencedTable:
                                    $$RecommendationsPdfTableReferences
                                        ._recommendationIdTable(db),
                                referencedColumn:
                                    $$RecommendationsPdfTableReferences
                                        ._recommendationIdTable(db)
                                        .id,
                              )
                              as T;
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

typedef $$RecommendationsPdfTableProcessedTableManager =
    ProcessedTableManager<
      _$UserStateDatabase,
      $RecommendationsPdfTable,
      RecommendationPdfRow,
      $$RecommendationsPdfTableFilterComposer,
      $$RecommendationsPdfTableOrderingComposer,
      $$RecommendationsPdfTableAnnotationComposer,
      $$RecommendationsPdfTableCreateCompanionBuilder,
      $$RecommendationsPdfTableUpdateCompanionBuilder,
      (RecommendationPdfRow, $$RecommendationsPdfTableReferences),
      RecommendationPdfRow,
      PrefetchHooks Function({bool recommendationId})
    >;
typedef $$NotificationsLogTableCreateCompanionBuilder =
    NotificationsLogCompanion Function({
      Value<int> id,
      Value<int?> farmId,
      required String kind,
      required DateTime scheduledFor,
      Value<DateTime?> firedAt,
      Value<DateTime?> dismissedAt,
    });
typedef $$NotificationsLogTableUpdateCompanionBuilder =
    NotificationsLogCompanion Function({
      Value<int> id,
      Value<int?> farmId,
      Value<String> kind,
      Value<DateTime> scheduledFor,
      Value<DateTime?> firedAt,
      Value<DateTime?> dismissedAt,
    });

final class $$NotificationsLogTableReferences
    extends
        BaseReferences<
          _$UserStateDatabase,
          $NotificationsLogTable,
          NotificationLogRow
        > {
  $$NotificationsLogTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $FarmsTable _farmIdTable(_$UserStateDatabase db) =>
      db.farms.createAlias(
        $_aliasNameGenerator(db.notificationsLog.farmId, db.farms.id),
      );

  $$FarmsTableProcessedTableManager? get farmId {
    final $_column = $_itemColumn<int>('farm_id');
    if ($_column == null) return null;
    final manager = $$FarmsTableTableManager(
      $_db,
      $_db.farms,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_farmIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$NotificationsLogTableFilterComposer
    extends Composer<_$UserStateDatabase, $NotificationsLogTable> {
  $$NotificationsLogTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get scheduledFor => $composableBuilder(
    column: $table.scheduledFor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get firedAt => $composableBuilder(
    column: $table.firedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dismissedAt => $composableBuilder(
    column: $table.dismissedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$FarmsTableFilterComposer get farmId {
    final $$FarmsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.farmId,
      referencedTable: $db.farms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FarmsTableFilterComposer(
            $db: $db,
            $table: $db.farms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$NotificationsLogTableOrderingComposer
    extends Composer<_$UserStateDatabase, $NotificationsLogTable> {
  $$NotificationsLogTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get scheduledFor => $composableBuilder(
    column: $table.scheduledFor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get firedAt => $composableBuilder(
    column: $table.firedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dismissedAt => $composableBuilder(
    column: $table.dismissedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$FarmsTableOrderingComposer get farmId {
    final $$FarmsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.farmId,
      referencedTable: $db.farms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FarmsTableOrderingComposer(
            $db: $db,
            $table: $db.farms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$NotificationsLogTableAnnotationComposer
    extends Composer<_$UserStateDatabase, $NotificationsLogTable> {
  $$NotificationsLogTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<DateTime> get scheduledFor => $composableBuilder(
    column: $table.scheduledFor,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get firedAt =>
      $composableBuilder(column: $table.firedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get dismissedAt => $composableBuilder(
    column: $table.dismissedAt,
    builder: (column) => column,
  );

  $$FarmsTableAnnotationComposer get farmId {
    final $$FarmsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.farmId,
      referencedTable: $db.farms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FarmsTableAnnotationComposer(
            $db: $db,
            $table: $db.farms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$NotificationsLogTableTableManager
    extends
        RootTableManager<
          _$UserStateDatabase,
          $NotificationsLogTable,
          NotificationLogRow,
          $$NotificationsLogTableFilterComposer,
          $$NotificationsLogTableOrderingComposer,
          $$NotificationsLogTableAnnotationComposer,
          $$NotificationsLogTableCreateCompanionBuilder,
          $$NotificationsLogTableUpdateCompanionBuilder,
          (NotificationLogRow, $$NotificationsLogTableReferences),
          NotificationLogRow,
          PrefetchHooks Function({bool farmId})
        > {
  $$NotificationsLogTableTableManager(
    _$UserStateDatabase db,
    $NotificationsLogTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NotificationsLogTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NotificationsLogTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$NotificationsLogTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> farmId = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<DateTime> scheduledFor = const Value.absent(),
                Value<DateTime?> firedAt = const Value.absent(),
                Value<DateTime?> dismissedAt = const Value.absent(),
              }) => NotificationsLogCompanion(
                id: id,
                farmId: farmId,
                kind: kind,
                scheduledFor: scheduledFor,
                firedAt: firedAt,
                dismissedAt: dismissedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> farmId = const Value.absent(),
                required String kind,
                required DateTime scheduledFor,
                Value<DateTime?> firedAt = const Value.absent(),
                Value<DateTime?> dismissedAt = const Value.absent(),
              }) => NotificationsLogCompanion.insert(
                id: id,
                farmId: farmId,
                kind: kind,
                scheduledFor: scheduledFor,
                firedAt: firedAt,
                dismissedAt: dismissedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$NotificationsLogTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({farmId = false}) {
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
                    if (farmId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.farmId,
                                referencedTable:
                                    $$NotificationsLogTableReferences
                                        ._farmIdTable(db),
                                referencedColumn:
                                    $$NotificationsLogTableReferences
                                        ._farmIdTable(db)
                                        .id,
                              )
                              as T;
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

typedef $$NotificationsLogTableProcessedTableManager =
    ProcessedTableManager<
      _$UserStateDatabase,
      $NotificationsLogTable,
      NotificationLogRow,
      $$NotificationsLogTableFilterComposer,
      $$NotificationsLogTableOrderingComposer,
      $$NotificationsLogTableAnnotationComposer,
      $$NotificationsLogTableCreateCompanionBuilder,
      $$NotificationsLogTableUpdateCompanionBuilder,
      (NotificationLogRow, $$NotificationsLogTableReferences),
      NotificationLogRow,
      PrefetchHooks Function({bool farmId})
    >;
typedef $$EvaluationEventsTableCreateCompanionBuilder =
    EvaluationEventsCompanion Function({
      Value<int> id,
      Value<DateTime> ts,
      required String eventType,
      required String payloadJson,
    });
typedef $$EvaluationEventsTableUpdateCompanionBuilder =
    EvaluationEventsCompanion Function({
      Value<int> id,
      Value<DateTime> ts,
      Value<String> eventType,
      Value<String> payloadJson,
    });

class $$EvaluationEventsTableFilterComposer
    extends Composer<_$UserStateDatabase, $EvaluationEventsTable> {
  $$EvaluationEventsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get ts => $composableBuilder(
    column: $table.ts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get eventType => $composableBuilder(
    column: $table.eventType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );
}

class $$EvaluationEventsTableOrderingComposer
    extends Composer<_$UserStateDatabase, $EvaluationEventsTable> {
  $$EvaluationEventsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get ts => $composableBuilder(
    column: $table.ts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get eventType => $composableBuilder(
    column: $table.eventType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$EvaluationEventsTableAnnotationComposer
    extends Composer<_$UserStateDatabase, $EvaluationEventsTable> {
  $$EvaluationEventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get ts =>
      $composableBuilder(column: $table.ts, builder: (column) => column);

  GeneratedColumn<String> get eventType =>
      $composableBuilder(column: $table.eventType, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );
}

class $$EvaluationEventsTableTableManager
    extends
        RootTableManager<
          _$UserStateDatabase,
          $EvaluationEventsTable,
          EvaluationEventRow,
          $$EvaluationEventsTableFilterComposer,
          $$EvaluationEventsTableOrderingComposer,
          $$EvaluationEventsTableAnnotationComposer,
          $$EvaluationEventsTableCreateCompanionBuilder,
          $$EvaluationEventsTableUpdateCompanionBuilder,
          (
            EvaluationEventRow,
            BaseReferences<
              _$UserStateDatabase,
              $EvaluationEventsTable,
              EvaluationEventRow
            >,
          ),
          EvaluationEventRow,
          PrefetchHooks Function()
        > {
  $$EvaluationEventsTableTableManager(
    _$UserStateDatabase db,
    $EvaluationEventsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EvaluationEventsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EvaluationEventsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EvaluationEventsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> ts = const Value.absent(),
                Value<String> eventType = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
              }) => EvaluationEventsCompanion(
                id: id,
                ts: ts,
                eventType: eventType,
                payloadJson: payloadJson,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> ts = const Value.absent(),
                required String eventType,
                required String payloadJson,
              }) => EvaluationEventsCompanion.insert(
                id: id,
                ts: ts,
                eventType: eventType,
                payloadJson: payloadJson,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$EvaluationEventsTableProcessedTableManager =
    ProcessedTableManager<
      _$UserStateDatabase,
      $EvaluationEventsTable,
      EvaluationEventRow,
      $$EvaluationEventsTableFilterComposer,
      $$EvaluationEventsTableOrderingComposer,
      $$EvaluationEventsTableAnnotationComposer,
      $$EvaluationEventsTableCreateCompanionBuilder,
      $$EvaluationEventsTableUpdateCompanionBuilder,
      (
        EvaluationEventRow,
        BaseReferences<
          _$UserStateDatabase,
          $EvaluationEventsTable,
          EvaluationEventRow
        >,
      ),
      EvaluationEventRow,
      PrefetchHooks Function()
    >;
typedef $$AppSettingsTableCreateCompanionBuilder =
    AppSettingsCompanion Function({
      required String key,
      Value<String?> value,
      Value<int> rowid,
    });
typedef $$AppSettingsTableUpdateCompanionBuilder =
    AppSettingsCompanion Function({
      Value<String> key,
      Value<String?> value,
      Value<int> rowid,
    });

class $$AppSettingsTableFilterComposer
    extends Composer<_$UserStateDatabase, $AppSettingsTable> {
  $$AppSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppSettingsTableOrderingComposer
    extends Composer<_$UserStateDatabase, $AppSettingsTable> {
  $$AppSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppSettingsTableAnnotationComposer
    extends Composer<_$UserStateDatabase, $AppSettingsTable> {
  $$AppSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$AppSettingsTableTableManager
    extends
        RootTableManager<
          _$UserStateDatabase,
          $AppSettingsTable,
          AppSettingRow,
          $$AppSettingsTableFilterComposer,
          $$AppSettingsTableOrderingComposer,
          $$AppSettingsTableAnnotationComposer,
          $$AppSettingsTableCreateCompanionBuilder,
          $$AppSettingsTableUpdateCompanionBuilder,
          (
            AppSettingRow,
            BaseReferences<
              _$UserStateDatabase,
              $AppSettingsTable,
              AppSettingRow
            >,
          ),
          AppSettingRow,
          PrefetchHooks Function()
        > {
  $$AppSettingsTableTableManager(
    _$UserStateDatabase db,
    $AppSettingsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> key = const Value.absent(),
                Value<String?> value = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AppSettingsCompanion(key: key, value: value, rowid: rowid),
          createCompanionCallback:
              ({
                required String key,
                Value<String?> value = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AppSettingsCompanion.insert(
                key: key,
                value: value,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$UserStateDatabase,
      $AppSettingsTable,
      AppSettingRow,
      $$AppSettingsTableFilterComposer,
      $$AppSettingsTableOrderingComposer,
      $$AppSettingsTableAnnotationComposer,
      $$AppSettingsTableCreateCompanionBuilder,
      $$AppSettingsTableUpdateCompanionBuilder,
      (
        AppSettingRow,
        BaseReferences<_$UserStateDatabase, $AppSettingsTable, AppSettingRow>,
      ),
      AppSettingRow,
      PrefetchHooks Function()
    >;

class $UserStateDatabaseManager {
  final _$UserStateDatabase _db;
  $UserStateDatabaseManager(this._db);
  $$FarmsTableTableManager get farms =>
      $$FarmsTableTableManager(_db, _db.farms);
  $$CropDiaryEntriesTableTableManager get cropDiaryEntries =>
      $$CropDiaryEntriesTableTableManager(_db, _db.cropDiaryEntries);
  $$RecommendationsTableTableManager get recommendations =>
      $$RecommendationsTableTableManager(_db, _db.recommendations);
  $$RecommendationsPdfTableTableManager get recommendationsPdf =>
      $$RecommendationsPdfTableTableManager(_db, _db.recommendationsPdf);
  $$NotificationsLogTableTableManager get notificationsLog =>
      $$NotificationsLogTableTableManager(_db, _db.notificationsLog);
  $$EvaluationEventsTableTableManager get evaluationEvents =>
      $$EvaluationEventsTableTableManager(_db, _db.evaluationEvents);
  $$AppSettingsTableTableManager get appSettings =>
      $$AppSettingsTableTableManager(_db, _db.appSettings);
}
