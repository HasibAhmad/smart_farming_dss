// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dss_database.dart';

// ignore_for_file: type=lint
class $SchemaMetaTable extends SchemaMeta
    with TableInfo<$SchemaMetaTable, SchemaMetaRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SchemaMetaTable(this.attachedDatabase, [this._alias]);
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
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'schema_meta';
  @override
  VerificationContext validateIntegrity(
    Insertable<SchemaMetaRow> instance, {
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
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  SchemaMetaRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SchemaMetaRow(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $SchemaMetaTable createAlias(String alias) {
    return $SchemaMetaTable(attachedDatabase, alias);
  }
}

class SchemaMetaRow extends DataClass implements Insertable<SchemaMetaRow> {
  final String key;
  final String value;
  const SchemaMetaRow({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  SchemaMetaCompanion toCompanion(bool nullToAbsent) {
    return SchemaMetaCompanion(key: Value(key), value: Value(value));
  }

  factory SchemaMetaRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SchemaMetaRow(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
    };
  }

  SchemaMetaRow copyWith({String? key, String? value}) =>
      SchemaMetaRow(key: key ?? this.key, value: value ?? this.value);
  SchemaMetaRow copyWithCompanion(SchemaMetaCompanion data) {
    return SchemaMetaRow(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SchemaMetaRow(')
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
      (other is SchemaMetaRow &&
          other.key == this.key &&
          other.value == this.value);
}

class SchemaMetaCompanion extends UpdateCompanion<SchemaMetaRow> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const SchemaMetaCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SchemaMetaCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value);
  static Insertable<SchemaMetaRow> custom({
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

  SchemaMetaCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<int>? rowid,
  }) {
    return SchemaMetaCompanion(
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
    return (StringBuffer('SchemaMetaCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CropsTable extends Crops with TableInfo<$CropsTable, CropRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CropsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _cropIdMeta = const VerificationMeta('cropId');
  @override
  late final GeneratedColumn<int> cropId = GeneratedColumn<int>(
    'crop_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _canonicalDariMeta = const VerificationMeta(
    'canonicalDari',
  );
  @override
  late final GeneratedColumn<String> canonicalDari = GeneratedColumn<String>(
    'canonical_dari',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _canonicalPashtoMeta = const VerificationMeta(
    'canonicalPashto',
  );
  @override
  late final GeneratedColumn<String> canonicalPashto = GeneratedColumn<String>(
    'canonical_pashto',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _canonicalEnglishMeta = const VerificationMeta(
    'canonicalEnglish',
  );
  @override
  late final GeneratedColumn<String> canonicalEnglish = GeneratedColumn<String>(
    'canonical_english',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _scientificNameMeta = const VerificationMeta(
    'scientificName',
  );
  @override
  late final GeneratedColumn<String> scientificName = GeneratedColumn<String>(
    'scientific_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cropFamilyMeta = const VerificationMeta(
    'cropFamily',
  );
  @override
  late final GeneratedColumn<String> cropFamily = GeneratedColumn<String>(
    'crop_family',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cropCategoryMeta = const VerificationMeta(
    'cropCategory',
  );
  @override
  late final GeneratedColumn<String> cropCategory = GeneratedColumn<String>(
    'crop_category',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _iconAssetMeta = const VerificationMeta(
    'iconAsset',
  );
  @override
  late final GeneratedColumn<String> iconAsset = GeneratedColumn<String>(
    'icon_asset',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _verifiedByExpertMeta = const VerificationMeta(
    'verifiedByExpert',
  );
  @override
  late final GeneratedColumn<int> verifiedByExpert = GeneratedColumn<int>(
    'verified_by_expert',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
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
    cropId,
    canonicalDari,
    canonicalPashto,
    canonicalEnglish,
    scientificName,
    cropFamily,
    cropCategory,
    iconAsset,
    verifiedByExpert,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'crops';
  @override
  VerificationContext validateIntegrity(
    Insertable<CropRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('crop_id')) {
      context.handle(
        _cropIdMeta,
        cropId.isAcceptableOrUnknown(data['crop_id']!, _cropIdMeta),
      );
    }
    if (data.containsKey('canonical_dari')) {
      context.handle(
        _canonicalDariMeta,
        canonicalDari.isAcceptableOrUnknown(
          data['canonical_dari']!,
          _canonicalDariMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_canonicalDariMeta);
    }
    if (data.containsKey('canonical_pashto')) {
      context.handle(
        _canonicalPashtoMeta,
        canonicalPashto.isAcceptableOrUnknown(
          data['canonical_pashto']!,
          _canonicalPashtoMeta,
        ),
      );
    }
    if (data.containsKey('canonical_english')) {
      context.handle(
        _canonicalEnglishMeta,
        canonicalEnglish.isAcceptableOrUnknown(
          data['canonical_english']!,
          _canonicalEnglishMeta,
        ),
      );
    }
    if (data.containsKey('scientific_name')) {
      context.handle(
        _scientificNameMeta,
        scientificName.isAcceptableOrUnknown(
          data['scientific_name']!,
          _scientificNameMeta,
        ),
      );
    }
    if (data.containsKey('crop_family')) {
      context.handle(
        _cropFamilyMeta,
        cropFamily.isAcceptableOrUnknown(data['crop_family']!, _cropFamilyMeta),
      );
    }
    if (data.containsKey('crop_category')) {
      context.handle(
        _cropCategoryMeta,
        cropCategory.isAcceptableOrUnknown(
          data['crop_category']!,
          _cropCategoryMeta,
        ),
      );
    }
    if (data.containsKey('icon_asset')) {
      context.handle(
        _iconAssetMeta,
        iconAsset.isAcceptableOrUnknown(data['icon_asset']!, _iconAssetMeta),
      );
    }
    if (data.containsKey('verified_by_expert')) {
      context.handle(
        _verifiedByExpertMeta,
        verifiedByExpert.isAcceptableOrUnknown(
          data['verified_by_expert']!,
          _verifiedByExpertMeta,
        ),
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
  Set<GeneratedColumn> get $primaryKey => {cropId};
  @override
  CropRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CropRow(
      cropId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}crop_id'],
      )!,
      canonicalDari: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}canonical_dari'],
      )!,
      canonicalPashto: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}canonical_pashto'],
      ),
      canonicalEnglish: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}canonical_english'],
      ),
      scientificName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scientific_name'],
      ),
      cropFamily: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}crop_family'],
      ),
      cropCategory: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}crop_category'],
      ),
      iconAsset: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon_asset'],
      ),
      verifiedByExpert: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}verified_by_expert'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $CropsTable createAlias(String alias) {
    return $CropsTable(attachedDatabase, alias);
  }
}

class CropRow extends DataClass implements Insertable<CropRow> {
  final int cropId;
  final String canonicalDari;
  final String? canonicalPashto;
  final String? canonicalEnglish;
  final String? scientificName;
  final String? cropFamily;
  final String? cropCategory;
  final String? iconAsset;
  final int verifiedByExpert;
  final String? notes;
  const CropRow({
    required this.cropId,
    required this.canonicalDari,
    this.canonicalPashto,
    this.canonicalEnglish,
    this.scientificName,
    this.cropFamily,
    this.cropCategory,
    this.iconAsset,
    required this.verifiedByExpert,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['crop_id'] = Variable<int>(cropId);
    map['canonical_dari'] = Variable<String>(canonicalDari);
    if (!nullToAbsent || canonicalPashto != null) {
      map['canonical_pashto'] = Variable<String>(canonicalPashto);
    }
    if (!nullToAbsent || canonicalEnglish != null) {
      map['canonical_english'] = Variable<String>(canonicalEnglish);
    }
    if (!nullToAbsent || scientificName != null) {
      map['scientific_name'] = Variable<String>(scientificName);
    }
    if (!nullToAbsent || cropFamily != null) {
      map['crop_family'] = Variable<String>(cropFamily);
    }
    if (!nullToAbsent || cropCategory != null) {
      map['crop_category'] = Variable<String>(cropCategory);
    }
    if (!nullToAbsent || iconAsset != null) {
      map['icon_asset'] = Variable<String>(iconAsset);
    }
    map['verified_by_expert'] = Variable<int>(verifiedByExpert);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  CropsCompanion toCompanion(bool nullToAbsent) {
    return CropsCompanion(
      cropId: Value(cropId),
      canonicalDari: Value(canonicalDari),
      canonicalPashto: canonicalPashto == null && nullToAbsent
          ? const Value.absent()
          : Value(canonicalPashto),
      canonicalEnglish: canonicalEnglish == null && nullToAbsent
          ? const Value.absent()
          : Value(canonicalEnglish),
      scientificName: scientificName == null && nullToAbsent
          ? const Value.absent()
          : Value(scientificName),
      cropFamily: cropFamily == null && nullToAbsent
          ? const Value.absent()
          : Value(cropFamily),
      cropCategory: cropCategory == null && nullToAbsent
          ? const Value.absent()
          : Value(cropCategory),
      iconAsset: iconAsset == null && nullToAbsent
          ? const Value.absent()
          : Value(iconAsset),
      verifiedByExpert: Value(verifiedByExpert),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory CropRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CropRow(
      cropId: serializer.fromJson<int>(json['cropId']),
      canonicalDari: serializer.fromJson<String>(json['canonicalDari']),
      canonicalPashto: serializer.fromJson<String?>(json['canonicalPashto']),
      canonicalEnglish: serializer.fromJson<String?>(json['canonicalEnglish']),
      scientificName: serializer.fromJson<String?>(json['scientificName']),
      cropFamily: serializer.fromJson<String?>(json['cropFamily']),
      cropCategory: serializer.fromJson<String?>(json['cropCategory']),
      iconAsset: serializer.fromJson<String?>(json['iconAsset']),
      verifiedByExpert: serializer.fromJson<int>(json['verifiedByExpert']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'cropId': serializer.toJson<int>(cropId),
      'canonicalDari': serializer.toJson<String>(canonicalDari),
      'canonicalPashto': serializer.toJson<String?>(canonicalPashto),
      'canonicalEnglish': serializer.toJson<String?>(canonicalEnglish),
      'scientificName': serializer.toJson<String?>(scientificName),
      'cropFamily': serializer.toJson<String?>(cropFamily),
      'cropCategory': serializer.toJson<String?>(cropCategory),
      'iconAsset': serializer.toJson<String?>(iconAsset),
      'verifiedByExpert': serializer.toJson<int>(verifiedByExpert),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  CropRow copyWith({
    int? cropId,
    String? canonicalDari,
    Value<String?> canonicalPashto = const Value.absent(),
    Value<String?> canonicalEnglish = const Value.absent(),
    Value<String?> scientificName = const Value.absent(),
    Value<String?> cropFamily = const Value.absent(),
    Value<String?> cropCategory = const Value.absent(),
    Value<String?> iconAsset = const Value.absent(),
    int? verifiedByExpert,
    Value<String?> notes = const Value.absent(),
  }) => CropRow(
    cropId: cropId ?? this.cropId,
    canonicalDari: canonicalDari ?? this.canonicalDari,
    canonicalPashto: canonicalPashto.present
        ? canonicalPashto.value
        : this.canonicalPashto,
    canonicalEnglish: canonicalEnglish.present
        ? canonicalEnglish.value
        : this.canonicalEnglish,
    scientificName: scientificName.present
        ? scientificName.value
        : this.scientificName,
    cropFamily: cropFamily.present ? cropFamily.value : this.cropFamily,
    cropCategory: cropCategory.present ? cropCategory.value : this.cropCategory,
    iconAsset: iconAsset.present ? iconAsset.value : this.iconAsset,
    verifiedByExpert: verifiedByExpert ?? this.verifiedByExpert,
    notes: notes.present ? notes.value : this.notes,
  );
  CropRow copyWithCompanion(CropsCompanion data) {
    return CropRow(
      cropId: data.cropId.present ? data.cropId.value : this.cropId,
      canonicalDari: data.canonicalDari.present
          ? data.canonicalDari.value
          : this.canonicalDari,
      canonicalPashto: data.canonicalPashto.present
          ? data.canonicalPashto.value
          : this.canonicalPashto,
      canonicalEnglish: data.canonicalEnglish.present
          ? data.canonicalEnglish.value
          : this.canonicalEnglish,
      scientificName: data.scientificName.present
          ? data.scientificName.value
          : this.scientificName,
      cropFamily: data.cropFamily.present
          ? data.cropFamily.value
          : this.cropFamily,
      cropCategory: data.cropCategory.present
          ? data.cropCategory.value
          : this.cropCategory,
      iconAsset: data.iconAsset.present ? data.iconAsset.value : this.iconAsset,
      verifiedByExpert: data.verifiedByExpert.present
          ? data.verifiedByExpert.value
          : this.verifiedByExpert,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CropRow(')
          ..write('cropId: $cropId, ')
          ..write('canonicalDari: $canonicalDari, ')
          ..write('canonicalPashto: $canonicalPashto, ')
          ..write('canonicalEnglish: $canonicalEnglish, ')
          ..write('scientificName: $scientificName, ')
          ..write('cropFamily: $cropFamily, ')
          ..write('cropCategory: $cropCategory, ')
          ..write('iconAsset: $iconAsset, ')
          ..write('verifiedByExpert: $verifiedByExpert, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    cropId,
    canonicalDari,
    canonicalPashto,
    canonicalEnglish,
    scientificName,
    cropFamily,
    cropCategory,
    iconAsset,
    verifiedByExpert,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CropRow &&
          other.cropId == this.cropId &&
          other.canonicalDari == this.canonicalDari &&
          other.canonicalPashto == this.canonicalPashto &&
          other.canonicalEnglish == this.canonicalEnglish &&
          other.scientificName == this.scientificName &&
          other.cropFamily == this.cropFamily &&
          other.cropCategory == this.cropCategory &&
          other.iconAsset == this.iconAsset &&
          other.verifiedByExpert == this.verifiedByExpert &&
          other.notes == this.notes);
}

class CropsCompanion extends UpdateCompanion<CropRow> {
  final Value<int> cropId;
  final Value<String> canonicalDari;
  final Value<String?> canonicalPashto;
  final Value<String?> canonicalEnglish;
  final Value<String?> scientificName;
  final Value<String?> cropFamily;
  final Value<String?> cropCategory;
  final Value<String?> iconAsset;
  final Value<int> verifiedByExpert;
  final Value<String?> notes;
  const CropsCompanion({
    this.cropId = const Value.absent(),
    this.canonicalDari = const Value.absent(),
    this.canonicalPashto = const Value.absent(),
    this.canonicalEnglish = const Value.absent(),
    this.scientificName = const Value.absent(),
    this.cropFamily = const Value.absent(),
    this.cropCategory = const Value.absent(),
    this.iconAsset = const Value.absent(),
    this.verifiedByExpert = const Value.absent(),
    this.notes = const Value.absent(),
  });
  CropsCompanion.insert({
    this.cropId = const Value.absent(),
    required String canonicalDari,
    this.canonicalPashto = const Value.absent(),
    this.canonicalEnglish = const Value.absent(),
    this.scientificName = const Value.absent(),
    this.cropFamily = const Value.absent(),
    this.cropCategory = const Value.absent(),
    this.iconAsset = const Value.absent(),
    this.verifiedByExpert = const Value.absent(),
    this.notes = const Value.absent(),
  }) : canonicalDari = Value(canonicalDari);
  static Insertable<CropRow> custom({
    Expression<int>? cropId,
    Expression<String>? canonicalDari,
    Expression<String>? canonicalPashto,
    Expression<String>? canonicalEnglish,
    Expression<String>? scientificName,
    Expression<String>? cropFamily,
    Expression<String>? cropCategory,
    Expression<String>? iconAsset,
    Expression<int>? verifiedByExpert,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (cropId != null) 'crop_id': cropId,
      if (canonicalDari != null) 'canonical_dari': canonicalDari,
      if (canonicalPashto != null) 'canonical_pashto': canonicalPashto,
      if (canonicalEnglish != null) 'canonical_english': canonicalEnglish,
      if (scientificName != null) 'scientific_name': scientificName,
      if (cropFamily != null) 'crop_family': cropFamily,
      if (cropCategory != null) 'crop_category': cropCategory,
      if (iconAsset != null) 'icon_asset': iconAsset,
      if (verifiedByExpert != null) 'verified_by_expert': verifiedByExpert,
      if (notes != null) 'notes': notes,
    });
  }

  CropsCompanion copyWith({
    Value<int>? cropId,
    Value<String>? canonicalDari,
    Value<String?>? canonicalPashto,
    Value<String?>? canonicalEnglish,
    Value<String?>? scientificName,
    Value<String?>? cropFamily,
    Value<String?>? cropCategory,
    Value<String?>? iconAsset,
    Value<int>? verifiedByExpert,
    Value<String?>? notes,
  }) {
    return CropsCompanion(
      cropId: cropId ?? this.cropId,
      canonicalDari: canonicalDari ?? this.canonicalDari,
      canonicalPashto: canonicalPashto ?? this.canonicalPashto,
      canonicalEnglish: canonicalEnglish ?? this.canonicalEnglish,
      scientificName: scientificName ?? this.scientificName,
      cropFamily: cropFamily ?? this.cropFamily,
      cropCategory: cropCategory ?? this.cropCategory,
      iconAsset: iconAsset ?? this.iconAsset,
      verifiedByExpert: verifiedByExpert ?? this.verifiedByExpert,
      notes: notes ?? this.notes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (cropId.present) {
      map['crop_id'] = Variable<int>(cropId.value);
    }
    if (canonicalDari.present) {
      map['canonical_dari'] = Variable<String>(canonicalDari.value);
    }
    if (canonicalPashto.present) {
      map['canonical_pashto'] = Variable<String>(canonicalPashto.value);
    }
    if (canonicalEnglish.present) {
      map['canonical_english'] = Variable<String>(canonicalEnglish.value);
    }
    if (scientificName.present) {
      map['scientific_name'] = Variable<String>(scientificName.value);
    }
    if (cropFamily.present) {
      map['crop_family'] = Variable<String>(cropFamily.value);
    }
    if (cropCategory.present) {
      map['crop_category'] = Variable<String>(cropCategory.value);
    }
    if (iconAsset.present) {
      map['icon_asset'] = Variable<String>(iconAsset.value);
    }
    if (verifiedByExpert.present) {
      map['verified_by_expert'] = Variable<int>(verifiedByExpert.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CropsCompanion(')
          ..write('cropId: $cropId, ')
          ..write('canonicalDari: $canonicalDari, ')
          ..write('canonicalPashto: $canonicalPashto, ')
          ..write('canonicalEnglish: $canonicalEnglish, ')
          ..write('scientificName: $scientificName, ')
          ..write('cropFamily: $cropFamily, ')
          ..write('cropCategory: $cropCategory, ')
          ..write('iconAsset: $iconAsset, ')
          ..write('verifiedByExpert: $verifiedByExpert, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

class $CropAliasesTable extends CropAliases
    with TableInfo<$CropAliasesTable, CropAliasRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CropAliasesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _aliasDariMeta = const VerificationMeta(
    'aliasDari',
  );
  @override
  late final GeneratedColumn<String> aliasDari = GeneratedColumn<String>(
    'alias_dari',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _canonicalDariMeta = const VerificationMeta(
    'canonicalDari',
  );
  @override
  late final GeneratedColumn<String> canonicalDari = GeneratedColumn<String>(
    'canonical_dari',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cropIdMeta = const VerificationMeta('cropId');
  @override
  late final GeneratedColumn<int> cropId = GeneratedColumn<int>(
    'crop_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES crops (crop_id)',
    ),
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    aliasDari,
    canonicalDari,
    cropId,
    source,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'crop_aliases';
  @override
  VerificationContext validateIntegrity(
    Insertable<CropAliasRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('alias_dari')) {
      context.handle(
        _aliasDariMeta,
        aliasDari.isAcceptableOrUnknown(data['alias_dari']!, _aliasDariMeta),
      );
    } else if (isInserting) {
      context.missing(_aliasDariMeta);
    }
    if (data.containsKey('canonical_dari')) {
      context.handle(
        _canonicalDariMeta,
        canonicalDari.isAcceptableOrUnknown(
          data['canonical_dari']!,
          _canonicalDariMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_canonicalDariMeta);
    }
    if (data.containsKey('crop_id')) {
      context.handle(
        _cropIdMeta,
        cropId.isAcceptableOrUnknown(data['crop_id']!, _cropIdMeta),
      );
    } else if (isInserting) {
      context.missing(_cropIdMeta);
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {aliasDari};
  @override
  CropAliasRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CropAliasRow(
      aliasDari: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}alias_dari'],
      )!,
      canonicalDari: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}canonical_dari'],
      )!,
      cropId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}crop_id'],
      )!,
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      ),
    );
  }

  @override
  $CropAliasesTable createAlias(String alias) {
    return $CropAliasesTable(attachedDatabase, alias);
  }
}

class CropAliasRow extends DataClass implements Insertable<CropAliasRow> {
  final String aliasDari;
  final String canonicalDari;
  final int cropId;
  final String? source;
  const CropAliasRow({
    required this.aliasDari,
    required this.canonicalDari,
    required this.cropId,
    this.source,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['alias_dari'] = Variable<String>(aliasDari);
    map['canonical_dari'] = Variable<String>(canonicalDari);
    map['crop_id'] = Variable<int>(cropId);
    if (!nullToAbsent || source != null) {
      map['source'] = Variable<String>(source);
    }
    return map;
  }

  CropAliasesCompanion toCompanion(bool nullToAbsent) {
    return CropAliasesCompanion(
      aliasDari: Value(aliasDari),
      canonicalDari: Value(canonicalDari),
      cropId: Value(cropId),
      source: source == null && nullToAbsent
          ? const Value.absent()
          : Value(source),
    );
  }

  factory CropAliasRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CropAliasRow(
      aliasDari: serializer.fromJson<String>(json['aliasDari']),
      canonicalDari: serializer.fromJson<String>(json['canonicalDari']),
      cropId: serializer.fromJson<int>(json['cropId']),
      source: serializer.fromJson<String?>(json['source']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'aliasDari': serializer.toJson<String>(aliasDari),
      'canonicalDari': serializer.toJson<String>(canonicalDari),
      'cropId': serializer.toJson<int>(cropId),
      'source': serializer.toJson<String?>(source),
    };
  }

  CropAliasRow copyWith({
    String? aliasDari,
    String? canonicalDari,
    int? cropId,
    Value<String?> source = const Value.absent(),
  }) => CropAliasRow(
    aliasDari: aliasDari ?? this.aliasDari,
    canonicalDari: canonicalDari ?? this.canonicalDari,
    cropId: cropId ?? this.cropId,
    source: source.present ? source.value : this.source,
  );
  CropAliasRow copyWithCompanion(CropAliasesCompanion data) {
    return CropAliasRow(
      aliasDari: data.aliasDari.present ? data.aliasDari.value : this.aliasDari,
      canonicalDari: data.canonicalDari.present
          ? data.canonicalDari.value
          : this.canonicalDari,
      cropId: data.cropId.present ? data.cropId.value : this.cropId,
      source: data.source.present ? data.source.value : this.source,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CropAliasRow(')
          ..write('aliasDari: $aliasDari, ')
          ..write('canonicalDari: $canonicalDari, ')
          ..write('cropId: $cropId, ')
          ..write('source: $source')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(aliasDari, canonicalDari, cropId, source);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CropAliasRow &&
          other.aliasDari == this.aliasDari &&
          other.canonicalDari == this.canonicalDari &&
          other.cropId == this.cropId &&
          other.source == this.source);
}

class CropAliasesCompanion extends UpdateCompanion<CropAliasRow> {
  final Value<String> aliasDari;
  final Value<String> canonicalDari;
  final Value<int> cropId;
  final Value<String?> source;
  final Value<int> rowid;
  const CropAliasesCompanion({
    this.aliasDari = const Value.absent(),
    this.canonicalDari = const Value.absent(),
    this.cropId = const Value.absent(),
    this.source = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CropAliasesCompanion.insert({
    required String aliasDari,
    required String canonicalDari,
    required int cropId,
    this.source = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : aliasDari = Value(aliasDari),
       canonicalDari = Value(canonicalDari),
       cropId = Value(cropId);
  static Insertable<CropAliasRow> custom({
    Expression<String>? aliasDari,
    Expression<String>? canonicalDari,
    Expression<int>? cropId,
    Expression<String>? source,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (aliasDari != null) 'alias_dari': aliasDari,
      if (canonicalDari != null) 'canonical_dari': canonicalDari,
      if (cropId != null) 'crop_id': cropId,
      if (source != null) 'source': source,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CropAliasesCompanion copyWith({
    Value<String>? aliasDari,
    Value<String>? canonicalDari,
    Value<int>? cropId,
    Value<String?>? source,
    Value<int>? rowid,
  }) {
    return CropAliasesCompanion(
      aliasDari: aliasDari ?? this.aliasDari,
      canonicalDari: canonicalDari ?? this.canonicalDari,
      cropId: cropId ?? this.cropId,
      source: source ?? this.source,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (aliasDari.present) {
      map['alias_dari'] = Variable<String>(aliasDari.value);
    }
    if (canonicalDari.present) {
      map['canonical_dari'] = Variable<String>(canonicalDari.value);
    }
    if (cropId.present) {
      map['crop_id'] = Variable<int>(cropId.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CropAliasesCompanion(')
          ..write('aliasDari: $aliasDari, ')
          ..write('canonicalDari: $canonicalDari, ')
          ..write('cropId: $cropId, ')
          ..write('source: $source, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProvincesTable extends Provinces
    with TableInfo<$ProvincesTable, ProvinceRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProvincesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _provinceIdMeta = const VerificationMeta(
    'provinceId',
  );
  @override
  late final GeneratedColumn<int> provinceId = GeneratedColumn<int>(
    'province_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameDariMeta = const VerificationMeta(
    'nameDari',
  );
  @override
  late final GeneratedColumn<String> nameDari = GeneratedColumn<String>(
    'name_dari',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _namePashtoMeta = const VerificationMeta(
    'namePashto',
  );
  @override
  late final GeneratedColumn<String> namePashto = GeneratedColumn<String>(
    'name_pashto',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameEnglishMeta = const VerificationMeta(
    'nameEnglish',
  );
  @override
  late final GeneratedColumn<String> nameEnglish = GeneratedColumn<String>(
    'name_english',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _defaultClimateZoneMeta =
      const VerificationMeta('defaultClimateZone');
  @override
  late final GeneratedColumn<String>
  defaultClimateZone = GeneratedColumn<String>(
    'default_climate_zone',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(minTextLength: 1),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints:
        'NOT NULL CHECK (default_climate_zone IN (\'cold\',\'warm\',\'temperate\'))',
  );
  static const VerificationMeta _faoNaezZoneMeta = const VerificationMeta(
    'faoNaezZone',
  );
  @override
  late final GeneratedColumn<String> faoNaezZone = GeneratedColumn<String>(
    'fao_naez_zone',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _soilAtlasZoneMeta = const VerificationMeta(
    'soilAtlasZone',
  );
  @override
  late final GeneratedColumn<String> soilAtlasZone = GeneratedColumn<String>(
    'soil_atlas_zone',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _elevationBandMeta = const VerificationMeta(
    'elevationBand',
  );
  @override
  late final GeneratedColumn<String> elevationBand = GeneratedColumn<String>(
    'elevation_band',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _citationKeyMeta = const VerificationMeta(
    'citationKey',
  );
  @override
  late final GeneratedColumn<String> citationKey = GeneratedColumn<String>(
    'citation_key',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _requiresExpertReviewMeta =
      const VerificationMeta('requiresExpertReview');
  @override
  late final GeneratedColumn<int> requiresExpertReview = GeneratedColumn<int>(
    'requires_expert_review',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  @override
  List<GeneratedColumn> get $columns => [
    provinceId,
    nameDari,
    namePashto,
    nameEnglish,
    defaultClimateZone,
    faoNaezZone,
    soilAtlasZone,
    elevationBand,
    citationKey,
    requiresExpertReview,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'provinces';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProvinceRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('province_id')) {
      context.handle(
        _provinceIdMeta,
        provinceId.isAcceptableOrUnknown(data['province_id']!, _provinceIdMeta),
      );
    }
    if (data.containsKey('name_dari')) {
      context.handle(
        _nameDariMeta,
        nameDari.isAcceptableOrUnknown(data['name_dari']!, _nameDariMeta),
      );
    } else if (isInserting) {
      context.missing(_nameDariMeta);
    }
    if (data.containsKey('name_pashto')) {
      context.handle(
        _namePashtoMeta,
        namePashto.isAcceptableOrUnknown(data['name_pashto']!, _namePashtoMeta),
      );
    }
    if (data.containsKey('name_english')) {
      context.handle(
        _nameEnglishMeta,
        nameEnglish.isAcceptableOrUnknown(
          data['name_english']!,
          _nameEnglishMeta,
        ),
      );
    }
    if (data.containsKey('default_climate_zone')) {
      context.handle(
        _defaultClimateZoneMeta,
        defaultClimateZone.isAcceptableOrUnknown(
          data['default_climate_zone']!,
          _defaultClimateZoneMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_defaultClimateZoneMeta);
    }
    if (data.containsKey('fao_naez_zone')) {
      context.handle(
        _faoNaezZoneMeta,
        faoNaezZone.isAcceptableOrUnknown(
          data['fao_naez_zone']!,
          _faoNaezZoneMeta,
        ),
      );
    }
    if (data.containsKey('soil_atlas_zone')) {
      context.handle(
        _soilAtlasZoneMeta,
        soilAtlasZone.isAcceptableOrUnknown(
          data['soil_atlas_zone']!,
          _soilAtlasZoneMeta,
        ),
      );
    }
    if (data.containsKey('elevation_band')) {
      context.handle(
        _elevationBandMeta,
        elevationBand.isAcceptableOrUnknown(
          data['elevation_band']!,
          _elevationBandMeta,
        ),
      );
    }
    if (data.containsKey('citation_key')) {
      context.handle(
        _citationKeyMeta,
        citationKey.isAcceptableOrUnknown(
          data['citation_key']!,
          _citationKeyMeta,
        ),
      );
    }
    if (data.containsKey('requires_expert_review')) {
      context.handle(
        _requiresExpertReviewMeta,
        requiresExpertReview.isAcceptableOrUnknown(
          data['requires_expert_review']!,
          _requiresExpertReviewMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {provinceId};
  @override
  ProvinceRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProvinceRow(
      provinceId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}province_id'],
      )!,
      nameDari: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_dari'],
      )!,
      namePashto: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_pashto'],
      ),
      nameEnglish: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_english'],
      ),
      defaultClimateZone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}default_climate_zone'],
      )!,
      faoNaezZone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fao_naez_zone'],
      ),
      soilAtlasZone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}soil_atlas_zone'],
      ),
      elevationBand: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}elevation_band'],
      ),
      citationKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}citation_key'],
      ),
      requiresExpertReview: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}requires_expert_review'],
      )!,
    );
  }

  @override
  $ProvincesTable createAlias(String alias) {
    return $ProvincesTable(attachedDatabase, alias);
  }
}

class ProvinceRow extends DataClass implements Insertable<ProvinceRow> {
  final int provinceId;
  final String nameDari;
  final String? namePashto;
  final String? nameEnglish;
  final String defaultClimateZone;
  final String? faoNaezZone;
  final String? soilAtlasZone;
  final String? elevationBand;
  final String? citationKey;
  final int requiresExpertReview;
  const ProvinceRow({
    required this.provinceId,
    required this.nameDari,
    this.namePashto,
    this.nameEnglish,
    required this.defaultClimateZone,
    this.faoNaezZone,
    this.soilAtlasZone,
    this.elevationBand,
    this.citationKey,
    required this.requiresExpertReview,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['province_id'] = Variable<int>(provinceId);
    map['name_dari'] = Variable<String>(nameDari);
    if (!nullToAbsent || namePashto != null) {
      map['name_pashto'] = Variable<String>(namePashto);
    }
    if (!nullToAbsent || nameEnglish != null) {
      map['name_english'] = Variable<String>(nameEnglish);
    }
    map['default_climate_zone'] = Variable<String>(defaultClimateZone);
    if (!nullToAbsent || faoNaezZone != null) {
      map['fao_naez_zone'] = Variable<String>(faoNaezZone);
    }
    if (!nullToAbsent || soilAtlasZone != null) {
      map['soil_atlas_zone'] = Variable<String>(soilAtlasZone);
    }
    if (!nullToAbsent || elevationBand != null) {
      map['elevation_band'] = Variable<String>(elevationBand);
    }
    if (!nullToAbsent || citationKey != null) {
      map['citation_key'] = Variable<String>(citationKey);
    }
    map['requires_expert_review'] = Variable<int>(requiresExpertReview);
    return map;
  }

  ProvincesCompanion toCompanion(bool nullToAbsent) {
    return ProvincesCompanion(
      provinceId: Value(provinceId),
      nameDari: Value(nameDari),
      namePashto: namePashto == null && nullToAbsent
          ? const Value.absent()
          : Value(namePashto),
      nameEnglish: nameEnglish == null && nullToAbsent
          ? const Value.absent()
          : Value(nameEnglish),
      defaultClimateZone: Value(defaultClimateZone),
      faoNaezZone: faoNaezZone == null && nullToAbsent
          ? const Value.absent()
          : Value(faoNaezZone),
      soilAtlasZone: soilAtlasZone == null && nullToAbsent
          ? const Value.absent()
          : Value(soilAtlasZone),
      elevationBand: elevationBand == null && nullToAbsent
          ? const Value.absent()
          : Value(elevationBand),
      citationKey: citationKey == null && nullToAbsent
          ? const Value.absent()
          : Value(citationKey),
      requiresExpertReview: Value(requiresExpertReview),
    );
  }

  factory ProvinceRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProvinceRow(
      provinceId: serializer.fromJson<int>(json['provinceId']),
      nameDari: serializer.fromJson<String>(json['nameDari']),
      namePashto: serializer.fromJson<String?>(json['namePashto']),
      nameEnglish: serializer.fromJson<String?>(json['nameEnglish']),
      defaultClimateZone: serializer.fromJson<String>(
        json['defaultClimateZone'],
      ),
      faoNaezZone: serializer.fromJson<String?>(json['faoNaezZone']),
      soilAtlasZone: serializer.fromJson<String?>(json['soilAtlasZone']),
      elevationBand: serializer.fromJson<String?>(json['elevationBand']),
      citationKey: serializer.fromJson<String?>(json['citationKey']),
      requiresExpertReview: serializer.fromJson<int>(
        json['requiresExpertReview'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'provinceId': serializer.toJson<int>(provinceId),
      'nameDari': serializer.toJson<String>(nameDari),
      'namePashto': serializer.toJson<String?>(namePashto),
      'nameEnglish': serializer.toJson<String?>(nameEnglish),
      'defaultClimateZone': serializer.toJson<String>(defaultClimateZone),
      'faoNaezZone': serializer.toJson<String?>(faoNaezZone),
      'soilAtlasZone': serializer.toJson<String?>(soilAtlasZone),
      'elevationBand': serializer.toJson<String?>(elevationBand),
      'citationKey': serializer.toJson<String?>(citationKey),
      'requiresExpertReview': serializer.toJson<int>(requiresExpertReview),
    };
  }

  ProvinceRow copyWith({
    int? provinceId,
    String? nameDari,
    Value<String?> namePashto = const Value.absent(),
    Value<String?> nameEnglish = const Value.absent(),
    String? defaultClimateZone,
    Value<String?> faoNaezZone = const Value.absent(),
    Value<String?> soilAtlasZone = const Value.absent(),
    Value<String?> elevationBand = const Value.absent(),
    Value<String?> citationKey = const Value.absent(),
    int? requiresExpertReview,
  }) => ProvinceRow(
    provinceId: provinceId ?? this.provinceId,
    nameDari: nameDari ?? this.nameDari,
    namePashto: namePashto.present ? namePashto.value : this.namePashto,
    nameEnglish: nameEnglish.present ? nameEnglish.value : this.nameEnglish,
    defaultClimateZone: defaultClimateZone ?? this.defaultClimateZone,
    faoNaezZone: faoNaezZone.present ? faoNaezZone.value : this.faoNaezZone,
    soilAtlasZone: soilAtlasZone.present
        ? soilAtlasZone.value
        : this.soilAtlasZone,
    elevationBand: elevationBand.present
        ? elevationBand.value
        : this.elevationBand,
    citationKey: citationKey.present ? citationKey.value : this.citationKey,
    requiresExpertReview: requiresExpertReview ?? this.requiresExpertReview,
  );
  ProvinceRow copyWithCompanion(ProvincesCompanion data) {
    return ProvinceRow(
      provinceId: data.provinceId.present
          ? data.provinceId.value
          : this.provinceId,
      nameDari: data.nameDari.present ? data.nameDari.value : this.nameDari,
      namePashto: data.namePashto.present
          ? data.namePashto.value
          : this.namePashto,
      nameEnglish: data.nameEnglish.present
          ? data.nameEnglish.value
          : this.nameEnglish,
      defaultClimateZone: data.defaultClimateZone.present
          ? data.defaultClimateZone.value
          : this.defaultClimateZone,
      faoNaezZone: data.faoNaezZone.present
          ? data.faoNaezZone.value
          : this.faoNaezZone,
      soilAtlasZone: data.soilAtlasZone.present
          ? data.soilAtlasZone.value
          : this.soilAtlasZone,
      elevationBand: data.elevationBand.present
          ? data.elevationBand.value
          : this.elevationBand,
      citationKey: data.citationKey.present
          ? data.citationKey.value
          : this.citationKey,
      requiresExpertReview: data.requiresExpertReview.present
          ? data.requiresExpertReview.value
          : this.requiresExpertReview,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProvinceRow(')
          ..write('provinceId: $provinceId, ')
          ..write('nameDari: $nameDari, ')
          ..write('namePashto: $namePashto, ')
          ..write('nameEnglish: $nameEnglish, ')
          ..write('defaultClimateZone: $defaultClimateZone, ')
          ..write('faoNaezZone: $faoNaezZone, ')
          ..write('soilAtlasZone: $soilAtlasZone, ')
          ..write('elevationBand: $elevationBand, ')
          ..write('citationKey: $citationKey, ')
          ..write('requiresExpertReview: $requiresExpertReview')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    provinceId,
    nameDari,
    namePashto,
    nameEnglish,
    defaultClimateZone,
    faoNaezZone,
    soilAtlasZone,
    elevationBand,
    citationKey,
    requiresExpertReview,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProvinceRow &&
          other.provinceId == this.provinceId &&
          other.nameDari == this.nameDari &&
          other.namePashto == this.namePashto &&
          other.nameEnglish == this.nameEnglish &&
          other.defaultClimateZone == this.defaultClimateZone &&
          other.faoNaezZone == this.faoNaezZone &&
          other.soilAtlasZone == this.soilAtlasZone &&
          other.elevationBand == this.elevationBand &&
          other.citationKey == this.citationKey &&
          other.requiresExpertReview == this.requiresExpertReview);
}

class ProvincesCompanion extends UpdateCompanion<ProvinceRow> {
  final Value<int> provinceId;
  final Value<String> nameDari;
  final Value<String?> namePashto;
  final Value<String?> nameEnglish;
  final Value<String> defaultClimateZone;
  final Value<String?> faoNaezZone;
  final Value<String?> soilAtlasZone;
  final Value<String?> elevationBand;
  final Value<String?> citationKey;
  final Value<int> requiresExpertReview;
  const ProvincesCompanion({
    this.provinceId = const Value.absent(),
    this.nameDari = const Value.absent(),
    this.namePashto = const Value.absent(),
    this.nameEnglish = const Value.absent(),
    this.defaultClimateZone = const Value.absent(),
    this.faoNaezZone = const Value.absent(),
    this.soilAtlasZone = const Value.absent(),
    this.elevationBand = const Value.absent(),
    this.citationKey = const Value.absent(),
    this.requiresExpertReview = const Value.absent(),
  });
  ProvincesCompanion.insert({
    this.provinceId = const Value.absent(),
    required String nameDari,
    this.namePashto = const Value.absent(),
    this.nameEnglish = const Value.absent(),
    required String defaultClimateZone,
    this.faoNaezZone = const Value.absent(),
    this.soilAtlasZone = const Value.absent(),
    this.elevationBand = const Value.absent(),
    this.citationKey = const Value.absent(),
    this.requiresExpertReview = const Value.absent(),
  }) : nameDari = Value(nameDari),
       defaultClimateZone = Value(defaultClimateZone);
  static Insertable<ProvinceRow> custom({
    Expression<int>? provinceId,
    Expression<String>? nameDari,
    Expression<String>? namePashto,
    Expression<String>? nameEnglish,
    Expression<String>? defaultClimateZone,
    Expression<String>? faoNaezZone,
    Expression<String>? soilAtlasZone,
    Expression<String>? elevationBand,
    Expression<String>? citationKey,
    Expression<int>? requiresExpertReview,
  }) {
    return RawValuesInsertable({
      if (provinceId != null) 'province_id': provinceId,
      if (nameDari != null) 'name_dari': nameDari,
      if (namePashto != null) 'name_pashto': namePashto,
      if (nameEnglish != null) 'name_english': nameEnglish,
      if (defaultClimateZone != null)
        'default_climate_zone': defaultClimateZone,
      if (faoNaezZone != null) 'fao_naez_zone': faoNaezZone,
      if (soilAtlasZone != null) 'soil_atlas_zone': soilAtlasZone,
      if (elevationBand != null) 'elevation_band': elevationBand,
      if (citationKey != null) 'citation_key': citationKey,
      if (requiresExpertReview != null)
        'requires_expert_review': requiresExpertReview,
    });
  }

  ProvincesCompanion copyWith({
    Value<int>? provinceId,
    Value<String>? nameDari,
    Value<String?>? namePashto,
    Value<String?>? nameEnglish,
    Value<String>? defaultClimateZone,
    Value<String?>? faoNaezZone,
    Value<String?>? soilAtlasZone,
    Value<String?>? elevationBand,
    Value<String?>? citationKey,
    Value<int>? requiresExpertReview,
  }) {
    return ProvincesCompanion(
      provinceId: provinceId ?? this.provinceId,
      nameDari: nameDari ?? this.nameDari,
      namePashto: namePashto ?? this.namePashto,
      nameEnglish: nameEnglish ?? this.nameEnglish,
      defaultClimateZone: defaultClimateZone ?? this.defaultClimateZone,
      faoNaezZone: faoNaezZone ?? this.faoNaezZone,
      soilAtlasZone: soilAtlasZone ?? this.soilAtlasZone,
      elevationBand: elevationBand ?? this.elevationBand,
      citationKey: citationKey ?? this.citationKey,
      requiresExpertReview: requiresExpertReview ?? this.requiresExpertReview,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (provinceId.present) {
      map['province_id'] = Variable<int>(provinceId.value);
    }
    if (nameDari.present) {
      map['name_dari'] = Variable<String>(nameDari.value);
    }
    if (namePashto.present) {
      map['name_pashto'] = Variable<String>(namePashto.value);
    }
    if (nameEnglish.present) {
      map['name_english'] = Variable<String>(nameEnglish.value);
    }
    if (defaultClimateZone.present) {
      map['default_climate_zone'] = Variable<String>(defaultClimateZone.value);
    }
    if (faoNaezZone.present) {
      map['fao_naez_zone'] = Variable<String>(faoNaezZone.value);
    }
    if (soilAtlasZone.present) {
      map['soil_atlas_zone'] = Variable<String>(soilAtlasZone.value);
    }
    if (elevationBand.present) {
      map['elevation_band'] = Variable<String>(elevationBand.value);
    }
    if (citationKey.present) {
      map['citation_key'] = Variable<String>(citationKey.value);
    }
    if (requiresExpertReview.present) {
      map['requires_expert_review'] = Variable<int>(requiresExpertReview.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProvincesCompanion(')
          ..write('provinceId: $provinceId, ')
          ..write('nameDari: $nameDari, ')
          ..write('namePashto: $namePashto, ')
          ..write('nameEnglish: $nameEnglish, ')
          ..write('defaultClimateZone: $defaultClimateZone, ')
          ..write('faoNaezZone: $faoNaezZone, ')
          ..write('soilAtlasZone: $soilAtlasZone, ')
          ..write('elevationBand: $elevationBand, ')
          ..write('citationKey: $citationKey, ')
          ..write('requiresExpertReview: $requiresExpertReview')
          ..write(')'))
        .toString();
  }
}

class $AgronomicGuidelinesTable extends AgronomicGuidelines
    with TableInfo<$AgronomicGuidelinesTable, AgronomicGuidelineRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AgronomicGuidelinesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cropIdMeta = const VerificationMeta('cropId');
  @override
  late final GeneratedColumn<int> cropId = GeneratedColumn<int>(
    'crop_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES crops (crop_id)',
    ),
  );
  static const VerificationMeta _sowDateColdRawMeta = const VerificationMeta(
    'sowDateColdRaw',
  );
  @override
  late final GeneratedColumn<String> sowDateColdRaw = GeneratedColumn<String>(
    'sow_date_cold_raw',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sowDateWarmRawMeta = const VerificationMeta(
    'sowDateWarmRaw',
  );
  @override
  late final GeneratedColumn<String> sowDateWarmRaw = GeneratedColumn<String>(
    'sow_date_warm_raw',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _seedDrillKgMinMeta = const VerificationMeta(
    'seedDrillKgMin',
  );
  @override
  late final GeneratedColumn<double> seedDrillKgMin = GeneratedColumn<double>(
    'seed_drill_kg_min',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _seedDrillKgMaxMeta = const VerificationMeta(
    'seedDrillKgMax',
  );
  @override
  late final GeneratedColumn<double> seedDrillKgMax = GeneratedColumn<double>(
    'seed_drill_kg_max',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _seedBroadcastKgMinMeta =
      const VerificationMeta('seedBroadcastKgMin');
  @override
  late final GeneratedColumn<double> seedBroadcastKgMin =
      GeneratedColumn<double>(
        'seed_broadcast_kg_min',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _seedBroadcastKgMaxMeta =
      const VerificationMeta('seedBroadcastKgMax');
  @override
  late final GeneratedColumn<double> seedBroadcastKgMax =
      GeneratedColumn<double>(
        'seed_broadcast_kg_max',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _ureaKgPerJeribMeta = const VerificationMeta(
    'ureaKgPerJerib',
  );
  @override
  late final GeneratedColumn<double> ureaKgPerJerib = GeneratedColumn<double>(
    'urea_kg_per_jerib',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dapKgPerJeribMeta = const VerificationMeta(
    'dapKgPerJerib',
  );
  @override
  late final GeneratedColumn<double> dapKgPerJerib = GeneratedColumn<double>(
    'dap_kg_per_jerib',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _organicTonsPerJeribMeta =
      const VerificationMeta('organicTonsPerJerib');
  @override
  late final GeneratedColumn<double> organicTonsPerJerib =
      GeneratedColumn<double>(
        'organic_tons_per_jerib',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _remarksMeta = const VerificationMeta(
    'remarks',
  );
  @override
  late final GeneratedColumn<String> remarks = GeneratedColumn<String>(
    'remarks',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _citationKeyMeta = const VerificationMeta(
    'citationKey',
  );
  @override
  late final GeneratedColumn<String> citationKey = GeneratedColumn<String>(
    'citation_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('mail_agronomic_1403'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    cropId,
    sowDateColdRaw,
    sowDateWarmRaw,
    seedDrillKgMin,
    seedDrillKgMax,
    seedBroadcastKgMin,
    seedBroadcastKgMax,
    ureaKgPerJerib,
    dapKgPerJerib,
    organicTonsPerJerib,
    remarks,
    citationKey,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'agronomic_guidelines';
  @override
  VerificationContext validateIntegrity(
    Insertable<AgronomicGuidelineRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('crop_id')) {
      context.handle(
        _cropIdMeta,
        cropId.isAcceptableOrUnknown(data['crop_id']!, _cropIdMeta),
      );
    } else if (isInserting) {
      context.missing(_cropIdMeta);
    }
    if (data.containsKey('sow_date_cold_raw')) {
      context.handle(
        _sowDateColdRawMeta,
        sowDateColdRaw.isAcceptableOrUnknown(
          data['sow_date_cold_raw']!,
          _sowDateColdRawMeta,
        ),
      );
    }
    if (data.containsKey('sow_date_warm_raw')) {
      context.handle(
        _sowDateWarmRawMeta,
        sowDateWarmRaw.isAcceptableOrUnknown(
          data['sow_date_warm_raw']!,
          _sowDateWarmRawMeta,
        ),
      );
    }
    if (data.containsKey('seed_drill_kg_min')) {
      context.handle(
        _seedDrillKgMinMeta,
        seedDrillKgMin.isAcceptableOrUnknown(
          data['seed_drill_kg_min']!,
          _seedDrillKgMinMeta,
        ),
      );
    }
    if (data.containsKey('seed_drill_kg_max')) {
      context.handle(
        _seedDrillKgMaxMeta,
        seedDrillKgMax.isAcceptableOrUnknown(
          data['seed_drill_kg_max']!,
          _seedDrillKgMaxMeta,
        ),
      );
    }
    if (data.containsKey('seed_broadcast_kg_min')) {
      context.handle(
        _seedBroadcastKgMinMeta,
        seedBroadcastKgMin.isAcceptableOrUnknown(
          data['seed_broadcast_kg_min']!,
          _seedBroadcastKgMinMeta,
        ),
      );
    }
    if (data.containsKey('seed_broadcast_kg_max')) {
      context.handle(
        _seedBroadcastKgMaxMeta,
        seedBroadcastKgMax.isAcceptableOrUnknown(
          data['seed_broadcast_kg_max']!,
          _seedBroadcastKgMaxMeta,
        ),
      );
    }
    if (data.containsKey('urea_kg_per_jerib')) {
      context.handle(
        _ureaKgPerJeribMeta,
        ureaKgPerJerib.isAcceptableOrUnknown(
          data['urea_kg_per_jerib']!,
          _ureaKgPerJeribMeta,
        ),
      );
    }
    if (data.containsKey('dap_kg_per_jerib')) {
      context.handle(
        _dapKgPerJeribMeta,
        dapKgPerJerib.isAcceptableOrUnknown(
          data['dap_kg_per_jerib']!,
          _dapKgPerJeribMeta,
        ),
      );
    }
    if (data.containsKey('organic_tons_per_jerib')) {
      context.handle(
        _organicTonsPerJeribMeta,
        organicTonsPerJerib.isAcceptableOrUnknown(
          data['organic_tons_per_jerib']!,
          _organicTonsPerJeribMeta,
        ),
      );
    }
    if (data.containsKey('remarks')) {
      context.handle(
        _remarksMeta,
        remarks.isAcceptableOrUnknown(data['remarks']!, _remarksMeta),
      );
    }
    if (data.containsKey('citation_key')) {
      context.handle(
        _citationKeyMeta,
        citationKey.isAcceptableOrUnknown(
          data['citation_key']!,
          _citationKeyMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AgronomicGuidelineRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AgronomicGuidelineRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      cropId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}crop_id'],
      )!,
      sowDateColdRaw: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sow_date_cold_raw'],
      ),
      sowDateWarmRaw: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sow_date_warm_raw'],
      ),
      seedDrillKgMin: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}seed_drill_kg_min'],
      ),
      seedDrillKgMax: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}seed_drill_kg_max'],
      ),
      seedBroadcastKgMin: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}seed_broadcast_kg_min'],
      ),
      seedBroadcastKgMax: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}seed_broadcast_kg_max'],
      ),
      ureaKgPerJerib: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}urea_kg_per_jerib'],
      ),
      dapKgPerJerib: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}dap_kg_per_jerib'],
      ),
      organicTonsPerJerib: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}organic_tons_per_jerib'],
      ),
      remarks: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}remarks'],
      ),
      citationKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}citation_key'],
      )!,
    );
  }

  @override
  $AgronomicGuidelinesTable createAlias(String alias) {
    return $AgronomicGuidelinesTable(attachedDatabase, alias);
  }
}

class AgronomicGuidelineRow extends DataClass
    implements Insertable<AgronomicGuidelineRow> {
  final int id;
  final int cropId;
  final String? sowDateColdRaw;
  final String? sowDateWarmRaw;
  final double? seedDrillKgMin;
  final double? seedDrillKgMax;
  final double? seedBroadcastKgMin;
  final double? seedBroadcastKgMax;
  final double? ureaKgPerJerib;
  final double? dapKgPerJerib;
  final double? organicTonsPerJerib;
  final String? remarks;
  final String citationKey;
  const AgronomicGuidelineRow({
    required this.id,
    required this.cropId,
    this.sowDateColdRaw,
    this.sowDateWarmRaw,
    this.seedDrillKgMin,
    this.seedDrillKgMax,
    this.seedBroadcastKgMin,
    this.seedBroadcastKgMax,
    this.ureaKgPerJerib,
    this.dapKgPerJerib,
    this.organicTonsPerJerib,
    this.remarks,
    required this.citationKey,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['crop_id'] = Variable<int>(cropId);
    if (!nullToAbsent || sowDateColdRaw != null) {
      map['sow_date_cold_raw'] = Variable<String>(sowDateColdRaw);
    }
    if (!nullToAbsent || sowDateWarmRaw != null) {
      map['sow_date_warm_raw'] = Variable<String>(sowDateWarmRaw);
    }
    if (!nullToAbsent || seedDrillKgMin != null) {
      map['seed_drill_kg_min'] = Variable<double>(seedDrillKgMin);
    }
    if (!nullToAbsent || seedDrillKgMax != null) {
      map['seed_drill_kg_max'] = Variable<double>(seedDrillKgMax);
    }
    if (!nullToAbsent || seedBroadcastKgMin != null) {
      map['seed_broadcast_kg_min'] = Variable<double>(seedBroadcastKgMin);
    }
    if (!nullToAbsent || seedBroadcastKgMax != null) {
      map['seed_broadcast_kg_max'] = Variable<double>(seedBroadcastKgMax);
    }
    if (!nullToAbsent || ureaKgPerJerib != null) {
      map['urea_kg_per_jerib'] = Variable<double>(ureaKgPerJerib);
    }
    if (!nullToAbsent || dapKgPerJerib != null) {
      map['dap_kg_per_jerib'] = Variable<double>(dapKgPerJerib);
    }
    if (!nullToAbsent || organicTonsPerJerib != null) {
      map['organic_tons_per_jerib'] = Variable<double>(organicTonsPerJerib);
    }
    if (!nullToAbsent || remarks != null) {
      map['remarks'] = Variable<String>(remarks);
    }
    map['citation_key'] = Variable<String>(citationKey);
    return map;
  }

  AgronomicGuidelinesCompanion toCompanion(bool nullToAbsent) {
    return AgronomicGuidelinesCompanion(
      id: Value(id),
      cropId: Value(cropId),
      sowDateColdRaw: sowDateColdRaw == null && nullToAbsent
          ? const Value.absent()
          : Value(sowDateColdRaw),
      sowDateWarmRaw: sowDateWarmRaw == null && nullToAbsent
          ? const Value.absent()
          : Value(sowDateWarmRaw),
      seedDrillKgMin: seedDrillKgMin == null && nullToAbsent
          ? const Value.absent()
          : Value(seedDrillKgMin),
      seedDrillKgMax: seedDrillKgMax == null && nullToAbsent
          ? const Value.absent()
          : Value(seedDrillKgMax),
      seedBroadcastKgMin: seedBroadcastKgMin == null && nullToAbsent
          ? const Value.absent()
          : Value(seedBroadcastKgMin),
      seedBroadcastKgMax: seedBroadcastKgMax == null && nullToAbsent
          ? const Value.absent()
          : Value(seedBroadcastKgMax),
      ureaKgPerJerib: ureaKgPerJerib == null && nullToAbsent
          ? const Value.absent()
          : Value(ureaKgPerJerib),
      dapKgPerJerib: dapKgPerJerib == null && nullToAbsent
          ? const Value.absent()
          : Value(dapKgPerJerib),
      organicTonsPerJerib: organicTonsPerJerib == null && nullToAbsent
          ? const Value.absent()
          : Value(organicTonsPerJerib),
      remarks: remarks == null && nullToAbsent
          ? const Value.absent()
          : Value(remarks),
      citationKey: Value(citationKey),
    );
  }

  factory AgronomicGuidelineRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AgronomicGuidelineRow(
      id: serializer.fromJson<int>(json['id']),
      cropId: serializer.fromJson<int>(json['cropId']),
      sowDateColdRaw: serializer.fromJson<String?>(json['sowDateColdRaw']),
      sowDateWarmRaw: serializer.fromJson<String?>(json['sowDateWarmRaw']),
      seedDrillKgMin: serializer.fromJson<double?>(json['seedDrillKgMin']),
      seedDrillKgMax: serializer.fromJson<double?>(json['seedDrillKgMax']),
      seedBroadcastKgMin: serializer.fromJson<double?>(
        json['seedBroadcastKgMin'],
      ),
      seedBroadcastKgMax: serializer.fromJson<double?>(
        json['seedBroadcastKgMax'],
      ),
      ureaKgPerJerib: serializer.fromJson<double?>(json['ureaKgPerJerib']),
      dapKgPerJerib: serializer.fromJson<double?>(json['dapKgPerJerib']),
      organicTonsPerJerib: serializer.fromJson<double?>(
        json['organicTonsPerJerib'],
      ),
      remarks: serializer.fromJson<String?>(json['remarks']),
      citationKey: serializer.fromJson<String>(json['citationKey']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'cropId': serializer.toJson<int>(cropId),
      'sowDateColdRaw': serializer.toJson<String?>(sowDateColdRaw),
      'sowDateWarmRaw': serializer.toJson<String?>(sowDateWarmRaw),
      'seedDrillKgMin': serializer.toJson<double?>(seedDrillKgMin),
      'seedDrillKgMax': serializer.toJson<double?>(seedDrillKgMax),
      'seedBroadcastKgMin': serializer.toJson<double?>(seedBroadcastKgMin),
      'seedBroadcastKgMax': serializer.toJson<double?>(seedBroadcastKgMax),
      'ureaKgPerJerib': serializer.toJson<double?>(ureaKgPerJerib),
      'dapKgPerJerib': serializer.toJson<double?>(dapKgPerJerib),
      'organicTonsPerJerib': serializer.toJson<double?>(organicTonsPerJerib),
      'remarks': serializer.toJson<String?>(remarks),
      'citationKey': serializer.toJson<String>(citationKey),
    };
  }

  AgronomicGuidelineRow copyWith({
    int? id,
    int? cropId,
    Value<String?> sowDateColdRaw = const Value.absent(),
    Value<String?> sowDateWarmRaw = const Value.absent(),
    Value<double?> seedDrillKgMin = const Value.absent(),
    Value<double?> seedDrillKgMax = const Value.absent(),
    Value<double?> seedBroadcastKgMin = const Value.absent(),
    Value<double?> seedBroadcastKgMax = const Value.absent(),
    Value<double?> ureaKgPerJerib = const Value.absent(),
    Value<double?> dapKgPerJerib = const Value.absent(),
    Value<double?> organicTonsPerJerib = const Value.absent(),
    Value<String?> remarks = const Value.absent(),
    String? citationKey,
  }) => AgronomicGuidelineRow(
    id: id ?? this.id,
    cropId: cropId ?? this.cropId,
    sowDateColdRaw: sowDateColdRaw.present
        ? sowDateColdRaw.value
        : this.sowDateColdRaw,
    sowDateWarmRaw: sowDateWarmRaw.present
        ? sowDateWarmRaw.value
        : this.sowDateWarmRaw,
    seedDrillKgMin: seedDrillKgMin.present
        ? seedDrillKgMin.value
        : this.seedDrillKgMin,
    seedDrillKgMax: seedDrillKgMax.present
        ? seedDrillKgMax.value
        : this.seedDrillKgMax,
    seedBroadcastKgMin: seedBroadcastKgMin.present
        ? seedBroadcastKgMin.value
        : this.seedBroadcastKgMin,
    seedBroadcastKgMax: seedBroadcastKgMax.present
        ? seedBroadcastKgMax.value
        : this.seedBroadcastKgMax,
    ureaKgPerJerib: ureaKgPerJerib.present
        ? ureaKgPerJerib.value
        : this.ureaKgPerJerib,
    dapKgPerJerib: dapKgPerJerib.present
        ? dapKgPerJerib.value
        : this.dapKgPerJerib,
    organicTonsPerJerib: organicTonsPerJerib.present
        ? organicTonsPerJerib.value
        : this.organicTonsPerJerib,
    remarks: remarks.present ? remarks.value : this.remarks,
    citationKey: citationKey ?? this.citationKey,
  );
  AgronomicGuidelineRow copyWithCompanion(AgronomicGuidelinesCompanion data) {
    return AgronomicGuidelineRow(
      id: data.id.present ? data.id.value : this.id,
      cropId: data.cropId.present ? data.cropId.value : this.cropId,
      sowDateColdRaw: data.sowDateColdRaw.present
          ? data.sowDateColdRaw.value
          : this.sowDateColdRaw,
      sowDateWarmRaw: data.sowDateWarmRaw.present
          ? data.sowDateWarmRaw.value
          : this.sowDateWarmRaw,
      seedDrillKgMin: data.seedDrillKgMin.present
          ? data.seedDrillKgMin.value
          : this.seedDrillKgMin,
      seedDrillKgMax: data.seedDrillKgMax.present
          ? data.seedDrillKgMax.value
          : this.seedDrillKgMax,
      seedBroadcastKgMin: data.seedBroadcastKgMin.present
          ? data.seedBroadcastKgMin.value
          : this.seedBroadcastKgMin,
      seedBroadcastKgMax: data.seedBroadcastKgMax.present
          ? data.seedBroadcastKgMax.value
          : this.seedBroadcastKgMax,
      ureaKgPerJerib: data.ureaKgPerJerib.present
          ? data.ureaKgPerJerib.value
          : this.ureaKgPerJerib,
      dapKgPerJerib: data.dapKgPerJerib.present
          ? data.dapKgPerJerib.value
          : this.dapKgPerJerib,
      organicTonsPerJerib: data.organicTonsPerJerib.present
          ? data.organicTonsPerJerib.value
          : this.organicTonsPerJerib,
      remarks: data.remarks.present ? data.remarks.value : this.remarks,
      citationKey: data.citationKey.present
          ? data.citationKey.value
          : this.citationKey,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AgronomicGuidelineRow(')
          ..write('id: $id, ')
          ..write('cropId: $cropId, ')
          ..write('sowDateColdRaw: $sowDateColdRaw, ')
          ..write('sowDateWarmRaw: $sowDateWarmRaw, ')
          ..write('seedDrillKgMin: $seedDrillKgMin, ')
          ..write('seedDrillKgMax: $seedDrillKgMax, ')
          ..write('seedBroadcastKgMin: $seedBroadcastKgMin, ')
          ..write('seedBroadcastKgMax: $seedBroadcastKgMax, ')
          ..write('ureaKgPerJerib: $ureaKgPerJerib, ')
          ..write('dapKgPerJerib: $dapKgPerJerib, ')
          ..write('organicTonsPerJerib: $organicTonsPerJerib, ')
          ..write('remarks: $remarks, ')
          ..write('citationKey: $citationKey')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    cropId,
    sowDateColdRaw,
    sowDateWarmRaw,
    seedDrillKgMin,
    seedDrillKgMax,
    seedBroadcastKgMin,
    seedBroadcastKgMax,
    ureaKgPerJerib,
    dapKgPerJerib,
    organicTonsPerJerib,
    remarks,
    citationKey,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AgronomicGuidelineRow &&
          other.id == this.id &&
          other.cropId == this.cropId &&
          other.sowDateColdRaw == this.sowDateColdRaw &&
          other.sowDateWarmRaw == this.sowDateWarmRaw &&
          other.seedDrillKgMin == this.seedDrillKgMin &&
          other.seedDrillKgMax == this.seedDrillKgMax &&
          other.seedBroadcastKgMin == this.seedBroadcastKgMin &&
          other.seedBroadcastKgMax == this.seedBroadcastKgMax &&
          other.ureaKgPerJerib == this.ureaKgPerJerib &&
          other.dapKgPerJerib == this.dapKgPerJerib &&
          other.organicTonsPerJerib == this.organicTonsPerJerib &&
          other.remarks == this.remarks &&
          other.citationKey == this.citationKey);
}

class AgronomicGuidelinesCompanion
    extends UpdateCompanion<AgronomicGuidelineRow> {
  final Value<int> id;
  final Value<int> cropId;
  final Value<String?> sowDateColdRaw;
  final Value<String?> sowDateWarmRaw;
  final Value<double?> seedDrillKgMin;
  final Value<double?> seedDrillKgMax;
  final Value<double?> seedBroadcastKgMin;
  final Value<double?> seedBroadcastKgMax;
  final Value<double?> ureaKgPerJerib;
  final Value<double?> dapKgPerJerib;
  final Value<double?> organicTonsPerJerib;
  final Value<String?> remarks;
  final Value<String> citationKey;
  const AgronomicGuidelinesCompanion({
    this.id = const Value.absent(),
    this.cropId = const Value.absent(),
    this.sowDateColdRaw = const Value.absent(),
    this.sowDateWarmRaw = const Value.absent(),
    this.seedDrillKgMin = const Value.absent(),
    this.seedDrillKgMax = const Value.absent(),
    this.seedBroadcastKgMin = const Value.absent(),
    this.seedBroadcastKgMax = const Value.absent(),
    this.ureaKgPerJerib = const Value.absent(),
    this.dapKgPerJerib = const Value.absent(),
    this.organicTonsPerJerib = const Value.absent(),
    this.remarks = const Value.absent(),
    this.citationKey = const Value.absent(),
  });
  AgronomicGuidelinesCompanion.insert({
    this.id = const Value.absent(),
    required int cropId,
    this.sowDateColdRaw = const Value.absent(),
    this.sowDateWarmRaw = const Value.absent(),
    this.seedDrillKgMin = const Value.absent(),
    this.seedDrillKgMax = const Value.absent(),
    this.seedBroadcastKgMin = const Value.absent(),
    this.seedBroadcastKgMax = const Value.absent(),
    this.ureaKgPerJerib = const Value.absent(),
    this.dapKgPerJerib = const Value.absent(),
    this.organicTonsPerJerib = const Value.absent(),
    this.remarks = const Value.absent(),
    this.citationKey = const Value.absent(),
  }) : cropId = Value(cropId);
  static Insertable<AgronomicGuidelineRow> custom({
    Expression<int>? id,
    Expression<int>? cropId,
    Expression<String>? sowDateColdRaw,
    Expression<String>? sowDateWarmRaw,
    Expression<double>? seedDrillKgMin,
    Expression<double>? seedDrillKgMax,
    Expression<double>? seedBroadcastKgMin,
    Expression<double>? seedBroadcastKgMax,
    Expression<double>? ureaKgPerJerib,
    Expression<double>? dapKgPerJerib,
    Expression<double>? organicTonsPerJerib,
    Expression<String>? remarks,
    Expression<String>? citationKey,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (cropId != null) 'crop_id': cropId,
      if (sowDateColdRaw != null) 'sow_date_cold_raw': sowDateColdRaw,
      if (sowDateWarmRaw != null) 'sow_date_warm_raw': sowDateWarmRaw,
      if (seedDrillKgMin != null) 'seed_drill_kg_min': seedDrillKgMin,
      if (seedDrillKgMax != null) 'seed_drill_kg_max': seedDrillKgMax,
      if (seedBroadcastKgMin != null)
        'seed_broadcast_kg_min': seedBroadcastKgMin,
      if (seedBroadcastKgMax != null)
        'seed_broadcast_kg_max': seedBroadcastKgMax,
      if (ureaKgPerJerib != null) 'urea_kg_per_jerib': ureaKgPerJerib,
      if (dapKgPerJerib != null) 'dap_kg_per_jerib': dapKgPerJerib,
      if (organicTonsPerJerib != null)
        'organic_tons_per_jerib': organicTonsPerJerib,
      if (remarks != null) 'remarks': remarks,
      if (citationKey != null) 'citation_key': citationKey,
    });
  }

  AgronomicGuidelinesCompanion copyWith({
    Value<int>? id,
    Value<int>? cropId,
    Value<String?>? sowDateColdRaw,
    Value<String?>? sowDateWarmRaw,
    Value<double?>? seedDrillKgMin,
    Value<double?>? seedDrillKgMax,
    Value<double?>? seedBroadcastKgMin,
    Value<double?>? seedBroadcastKgMax,
    Value<double?>? ureaKgPerJerib,
    Value<double?>? dapKgPerJerib,
    Value<double?>? organicTonsPerJerib,
    Value<String?>? remarks,
    Value<String>? citationKey,
  }) {
    return AgronomicGuidelinesCompanion(
      id: id ?? this.id,
      cropId: cropId ?? this.cropId,
      sowDateColdRaw: sowDateColdRaw ?? this.sowDateColdRaw,
      sowDateWarmRaw: sowDateWarmRaw ?? this.sowDateWarmRaw,
      seedDrillKgMin: seedDrillKgMin ?? this.seedDrillKgMin,
      seedDrillKgMax: seedDrillKgMax ?? this.seedDrillKgMax,
      seedBroadcastKgMin: seedBroadcastKgMin ?? this.seedBroadcastKgMin,
      seedBroadcastKgMax: seedBroadcastKgMax ?? this.seedBroadcastKgMax,
      ureaKgPerJerib: ureaKgPerJerib ?? this.ureaKgPerJerib,
      dapKgPerJerib: dapKgPerJerib ?? this.dapKgPerJerib,
      organicTonsPerJerib: organicTonsPerJerib ?? this.organicTonsPerJerib,
      remarks: remarks ?? this.remarks,
      citationKey: citationKey ?? this.citationKey,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (cropId.present) {
      map['crop_id'] = Variable<int>(cropId.value);
    }
    if (sowDateColdRaw.present) {
      map['sow_date_cold_raw'] = Variable<String>(sowDateColdRaw.value);
    }
    if (sowDateWarmRaw.present) {
      map['sow_date_warm_raw'] = Variable<String>(sowDateWarmRaw.value);
    }
    if (seedDrillKgMin.present) {
      map['seed_drill_kg_min'] = Variable<double>(seedDrillKgMin.value);
    }
    if (seedDrillKgMax.present) {
      map['seed_drill_kg_max'] = Variable<double>(seedDrillKgMax.value);
    }
    if (seedBroadcastKgMin.present) {
      map['seed_broadcast_kg_min'] = Variable<double>(seedBroadcastKgMin.value);
    }
    if (seedBroadcastKgMax.present) {
      map['seed_broadcast_kg_max'] = Variable<double>(seedBroadcastKgMax.value);
    }
    if (ureaKgPerJerib.present) {
      map['urea_kg_per_jerib'] = Variable<double>(ureaKgPerJerib.value);
    }
    if (dapKgPerJerib.present) {
      map['dap_kg_per_jerib'] = Variable<double>(dapKgPerJerib.value);
    }
    if (organicTonsPerJerib.present) {
      map['organic_tons_per_jerib'] = Variable<double>(
        organicTonsPerJerib.value,
      );
    }
    if (remarks.present) {
      map['remarks'] = Variable<String>(remarks.value);
    }
    if (citationKey.present) {
      map['citation_key'] = Variable<String>(citationKey.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AgronomicGuidelinesCompanion(')
          ..write('id: $id, ')
          ..write('cropId: $cropId, ')
          ..write('sowDateColdRaw: $sowDateColdRaw, ')
          ..write('sowDateWarmRaw: $sowDateWarmRaw, ')
          ..write('seedDrillKgMin: $seedDrillKgMin, ')
          ..write('seedDrillKgMax: $seedDrillKgMax, ')
          ..write('seedBroadcastKgMin: $seedBroadcastKgMin, ')
          ..write('seedBroadcastKgMax: $seedBroadcastKgMax, ')
          ..write('ureaKgPerJerib: $ureaKgPerJerib, ')
          ..write('dapKgPerJerib: $dapKgPerJerib, ')
          ..write('organicTonsPerJerib: $organicTonsPerJerib, ')
          ..write('remarks: $remarks, ')
          ..write('citationKey: $citationKey')
          ..write(')'))
        .toString();
  }
}

class $CropCalendarTable extends CropCalendar
    with TableInfo<$CropCalendarTable, CropCalendarRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CropCalendarTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cropIdMeta = const VerificationMeta('cropId');
  @override
  late final GeneratedColumn<int> cropId = GeneratedColumn<int>(
    'crop_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES crops (crop_id)',
    ),
  );
  static const VerificationMeta _sowStartWeekMeta = const VerificationMeta(
    'sowStartWeek',
  );
  @override
  late final GeneratedColumn<int> sowStartWeek = GeneratedColumn<int>(
    'sow_start_week',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sowStartMonthMeta = const VerificationMeta(
    'sowStartMonth',
  );
  @override
  late final GeneratedColumn<int> sowStartMonth = GeneratedColumn<int>(
    'sow_start_month',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sowEndWeekMeta = const VerificationMeta(
    'sowEndWeek',
  );
  @override
  late final GeneratedColumn<int> sowEndWeek = GeneratedColumn<int>(
    'sow_end_week',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sowEndMonthMeta = const VerificationMeta(
    'sowEndMonth',
  );
  @override
  late final GeneratedColumn<int> sowEndMonth = GeneratedColumn<int>(
    'sow_end_month',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _harvestStartWeekMeta = const VerificationMeta(
    'harvestStartWeek',
  );
  @override
  late final GeneratedColumn<int> harvestStartWeek = GeneratedColumn<int>(
    'harvest_start_week',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _harvestStartMonthMeta = const VerificationMeta(
    'harvestStartMonth',
  );
  @override
  late final GeneratedColumn<int> harvestStartMonth = GeneratedColumn<int>(
    'harvest_start_month',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _harvestEndWeekMeta = const VerificationMeta(
    'harvestEndWeek',
  );
  @override
  late final GeneratedColumn<int> harvestEndWeek = GeneratedColumn<int>(
    'harvest_end_week',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _harvestEndMonthMeta = const VerificationMeta(
    'harvestEndMonth',
  );
  @override
  late final GeneratedColumn<int> harvestEndMonth = GeneratedColumn<int>(
    'harvest_end_month',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _hasCompleteDataMeta = const VerificationMeta(
    'hasCompleteData',
  );
  @override
  late final GeneratedColumn<int> hasCompleteData = GeneratedColumn<int>(
    'has_complete_data',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _citationKeyMeta = const VerificationMeta(
    'citationKey',
  );
  @override
  late final GeneratedColumn<String> citationKey = GeneratedColumn<String>(
    'citation_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('mail_calendar_1403'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    cropId,
    sowStartWeek,
    sowStartMonth,
    sowEndWeek,
    sowEndMonth,
    harvestStartWeek,
    harvestStartMonth,
    harvestEndWeek,
    harvestEndMonth,
    hasCompleteData,
    citationKey,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'crop_calendar';
  @override
  VerificationContext validateIntegrity(
    Insertable<CropCalendarRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('crop_id')) {
      context.handle(
        _cropIdMeta,
        cropId.isAcceptableOrUnknown(data['crop_id']!, _cropIdMeta),
      );
    } else if (isInserting) {
      context.missing(_cropIdMeta);
    }
    if (data.containsKey('sow_start_week')) {
      context.handle(
        _sowStartWeekMeta,
        sowStartWeek.isAcceptableOrUnknown(
          data['sow_start_week']!,
          _sowStartWeekMeta,
        ),
      );
    }
    if (data.containsKey('sow_start_month')) {
      context.handle(
        _sowStartMonthMeta,
        sowStartMonth.isAcceptableOrUnknown(
          data['sow_start_month']!,
          _sowStartMonthMeta,
        ),
      );
    }
    if (data.containsKey('sow_end_week')) {
      context.handle(
        _sowEndWeekMeta,
        sowEndWeek.isAcceptableOrUnknown(
          data['sow_end_week']!,
          _sowEndWeekMeta,
        ),
      );
    }
    if (data.containsKey('sow_end_month')) {
      context.handle(
        _sowEndMonthMeta,
        sowEndMonth.isAcceptableOrUnknown(
          data['sow_end_month']!,
          _sowEndMonthMeta,
        ),
      );
    }
    if (data.containsKey('harvest_start_week')) {
      context.handle(
        _harvestStartWeekMeta,
        harvestStartWeek.isAcceptableOrUnknown(
          data['harvest_start_week']!,
          _harvestStartWeekMeta,
        ),
      );
    }
    if (data.containsKey('harvest_start_month')) {
      context.handle(
        _harvestStartMonthMeta,
        harvestStartMonth.isAcceptableOrUnknown(
          data['harvest_start_month']!,
          _harvestStartMonthMeta,
        ),
      );
    }
    if (data.containsKey('harvest_end_week')) {
      context.handle(
        _harvestEndWeekMeta,
        harvestEndWeek.isAcceptableOrUnknown(
          data['harvest_end_week']!,
          _harvestEndWeekMeta,
        ),
      );
    }
    if (data.containsKey('harvest_end_month')) {
      context.handle(
        _harvestEndMonthMeta,
        harvestEndMonth.isAcceptableOrUnknown(
          data['harvest_end_month']!,
          _harvestEndMonthMeta,
        ),
      );
    }
    if (data.containsKey('has_complete_data')) {
      context.handle(
        _hasCompleteDataMeta,
        hasCompleteData.isAcceptableOrUnknown(
          data['has_complete_data']!,
          _hasCompleteDataMeta,
        ),
      );
    }
    if (data.containsKey('citation_key')) {
      context.handle(
        _citationKeyMeta,
        citationKey.isAcceptableOrUnknown(
          data['citation_key']!,
          _citationKeyMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CropCalendarRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CropCalendarRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      cropId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}crop_id'],
      )!,
      sowStartWeek: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sow_start_week'],
      ),
      sowStartMonth: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sow_start_month'],
      ),
      sowEndWeek: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sow_end_week'],
      ),
      sowEndMonth: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sow_end_month'],
      ),
      harvestStartWeek: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}harvest_start_week'],
      ),
      harvestStartMonth: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}harvest_start_month'],
      ),
      harvestEndWeek: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}harvest_end_week'],
      ),
      harvestEndMonth: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}harvest_end_month'],
      ),
      hasCompleteData: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}has_complete_data'],
      )!,
      citationKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}citation_key'],
      )!,
    );
  }

  @override
  $CropCalendarTable createAlias(String alias) {
    return $CropCalendarTable(attachedDatabase, alias);
  }
}

class CropCalendarRow extends DataClass implements Insertable<CropCalendarRow> {
  final int id;
  final int cropId;
  final int? sowStartWeek;
  final int? sowStartMonth;
  final int? sowEndWeek;
  final int? sowEndMonth;
  final int? harvestStartWeek;
  final int? harvestStartMonth;
  final int? harvestEndWeek;
  final int? harvestEndMonth;
  final int hasCompleteData;
  final String citationKey;
  const CropCalendarRow({
    required this.id,
    required this.cropId,
    this.sowStartWeek,
    this.sowStartMonth,
    this.sowEndWeek,
    this.sowEndMonth,
    this.harvestStartWeek,
    this.harvestStartMonth,
    this.harvestEndWeek,
    this.harvestEndMonth,
    required this.hasCompleteData,
    required this.citationKey,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['crop_id'] = Variable<int>(cropId);
    if (!nullToAbsent || sowStartWeek != null) {
      map['sow_start_week'] = Variable<int>(sowStartWeek);
    }
    if (!nullToAbsent || sowStartMonth != null) {
      map['sow_start_month'] = Variable<int>(sowStartMonth);
    }
    if (!nullToAbsent || sowEndWeek != null) {
      map['sow_end_week'] = Variable<int>(sowEndWeek);
    }
    if (!nullToAbsent || sowEndMonth != null) {
      map['sow_end_month'] = Variable<int>(sowEndMonth);
    }
    if (!nullToAbsent || harvestStartWeek != null) {
      map['harvest_start_week'] = Variable<int>(harvestStartWeek);
    }
    if (!nullToAbsent || harvestStartMonth != null) {
      map['harvest_start_month'] = Variable<int>(harvestStartMonth);
    }
    if (!nullToAbsent || harvestEndWeek != null) {
      map['harvest_end_week'] = Variable<int>(harvestEndWeek);
    }
    if (!nullToAbsent || harvestEndMonth != null) {
      map['harvest_end_month'] = Variable<int>(harvestEndMonth);
    }
    map['has_complete_data'] = Variable<int>(hasCompleteData);
    map['citation_key'] = Variable<String>(citationKey);
    return map;
  }

  CropCalendarCompanion toCompanion(bool nullToAbsent) {
    return CropCalendarCompanion(
      id: Value(id),
      cropId: Value(cropId),
      sowStartWeek: sowStartWeek == null && nullToAbsent
          ? const Value.absent()
          : Value(sowStartWeek),
      sowStartMonth: sowStartMonth == null && nullToAbsent
          ? const Value.absent()
          : Value(sowStartMonth),
      sowEndWeek: sowEndWeek == null && nullToAbsent
          ? const Value.absent()
          : Value(sowEndWeek),
      sowEndMonth: sowEndMonth == null && nullToAbsent
          ? const Value.absent()
          : Value(sowEndMonth),
      harvestStartWeek: harvestStartWeek == null && nullToAbsent
          ? const Value.absent()
          : Value(harvestStartWeek),
      harvestStartMonth: harvestStartMonth == null && nullToAbsent
          ? const Value.absent()
          : Value(harvestStartMonth),
      harvestEndWeek: harvestEndWeek == null && nullToAbsent
          ? const Value.absent()
          : Value(harvestEndWeek),
      harvestEndMonth: harvestEndMonth == null && nullToAbsent
          ? const Value.absent()
          : Value(harvestEndMonth),
      hasCompleteData: Value(hasCompleteData),
      citationKey: Value(citationKey),
    );
  }

  factory CropCalendarRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CropCalendarRow(
      id: serializer.fromJson<int>(json['id']),
      cropId: serializer.fromJson<int>(json['cropId']),
      sowStartWeek: serializer.fromJson<int?>(json['sowStartWeek']),
      sowStartMonth: serializer.fromJson<int?>(json['sowStartMonth']),
      sowEndWeek: serializer.fromJson<int?>(json['sowEndWeek']),
      sowEndMonth: serializer.fromJson<int?>(json['sowEndMonth']),
      harvestStartWeek: serializer.fromJson<int?>(json['harvestStartWeek']),
      harvestStartMonth: serializer.fromJson<int?>(json['harvestStartMonth']),
      harvestEndWeek: serializer.fromJson<int?>(json['harvestEndWeek']),
      harvestEndMonth: serializer.fromJson<int?>(json['harvestEndMonth']),
      hasCompleteData: serializer.fromJson<int>(json['hasCompleteData']),
      citationKey: serializer.fromJson<String>(json['citationKey']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'cropId': serializer.toJson<int>(cropId),
      'sowStartWeek': serializer.toJson<int?>(sowStartWeek),
      'sowStartMonth': serializer.toJson<int?>(sowStartMonth),
      'sowEndWeek': serializer.toJson<int?>(sowEndWeek),
      'sowEndMonth': serializer.toJson<int?>(sowEndMonth),
      'harvestStartWeek': serializer.toJson<int?>(harvestStartWeek),
      'harvestStartMonth': serializer.toJson<int?>(harvestStartMonth),
      'harvestEndWeek': serializer.toJson<int?>(harvestEndWeek),
      'harvestEndMonth': serializer.toJson<int?>(harvestEndMonth),
      'hasCompleteData': serializer.toJson<int>(hasCompleteData),
      'citationKey': serializer.toJson<String>(citationKey),
    };
  }

  CropCalendarRow copyWith({
    int? id,
    int? cropId,
    Value<int?> sowStartWeek = const Value.absent(),
    Value<int?> sowStartMonth = const Value.absent(),
    Value<int?> sowEndWeek = const Value.absent(),
    Value<int?> sowEndMonth = const Value.absent(),
    Value<int?> harvestStartWeek = const Value.absent(),
    Value<int?> harvestStartMonth = const Value.absent(),
    Value<int?> harvestEndWeek = const Value.absent(),
    Value<int?> harvestEndMonth = const Value.absent(),
    int? hasCompleteData,
    String? citationKey,
  }) => CropCalendarRow(
    id: id ?? this.id,
    cropId: cropId ?? this.cropId,
    sowStartWeek: sowStartWeek.present ? sowStartWeek.value : this.sowStartWeek,
    sowStartMonth: sowStartMonth.present
        ? sowStartMonth.value
        : this.sowStartMonth,
    sowEndWeek: sowEndWeek.present ? sowEndWeek.value : this.sowEndWeek,
    sowEndMonth: sowEndMonth.present ? sowEndMonth.value : this.sowEndMonth,
    harvestStartWeek: harvestStartWeek.present
        ? harvestStartWeek.value
        : this.harvestStartWeek,
    harvestStartMonth: harvestStartMonth.present
        ? harvestStartMonth.value
        : this.harvestStartMonth,
    harvestEndWeek: harvestEndWeek.present
        ? harvestEndWeek.value
        : this.harvestEndWeek,
    harvestEndMonth: harvestEndMonth.present
        ? harvestEndMonth.value
        : this.harvestEndMonth,
    hasCompleteData: hasCompleteData ?? this.hasCompleteData,
    citationKey: citationKey ?? this.citationKey,
  );
  CropCalendarRow copyWithCompanion(CropCalendarCompanion data) {
    return CropCalendarRow(
      id: data.id.present ? data.id.value : this.id,
      cropId: data.cropId.present ? data.cropId.value : this.cropId,
      sowStartWeek: data.sowStartWeek.present
          ? data.sowStartWeek.value
          : this.sowStartWeek,
      sowStartMonth: data.sowStartMonth.present
          ? data.sowStartMonth.value
          : this.sowStartMonth,
      sowEndWeek: data.sowEndWeek.present
          ? data.sowEndWeek.value
          : this.sowEndWeek,
      sowEndMonth: data.sowEndMonth.present
          ? data.sowEndMonth.value
          : this.sowEndMonth,
      harvestStartWeek: data.harvestStartWeek.present
          ? data.harvestStartWeek.value
          : this.harvestStartWeek,
      harvestStartMonth: data.harvestStartMonth.present
          ? data.harvestStartMonth.value
          : this.harvestStartMonth,
      harvestEndWeek: data.harvestEndWeek.present
          ? data.harvestEndWeek.value
          : this.harvestEndWeek,
      harvestEndMonth: data.harvestEndMonth.present
          ? data.harvestEndMonth.value
          : this.harvestEndMonth,
      hasCompleteData: data.hasCompleteData.present
          ? data.hasCompleteData.value
          : this.hasCompleteData,
      citationKey: data.citationKey.present
          ? data.citationKey.value
          : this.citationKey,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CropCalendarRow(')
          ..write('id: $id, ')
          ..write('cropId: $cropId, ')
          ..write('sowStartWeek: $sowStartWeek, ')
          ..write('sowStartMonth: $sowStartMonth, ')
          ..write('sowEndWeek: $sowEndWeek, ')
          ..write('sowEndMonth: $sowEndMonth, ')
          ..write('harvestStartWeek: $harvestStartWeek, ')
          ..write('harvestStartMonth: $harvestStartMonth, ')
          ..write('harvestEndWeek: $harvestEndWeek, ')
          ..write('harvestEndMonth: $harvestEndMonth, ')
          ..write('hasCompleteData: $hasCompleteData, ')
          ..write('citationKey: $citationKey')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    cropId,
    sowStartWeek,
    sowStartMonth,
    sowEndWeek,
    sowEndMonth,
    harvestStartWeek,
    harvestStartMonth,
    harvestEndWeek,
    harvestEndMonth,
    hasCompleteData,
    citationKey,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CropCalendarRow &&
          other.id == this.id &&
          other.cropId == this.cropId &&
          other.sowStartWeek == this.sowStartWeek &&
          other.sowStartMonth == this.sowStartMonth &&
          other.sowEndWeek == this.sowEndWeek &&
          other.sowEndMonth == this.sowEndMonth &&
          other.harvestStartWeek == this.harvestStartWeek &&
          other.harvestStartMonth == this.harvestStartMonth &&
          other.harvestEndWeek == this.harvestEndWeek &&
          other.harvestEndMonth == this.harvestEndMonth &&
          other.hasCompleteData == this.hasCompleteData &&
          other.citationKey == this.citationKey);
}

class CropCalendarCompanion extends UpdateCompanion<CropCalendarRow> {
  final Value<int> id;
  final Value<int> cropId;
  final Value<int?> sowStartWeek;
  final Value<int?> sowStartMonth;
  final Value<int?> sowEndWeek;
  final Value<int?> sowEndMonth;
  final Value<int?> harvestStartWeek;
  final Value<int?> harvestStartMonth;
  final Value<int?> harvestEndWeek;
  final Value<int?> harvestEndMonth;
  final Value<int> hasCompleteData;
  final Value<String> citationKey;
  const CropCalendarCompanion({
    this.id = const Value.absent(),
    this.cropId = const Value.absent(),
    this.sowStartWeek = const Value.absent(),
    this.sowStartMonth = const Value.absent(),
    this.sowEndWeek = const Value.absent(),
    this.sowEndMonth = const Value.absent(),
    this.harvestStartWeek = const Value.absent(),
    this.harvestStartMonth = const Value.absent(),
    this.harvestEndWeek = const Value.absent(),
    this.harvestEndMonth = const Value.absent(),
    this.hasCompleteData = const Value.absent(),
    this.citationKey = const Value.absent(),
  });
  CropCalendarCompanion.insert({
    this.id = const Value.absent(),
    required int cropId,
    this.sowStartWeek = const Value.absent(),
    this.sowStartMonth = const Value.absent(),
    this.sowEndWeek = const Value.absent(),
    this.sowEndMonth = const Value.absent(),
    this.harvestStartWeek = const Value.absent(),
    this.harvestStartMonth = const Value.absent(),
    this.harvestEndWeek = const Value.absent(),
    this.harvestEndMonth = const Value.absent(),
    this.hasCompleteData = const Value.absent(),
    this.citationKey = const Value.absent(),
  }) : cropId = Value(cropId);
  static Insertable<CropCalendarRow> custom({
    Expression<int>? id,
    Expression<int>? cropId,
    Expression<int>? sowStartWeek,
    Expression<int>? sowStartMonth,
    Expression<int>? sowEndWeek,
    Expression<int>? sowEndMonth,
    Expression<int>? harvestStartWeek,
    Expression<int>? harvestStartMonth,
    Expression<int>? harvestEndWeek,
    Expression<int>? harvestEndMonth,
    Expression<int>? hasCompleteData,
    Expression<String>? citationKey,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (cropId != null) 'crop_id': cropId,
      if (sowStartWeek != null) 'sow_start_week': sowStartWeek,
      if (sowStartMonth != null) 'sow_start_month': sowStartMonth,
      if (sowEndWeek != null) 'sow_end_week': sowEndWeek,
      if (sowEndMonth != null) 'sow_end_month': sowEndMonth,
      if (harvestStartWeek != null) 'harvest_start_week': harvestStartWeek,
      if (harvestStartMonth != null) 'harvest_start_month': harvestStartMonth,
      if (harvestEndWeek != null) 'harvest_end_week': harvestEndWeek,
      if (harvestEndMonth != null) 'harvest_end_month': harvestEndMonth,
      if (hasCompleteData != null) 'has_complete_data': hasCompleteData,
      if (citationKey != null) 'citation_key': citationKey,
    });
  }

  CropCalendarCompanion copyWith({
    Value<int>? id,
    Value<int>? cropId,
    Value<int?>? sowStartWeek,
    Value<int?>? sowStartMonth,
    Value<int?>? sowEndWeek,
    Value<int?>? sowEndMonth,
    Value<int?>? harvestStartWeek,
    Value<int?>? harvestStartMonth,
    Value<int?>? harvestEndWeek,
    Value<int?>? harvestEndMonth,
    Value<int>? hasCompleteData,
    Value<String>? citationKey,
  }) {
    return CropCalendarCompanion(
      id: id ?? this.id,
      cropId: cropId ?? this.cropId,
      sowStartWeek: sowStartWeek ?? this.sowStartWeek,
      sowStartMonth: sowStartMonth ?? this.sowStartMonth,
      sowEndWeek: sowEndWeek ?? this.sowEndWeek,
      sowEndMonth: sowEndMonth ?? this.sowEndMonth,
      harvestStartWeek: harvestStartWeek ?? this.harvestStartWeek,
      harvestStartMonth: harvestStartMonth ?? this.harvestStartMonth,
      harvestEndWeek: harvestEndWeek ?? this.harvestEndWeek,
      harvestEndMonth: harvestEndMonth ?? this.harvestEndMonth,
      hasCompleteData: hasCompleteData ?? this.hasCompleteData,
      citationKey: citationKey ?? this.citationKey,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (cropId.present) {
      map['crop_id'] = Variable<int>(cropId.value);
    }
    if (sowStartWeek.present) {
      map['sow_start_week'] = Variable<int>(sowStartWeek.value);
    }
    if (sowStartMonth.present) {
      map['sow_start_month'] = Variable<int>(sowStartMonth.value);
    }
    if (sowEndWeek.present) {
      map['sow_end_week'] = Variable<int>(sowEndWeek.value);
    }
    if (sowEndMonth.present) {
      map['sow_end_month'] = Variable<int>(sowEndMonth.value);
    }
    if (harvestStartWeek.present) {
      map['harvest_start_week'] = Variable<int>(harvestStartWeek.value);
    }
    if (harvestStartMonth.present) {
      map['harvest_start_month'] = Variable<int>(harvestStartMonth.value);
    }
    if (harvestEndWeek.present) {
      map['harvest_end_week'] = Variable<int>(harvestEndWeek.value);
    }
    if (harvestEndMonth.present) {
      map['harvest_end_month'] = Variable<int>(harvestEndMonth.value);
    }
    if (hasCompleteData.present) {
      map['has_complete_data'] = Variable<int>(hasCompleteData.value);
    }
    if (citationKey.present) {
      map['citation_key'] = Variable<String>(citationKey.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CropCalendarCompanion(')
          ..write('id: $id, ')
          ..write('cropId: $cropId, ')
          ..write('sowStartWeek: $sowStartWeek, ')
          ..write('sowStartMonth: $sowStartMonth, ')
          ..write('sowEndWeek: $sowEndWeek, ')
          ..write('sowEndMonth: $sowEndMonth, ')
          ..write('harvestStartWeek: $harvestStartWeek, ')
          ..write('harvestStartMonth: $harvestStartMonth, ')
          ..write('harvestEndWeek: $harvestEndWeek, ')
          ..write('harvestEndMonth: $harvestEndMonth, ')
          ..write('hasCompleteData: $hasCompleteData, ')
          ..write('citationKey: $citationKey')
          ..write(')'))
        .toString();
  }
}

class $ProductionAreaTable extends ProductionArea
    with TableInfo<$ProductionAreaTable, ProductionAreaRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProductionAreaTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _provinceIdMeta = const VerificationMeta(
    'provinceId',
  );
  @override
  late final GeneratedColumn<int> provinceId = GeneratedColumn<int>(
    'province_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES provinces (province_id)',
    ),
  );
  static const VerificationMeta _isNationalTotalMeta = const VerificationMeta(
    'isNationalTotal',
  );
  @override
  late final GeneratedColumn<int> isNationalTotal = GeneratedColumn<int>(
    'is_national_total',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _cropIdMeta = const VerificationMeta('cropId');
  @override
  late final GeneratedColumn<int> cropId = GeneratedColumn<int>(
    'crop_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES crops (crop_id)',
    ),
  );
  static const VerificationMeta _areaHaMeta = const VerificationMeta('areaHa');
  @override
  late final GeneratedColumn<double> areaHa = GeneratedColumn<double>(
    'area_ha',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _yieldTPerHaMeta = const VerificationMeta(
    'yieldTPerHa',
  );
  @override
  late final GeneratedColumn<double> yieldTPerHa = GeneratedColumn<double>(
    'yield_t_per_ha',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _productionTMeta = const VerificationMeta(
    'productionT',
  );
  @override
  late final GeneratedColumn<double> productionT = GeneratedColumn<double>(
    'production_t',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _citationKeyMeta = const VerificationMeta(
    'citationKey',
  );
  @override
  late final GeneratedColumn<String> citationKey = GeneratedColumn<String>(
    'citation_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('mail_production_1403'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    provinceId,
    isNationalTotal,
    cropId,
    areaHa,
    yieldTPerHa,
    productionT,
    citationKey,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'production_area';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProductionAreaRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('province_id')) {
      context.handle(
        _provinceIdMeta,
        provinceId.isAcceptableOrUnknown(data['province_id']!, _provinceIdMeta),
      );
    }
    if (data.containsKey('is_national_total')) {
      context.handle(
        _isNationalTotalMeta,
        isNationalTotal.isAcceptableOrUnknown(
          data['is_national_total']!,
          _isNationalTotalMeta,
        ),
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
    if (data.containsKey('area_ha')) {
      context.handle(
        _areaHaMeta,
        areaHa.isAcceptableOrUnknown(data['area_ha']!, _areaHaMeta),
      );
    }
    if (data.containsKey('yield_t_per_ha')) {
      context.handle(
        _yieldTPerHaMeta,
        yieldTPerHa.isAcceptableOrUnknown(
          data['yield_t_per_ha']!,
          _yieldTPerHaMeta,
        ),
      );
    }
    if (data.containsKey('production_t')) {
      context.handle(
        _productionTMeta,
        productionT.isAcceptableOrUnknown(
          data['production_t']!,
          _productionTMeta,
        ),
      );
    }
    if (data.containsKey('citation_key')) {
      context.handle(
        _citationKeyMeta,
        citationKey.isAcceptableOrUnknown(
          data['citation_key']!,
          _citationKeyMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProductionAreaRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProductionAreaRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      provinceId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}province_id'],
      ),
      isNationalTotal: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}is_national_total'],
      )!,
      cropId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}crop_id'],
      )!,
      areaHa: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}area_ha'],
      ),
      yieldTPerHa: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}yield_t_per_ha'],
      ),
      productionT: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}production_t'],
      ),
      citationKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}citation_key'],
      )!,
    );
  }

  @override
  $ProductionAreaTable createAlias(String alias) {
    return $ProductionAreaTable(attachedDatabase, alias);
  }
}

class ProductionAreaRow extends DataClass
    implements Insertable<ProductionAreaRow> {
  final int id;
  final int? provinceId;
  final int isNationalTotal;
  final int cropId;
  final double? areaHa;
  final double? yieldTPerHa;
  final double? productionT;
  final String citationKey;
  const ProductionAreaRow({
    required this.id,
    this.provinceId,
    required this.isNationalTotal,
    required this.cropId,
    this.areaHa,
    this.yieldTPerHa,
    this.productionT,
    required this.citationKey,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || provinceId != null) {
      map['province_id'] = Variable<int>(provinceId);
    }
    map['is_national_total'] = Variable<int>(isNationalTotal);
    map['crop_id'] = Variable<int>(cropId);
    if (!nullToAbsent || areaHa != null) {
      map['area_ha'] = Variable<double>(areaHa);
    }
    if (!nullToAbsent || yieldTPerHa != null) {
      map['yield_t_per_ha'] = Variable<double>(yieldTPerHa);
    }
    if (!nullToAbsent || productionT != null) {
      map['production_t'] = Variable<double>(productionT);
    }
    map['citation_key'] = Variable<String>(citationKey);
    return map;
  }

  ProductionAreaCompanion toCompanion(bool nullToAbsent) {
    return ProductionAreaCompanion(
      id: Value(id),
      provinceId: provinceId == null && nullToAbsent
          ? const Value.absent()
          : Value(provinceId),
      isNationalTotal: Value(isNationalTotal),
      cropId: Value(cropId),
      areaHa: areaHa == null && nullToAbsent
          ? const Value.absent()
          : Value(areaHa),
      yieldTPerHa: yieldTPerHa == null && nullToAbsent
          ? const Value.absent()
          : Value(yieldTPerHa),
      productionT: productionT == null && nullToAbsent
          ? const Value.absent()
          : Value(productionT),
      citationKey: Value(citationKey),
    );
  }

  factory ProductionAreaRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProductionAreaRow(
      id: serializer.fromJson<int>(json['id']),
      provinceId: serializer.fromJson<int?>(json['provinceId']),
      isNationalTotal: serializer.fromJson<int>(json['isNationalTotal']),
      cropId: serializer.fromJson<int>(json['cropId']),
      areaHa: serializer.fromJson<double?>(json['areaHa']),
      yieldTPerHa: serializer.fromJson<double?>(json['yieldTPerHa']),
      productionT: serializer.fromJson<double?>(json['productionT']),
      citationKey: serializer.fromJson<String>(json['citationKey']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'provinceId': serializer.toJson<int?>(provinceId),
      'isNationalTotal': serializer.toJson<int>(isNationalTotal),
      'cropId': serializer.toJson<int>(cropId),
      'areaHa': serializer.toJson<double?>(areaHa),
      'yieldTPerHa': serializer.toJson<double?>(yieldTPerHa),
      'productionT': serializer.toJson<double?>(productionT),
      'citationKey': serializer.toJson<String>(citationKey),
    };
  }

  ProductionAreaRow copyWith({
    int? id,
    Value<int?> provinceId = const Value.absent(),
    int? isNationalTotal,
    int? cropId,
    Value<double?> areaHa = const Value.absent(),
    Value<double?> yieldTPerHa = const Value.absent(),
    Value<double?> productionT = const Value.absent(),
    String? citationKey,
  }) => ProductionAreaRow(
    id: id ?? this.id,
    provinceId: provinceId.present ? provinceId.value : this.provinceId,
    isNationalTotal: isNationalTotal ?? this.isNationalTotal,
    cropId: cropId ?? this.cropId,
    areaHa: areaHa.present ? areaHa.value : this.areaHa,
    yieldTPerHa: yieldTPerHa.present ? yieldTPerHa.value : this.yieldTPerHa,
    productionT: productionT.present ? productionT.value : this.productionT,
    citationKey: citationKey ?? this.citationKey,
  );
  ProductionAreaRow copyWithCompanion(ProductionAreaCompanion data) {
    return ProductionAreaRow(
      id: data.id.present ? data.id.value : this.id,
      provinceId: data.provinceId.present
          ? data.provinceId.value
          : this.provinceId,
      isNationalTotal: data.isNationalTotal.present
          ? data.isNationalTotal.value
          : this.isNationalTotal,
      cropId: data.cropId.present ? data.cropId.value : this.cropId,
      areaHa: data.areaHa.present ? data.areaHa.value : this.areaHa,
      yieldTPerHa: data.yieldTPerHa.present
          ? data.yieldTPerHa.value
          : this.yieldTPerHa,
      productionT: data.productionT.present
          ? data.productionT.value
          : this.productionT,
      citationKey: data.citationKey.present
          ? data.citationKey.value
          : this.citationKey,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProductionAreaRow(')
          ..write('id: $id, ')
          ..write('provinceId: $provinceId, ')
          ..write('isNationalTotal: $isNationalTotal, ')
          ..write('cropId: $cropId, ')
          ..write('areaHa: $areaHa, ')
          ..write('yieldTPerHa: $yieldTPerHa, ')
          ..write('productionT: $productionT, ')
          ..write('citationKey: $citationKey')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    provinceId,
    isNationalTotal,
    cropId,
    areaHa,
    yieldTPerHa,
    productionT,
    citationKey,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProductionAreaRow &&
          other.id == this.id &&
          other.provinceId == this.provinceId &&
          other.isNationalTotal == this.isNationalTotal &&
          other.cropId == this.cropId &&
          other.areaHa == this.areaHa &&
          other.yieldTPerHa == this.yieldTPerHa &&
          other.productionT == this.productionT &&
          other.citationKey == this.citationKey);
}

class ProductionAreaCompanion extends UpdateCompanion<ProductionAreaRow> {
  final Value<int> id;
  final Value<int?> provinceId;
  final Value<int> isNationalTotal;
  final Value<int> cropId;
  final Value<double?> areaHa;
  final Value<double?> yieldTPerHa;
  final Value<double?> productionT;
  final Value<String> citationKey;
  const ProductionAreaCompanion({
    this.id = const Value.absent(),
    this.provinceId = const Value.absent(),
    this.isNationalTotal = const Value.absent(),
    this.cropId = const Value.absent(),
    this.areaHa = const Value.absent(),
    this.yieldTPerHa = const Value.absent(),
    this.productionT = const Value.absent(),
    this.citationKey = const Value.absent(),
  });
  ProductionAreaCompanion.insert({
    this.id = const Value.absent(),
    this.provinceId = const Value.absent(),
    this.isNationalTotal = const Value.absent(),
    required int cropId,
    this.areaHa = const Value.absent(),
    this.yieldTPerHa = const Value.absent(),
    this.productionT = const Value.absent(),
    this.citationKey = const Value.absent(),
  }) : cropId = Value(cropId);
  static Insertable<ProductionAreaRow> custom({
    Expression<int>? id,
    Expression<int>? provinceId,
    Expression<int>? isNationalTotal,
    Expression<int>? cropId,
    Expression<double>? areaHa,
    Expression<double>? yieldTPerHa,
    Expression<double>? productionT,
    Expression<String>? citationKey,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (provinceId != null) 'province_id': provinceId,
      if (isNationalTotal != null) 'is_national_total': isNationalTotal,
      if (cropId != null) 'crop_id': cropId,
      if (areaHa != null) 'area_ha': areaHa,
      if (yieldTPerHa != null) 'yield_t_per_ha': yieldTPerHa,
      if (productionT != null) 'production_t': productionT,
      if (citationKey != null) 'citation_key': citationKey,
    });
  }

  ProductionAreaCompanion copyWith({
    Value<int>? id,
    Value<int?>? provinceId,
    Value<int>? isNationalTotal,
    Value<int>? cropId,
    Value<double?>? areaHa,
    Value<double?>? yieldTPerHa,
    Value<double?>? productionT,
    Value<String>? citationKey,
  }) {
    return ProductionAreaCompanion(
      id: id ?? this.id,
      provinceId: provinceId ?? this.provinceId,
      isNationalTotal: isNationalTotal ?? this.isNationalTotal,
      cropId: cropId ?? this.cropId,
      areaHa: areaHa ?? this.areaHa,
      yieldTPerHa: yieldTPerHa ?? this.yieldTPerHa,
      productionT: productionT ?? this.productionT,
      citationKey: citationKey ?? this.citationKey,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (provinceId.present) {
      map['province_id'] = Variable<int>(provinceId.value);
    }
    if (isNationalTotal.present) {
      map['is_national_total'] = Variable<int>(isNationalTotal.value);
    }
    if (cropId.present) {
      map['crop_id'] = Variable<int>(cropId.value);
    }
    if (areaHa.present) {
      map['area_ha'] = Variable<double>(areaHa.value);
    }
    if (yieldTPerHa.present) {
      map['yield_t_per_ha'] = Variable<double>(yieldTPerHa.value);
    }
    if (productionT.present) {
      map['production_t'] = Variable<double>(productionT.value);
    }
    if (citationKey.present) {
      map['citation_key'] = Variable<String>(citationKey.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProductionAreaCompanion(')
          ..write('id: $id, ')
          ..write('provinceId: $provinceId, ')
          ..write('isNationalTotal: $isNationalTotal, ')
          ..write('cropId: $cropId, ')
          ..write('areaHa: $areaHa, ')
          ..write('yieldTPerHa: $yieldTPerHa, ')
          ..write('productionT: $productionT, ')
          ..write('citationKey: $citationKey')
          ..write(')'))
        .toString();
  }
}

class $FertilizerImportsTable extends FertilizerImports
    with TableInfo<$FertilizerImportsTable, FertilizerImportRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FertilizerImportsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fertilizerNameDariMeta =
      const VerificationMeta('fertilizerNameDari');
  @override
  late final GeneratedColumn<String> fertilizerNameDari =
      GeneratedColumn<String>(
        'fertilizer_name_dari',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _unitMeta = const VerificationMeta('unit');
  @override
  late final GeneratedColumn<String> unit = GeneratedColumn<String>(
    'unit',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _quantityKgMeta = const VerificationMeta(
    'quantityKg',
  );
  @override
  late final GeneratedColumn<double> quantityKg = GeneratedColumn<double>(
    'quantity_kg',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _valueUsdMeta = const VerificationMeta(
    'valueUsd',
  );
  @override
  late final GeneratedColumn<double> valueUsd = GeneratedColumn<double>(
    'value_usd',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _yearSolarHijriMeta = const VerificationMeta(
    'yearSolarHijri',
  );
  @override
  late final GeneratedColumn<int> yearSolarHijri = GeneratedColumn<int>(
    'year_solar_hijri',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _citationKeyMeta = const VerificationMeta(
    'citationKey',
  );
  @override
  late final GeneratedColumn<String> citationKey = GeneratedColumn<String>(
    'citation_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('mail_imports_1403'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    fertilizerNameDari,
    unit,
    quantityKg,
    valueUsd,
    yearSolarHijri,
    citationKey,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'fertilizer_imports';
  @override
  VerificationContext validateIntegrity(
    Insertable<FertilizerImportRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('fertilizer_name_dari')) {
      context.handle(
        _fertilizerNameDariMeta,
        fertilizerNameDari.isAcceptableOrUnknown(
          data['fertilizer_name_dari']!,
          _fertilizerNameDariMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fertilizerNameDariMeta);
    }
    if (data.containsKey('unit')) {
      context.handle(
        _unitMeta,
        unit.isAcceptableOrUnknown(data['unit']!, _unitMeta),
      );
    }
    if (data.containsKey('quantity_kg')) {
      context.handle(
        _quantityKgMeta,
        quantityKg.isAcceptableOrUnknown(data['quantity_kg']!, _quantityKgMeta),
      );
    }
    if (data.containsKey('value_usd')) {
      context.handle(
        _valueUsdMeta,
        valueUsd.isAcceptableOrUnknown(data['value_usd']!, _valueUsdMeta),
      );
    }
    if (data.containsKey('year_solar_hijri')) {
      context.handle(
        _yearSolarHijriMeta,
        yearSolarHijri.isAcceptableOrUnknown(
          data['year_solar_hijri']!,
          _yearSolarHijriMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_yearSolarHijriMeta);
    }
    if (data.containsKey('citation_key')) {
      context.handle(
        _citationKeyMeta,
        citationKey.isAcceptableOrUnknown(
          data['citation_key']!,
          _citationKeyMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FertilizerImportRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FertilizerImportRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      fertilizerNameDari: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fertilizer_name_dari'],
      )!,
      unit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit'],
      ),
      quantityKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}quantity_kg'],
      ),
      valueUsd: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}value_usd'],
      ),
      yearSolarHijri: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}year_solar_hijri'],
      )!,
      citationKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}citation_key'],
      )!,
    );
  }

  @override
  $FertilizerImportsTable createAlias(String alias) {
    return $FertilizerImportsTable(attachedDatabase, alias);
  }
}

class FertilizerImportRow extends DataClass
    implements Insertable<FertilizerImportRow> {
  final int id;
  final String fertilizerNameDari;
  final String? unit;
  final double? quantityKg;
  final double? valueUsd;
  final int yearSolarHijri;
  final String citationKey;
  const FertilizerImportRow({
    required this.id,
    required this.fertilizerNameDari,
    this.unit,
    this.quantityKg,
    this.valueUsd,
    required this.yearSolarHijri,
    required this.citationKey,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['fertilizer_name_dari'] = Variable<String>(fertilizerNameDari);
    if (!nullToAbsent || unit != null) {
      map['unit'] = Variable<String>(unit);
    }
    if (!nullToAbsent || quantityKg != null) {
      map['quantity_kg'] = Variable<double>(quantityKg);
    }
    if (!nullToAbsent || valueUsd != null) {
      map['value_usd'] = Variable<double>(valueUsd);
    }
    map['year_solar_hijri'] = Variable<int>(yearSolarHijri);
    map['citation_key'] = Variable<String>(citationKey);
    return map;
  }

  FertilizerImportsCompanion toCompanion(bool nullToAbsent) {
    return FertilizerImportsCompanion(
      id: Value(id),
      fertilizerNameDari: Value(fertilizerNameDari),
      unit: unit == null && nullToAbsent ? const Value.absent() : Value(unit),
      quantityKg: quantityKg == null && nullToAbsent
          ? const Value.absent()
          : Value(quantityKg),
      valueUsd: valueUsd == null && nullToAbsent
          ? const Value.absent()
          : Value(valueUsd),
      yearSolarHijri: Value(yearSolarHijri),
      citationKey: Value(citationKey),
    );
  }

  factory FertilizerImportRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FertilizerImportRow(
      id: serializer.fromJson<int>(json['id']),
      fertilizerNameDari: serializer.fromJson<String>(
        json['fertilizerNameDari'],
      ),
      unit: serializer.fromJson<String?>(json['unit']),
      quantityKg: serializer.fromJson<double?>(json['quantityKg']),
      valueUsd: serializer.fromJson<double?>(json['valueUsd']),
      yearSolarHijri: serializer.fromJson<int>(json['yearSolarHijri']),
      citationKey: serializer.fromJson<String>(json['citationKey']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'fertilizerNameDari': serializer.toJson<String>(fertilizerNameDari),
      'unit': serializer.toJson<String?>(unit),
      'quantityKg': serializer.toJson<double?>(quantityKg),
      'valueUsd': serializer.toJson<double?>(valueUsd),
      'yearSolarHijri': serializer.toJson<int>(yearSolarHijri),
      'citationKey': serializer.toJson<String>(citationKey),
    };
  }

  FertilizerImportRow copyWith({
    int? id,
    String? fertilizerNameDari,
    Value<String?> unit = const Value.absent(),
    Value<double?> quantityKg = const Value.absent(),
    Value<double?> valueUsd = const Value.absent(),
    int? yearSolarHijri,
    String? citationKey,
  }) => FertilizerImportRow(
    id: id ?? this.id,
    fertilizerNameDari: fertilizerNameDari ?? this.fertilizerNameDari,
    unit: unit.present ? unit.value : this.unit,
    quantityKg: quantityKg.present ? quantityKg.value : this.quantityKg,
    valueUsd: valueUsd.present ? valueUsd.value : this.valueUsd,
    yearSolarHijri: yearSolarHijri ?? this.yearSolarHijri,
    citationKey: citationKey ?? this.citationKey,
  );
  FertilizerImportRow copyWithCompanion(FertilizerImportsCompanion data) {
    return FertilizerImportRow(
      id: data.id.present ? data.id.value : this.id,
      fertilizerNameDari: data.fertilizerNameDari.present
          ? data.fertilizerNameDari.value
          : this.fertilizerNameDari,
      unit: data.unit.present ? data.unit.value : this.unit,
      quantityKg: data.quantityKg.present
          ? data.quantityKg.value
          : this.quantityKg,
      valueUsd: data.valueUsd.present ? data.valueUsd.value : this.valueUsd,
      yearSolarHijri: data.yearSolarHijri.present
          ? data.yearSolarHijri.value
          : this.yearSolarHijri,
      citationKey: data.citationKey.present
          ? data.citationKey.value
          : this.citationKey,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FertilizerImportRow(')
          ..write('id: $id, ')
          ..write('fertilizerNameDari: $fertilizerNameDari, ')
          ..write('unit: $unit, ')
          ..write('quantityKg: $quantityKg, ')
          ..write('valueUsd: $valueUsd, ')
          ..write('yearSolarHijri: $yearSolarHijri, ')
          ..write('citationKey: $citationKey')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    fertilizerNameDari,
    unit,
    quantityKg,
    valueUsd,
    yearSolarHijri,
    citationKey,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FertilizerImportRow &&
          other.id == this.id &&
          other.fertilizerNameDari == this.fertilizerNameDari &&
          other.unit == this.unit &&
          other.quantityKg == this.quantityKg &&
          other.valueUsd == this.valueUsd &&
          other.yearSolarHijri == this.yearSolarHijri &&
          other.citationKey == this.citationKey);
}

class FertilizerImportsCompanion extends UpdateCompanion<FertilizerImportRow> {
  final Value<int> id;
  final Value<String> fertilizerNameDari;
  final Value<String?> unit;
  final Value<double?> quantityKg;
  final Value<double?> valueUsd;
  final Value<int> yearSolarHijri;
  final Value<String> citationKey;
  const FertilizerImportsCompanion({
    this.id = const Value.absent(),
    this.fertilizerNameDari = const Value.absent(),
    this.unit = const Value.absent(),
    this.quantityKg = const Value.absent(),
    this.valueUsd = const Value.absent(),
    this.yearSolarHijri = const Value.absent(),
    this.citationKey = const Value.absent(),
  });
  FertilizerImportsCompanion.insert({
    this.id = const Value.absent(),
    required String fertilizerNameDari,
    this.unit = const Value.absent(),
    this.quantityKg = const Value.absent(),
    this.valueUsd = const Value.absent(),
    required int yearSolarHijri,
    this.citationKey = const Value.absent(),
  }) : fertilizerNameDari = Value(fertilizerNameDari),
       yearSolarHijri = Value(yearSolarHijri);
  static Insertable<FertilizerImportRow> custom({
    Expression<int>? id,
    Expression<String>? fertilizerNameDari,
    Expression<String>? unit,
    Expression<double>? quantityKg,
    Expression<double>? valueUsd,
    Expression<int>? yearSolarHijri,
    Expression<String>? citationKey,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (fertilizerNameDari != null)
        'fertilizer_name_dari': fertilizerNameDari,
      if (unit != null) 'unit': unit,
      if (quantityKg != null) 'quantity_kg': quantityKg,
      if (valueUsd != null) 'value_usd': valueUsd,
      if (yearSolarHijri != null) 'year_solar_hijri': yearSolarHijri,
      if (citationKey != null) 'citation_key': citationKey,
    });
  }

  FertilizerImportsCompanion copyWith({
    Value<int>? id,
    Value<String>? fertilizerNameDari,
    Value<String?>? unit,
    Value<double?>? quantityKg,
    Value<double?>? valueUsd,
    Value<int>? yearSolarHijri,
    Value<String>? citationKey,
  }) {
    return FertilizerImportsCompanion(
      id: id ?? this.id,
      fertilizerNameDari: fertilizerNameDari ?? this.fertilizerNameDari,
      unit: unit ?? this.unit,
      quantityKg: quantityKg ?? this.quantityKg,
      valueUsd: valueUsd ?? this.valueUsd,
      yearSolarHijri: yearSolarHijri ?? this.yearSolarHijri,
      citationKey: citationKey ?? this.citationKey,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (fertilizerNameDari.present) {
      map['fertilizer_name_dari'] = Variable<String>(fertilizerNameDari.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (quantityKg.present) {
      map['quantity_kg'] = Variable<double>(quantityKg.value);
    }
    if (valueUsd.present) {
      map['value_usd'] = Variable<double>(valueUsd.value);
    }
    if (yearSolarHijri.present) {
      map['year_solar_hijri'] = Variable<int>(yearSolarHijri.value);
    }
    if (citationKey.present) {
      map['citation_key'] = Variable<String>(citationKey.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FertilizerImportsCompanion(')
          ..write('id: $id, ')
          ..write('fertilizerNameDari: $fertilizerNameDari, ')
          ..write('unit: $unit, ')
          ..write('quantityKg: $quantityKg, ')
          ..write('valueUsd: $valueUsd, ')
          ..write('yearSolarHijri: $yearSolarHijri, ')
          ..write('citationKey: $citationKey')
          ..write(')'))
        .toString();
  }
}

class $SoilTypesSimpleTable extends SoilTypesSimple
    with TableInfo<$SoilTypesSimpleTable, SoilTypeSimpleRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SoilTypesSimpleTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameDariMeta = const VerificationMeta(
    'nameDari',
  );
  @override
  late final GeneratedColumn<String> nameDari = GeneratedColumn<String>(
    'name_dari',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _namePashtoMeta = const VerificationMeta(
    'namePashto',
  );
  @override
  late final GeneratedColumn<String> namePashto = GeneratedColumn<String>(
    'name_pashto',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameEnglishMeta = const VerificationMeta(
    'nameEnglish',
  );
  @override
  late final GeneratedColumn<String> nameEnglish = GeneratedColumn<String>(
    'name_english',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _identificationHintMeta =
      const VerificationMeta('identificationHint');
  @override
  late final GeneratedColumn<String> identificationHint =
      GeneratedColumn<String>(
        'identification_hint',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _faoClassDefaultMeta = const VerificationMeta(
    'faoClassDefault',
  );
  @override
  late final GeneratedColumn<String> faoClassDefault = GeneratedColumn<String>(
    'fao_class_default',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _citationKeyMeta = const VerificationMeta(
    'citationKey',
  );
  @override
  late final GeneratedColumn<String> citationKey = GeneratedColumn<String>(
    'citation_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('fao_2020_soil_atlas'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nameDari,
    namePashto,
    nameEnglish,
    description,
    identificationHint,
    faoClassDefault,
    citationKey,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'soil_types_simple';
  @override
  VerificationContext validateIntegrity(
    Insertable<SoilTypeSimpleRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name_dari')) {
      context.handle(
        _nameDariMeta,
        nameDari.isAcceptableOrUnknown(data['name_dari']!, _nameDariMeta),
      );
    } else if (isInserting) {
      context.missing(_nameDariMeta);
    }
    if (data.containsKey('name_pashto')) {
      context.handle(
        _namePashtoMeta,
        namePashto.isAcceptableOrUnknown(data['name_pashto']!, _namePashtoMeta),
      );
    }
    if (data.containsKey('name_english')) {
      context.handle(
        _nameEnglishMeta,
        nameEnglish.isAcceptableOrUnknown(
          data['name_english']!,
          _nameEnglishMeta,
        ),
      );
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('identification_hint')) {
      context.handle(
        _identificationHintMeta,
        identificationHint.isAcceptableOrUnknown(
          data['identification_hint']!,
          _identificationHintMeta,
        ),
      );
    }
    if (data.containsKey('fao_class_default')) {
      context.handle(
        _faoClassDefaultMeta,
        faoClassDefault.isAcceptableOrUnknown(
          data['fao_class_default']!,
          _faoClassDefaultMeta,
        ),
      );
    }
    if (data.containsKey('citation_key')) {
      context.handle(
        _citationKeyMeta,
        citationKey.isAcceptableOrUnknown(
          data['citation_key']!,
          _citationKeyMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SoilTypeSimpleRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SoilTypeSimpleRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nameDari: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_dari'],
      )!,
      namePashto: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_pashto'],
      ),
      nameEnglish: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_english'],
      ),
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      identificationHint: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}identification_hint'],
      ),
      faoClassDefault: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fao_class_default'],
      ),
      citationKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}citation_key'],
      )!,
    );
  }

  @override
  $SoilTypesSimpleTable createAlias(String alias) {
    return $SoilTypesSimpleTable(attachedDatabase, alias);
  }
}

class SoilTypeSimpleRow extends DataClass
    implements Insertable<SoilTypeSimpleRow> {
  final int id;
  final String nameDari;
  final String? namePashto;
  final String? nameEnglish;
  final String? description;
  final String? identificationHint;
  final String? faoClassDefault;
  final String citationKey;
  const SoilTypeSimpleRow({
    required this.id,
    required this.nameDari,
    this.namePashto,
    this.nameEnglish,
    this.description,
    this.identificationHint,
    this.faoClassDefault,
    required this.citationKey,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name_dari'] = Variable<String>(nameDari);
    if (!nullToAbsent || namePashto != null) {
      map['name_pashto'] = Variable<String>(namePashto);
    }
    if (!nullToAbsent || nameEnglish != null) {
      map['name_english'] = Variable<String>(nameEnglish);
    }
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    if (!nullToAbsent || identificationHint != null) {
      map['identification_hint'] = Variable<String>(identificationHint);
    }
    if (!nullToAbsent || faoClassDefault != null) {
      map['fao_class_default'] = Variable<String>(faoClassDefault);
    }
    map['citation_key'] = Variable<String>(citationKey);
    return map;
  }

  SoilTypesSimpleCompanion toCompanion(bool nullToAbsent) {
    return SoilTypesSimpleCompanion(
      id: Value(id),
      nameDari: Value(nameDari),
      namePashto: namePashto == null && nullToAbsent
          ? const Value.absent()
          : Value(namePashto),
      nameEnglish: nameEnglish == null && nullToAbsent
          ? const Value.absent()
          : Value(nameEnglish),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      identificationHint: identificationHint == null && nullToAbsent
          ? const Value.absent()
          : Value(identificationHint),
      faoClassDefault: faoClassDefault == null && nullToAbsent
          ? const Value.absent()
          : Value(faoClassDefault),
      citationKey: Value(citationKey),
    );
  }

  factory SoilTypeSimpleRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SoilTypeSimpleRow(
      id: serializer.fromJson<int>(json['id']),
      nameDari: serializer.fromJson<String>(json['nameDari']),
      namePashto: serializer.fromJson<String?>(json['namePashto']),
      nameEnglish: serializer.fromJson<String?>(json['nameEnglish']),
      description: serializer.fromJson<String?>(json['description']),
      identificationHint: serializer.fromJson<String?>(
        json['identificationHint'],
      ),
      faoClassDefault: serializer.fromJson<String?>(json['faoClassDefault']),
      citationKey: serializer.fromJson<String>(json['citationKey']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nameDari': serializer.toJson<String>(nameDari),
      'namePashto': serializer.toJson<String?>(namePashto),
      'nameEnglish': serializer.toJson<String?>(nameEnglish),
      'description': serializer.toJson<String?>(description),
      'identificationHint': serializer.toJson<String?>(identificationHint),
      'faoClassDefault': serializer.toJson<String?>(faoClassDefault),
      'citationKey': serializer.toJson<String>(citationKey),
    };
  }

  SoilTypeSimpleRow copyWith({
    int? id,
    String? nameDari,
    Value<String?> namePashto = const Value.absent(),
    Value<String?> nameEnglish = const Value.absent(),
    Value<String?> description = const Value.absent(),
    Value<String?> identificationHint = const Value.absent(),
    Value<String?> faoClassDefault = const Value.absent(),
    String? citationKey,
  }) => SoilTypeSimpleRow(
    id: id ?? this.id,
    nameDari: nameDari ?? this.nameDari,
    namePashto: namePashto.present ? namePashto.value : this.namePashto,
    nameEnglish: nameEnglish.present ? nameEnglish.value : this.nameEnglish,
    description: description.present ? description.value : this.description,
    identificationHint: identificationHint.present
        ? identificationHint.value
        : this.identificationHint,
    faoClassDefault: faoClassDefault.present
        ? faoClassDefault.value
        : this.faoClassDefault,
    citationKey: citationKey ?? this.citationKey,
  );
  SoilTypeSimpleRow copyWithCompanion(SoilTypesSimpleCompanion data) {
    return SoilTypeSimpleRow(
      id: data.id.present ? data.id.value : this.id,
      nameDari: data.nameDari.present ? data.nameDari.value : this.nameDari,
      namePashto: data.namePashto.present
          ? data.namePashto.value
          : this.namePashto,
      nameEnglish: data.nameEnglish.present
          ? data.nameEnglish.value
          : this.nameEnglish,
      description: data.description.present
          ? data.description.value
          : this.description,
      identificationHint: data.identificationHint.present
          ? data.identificationHint.value
          : this.identificationHint,
      faoClassDefault: data.faoClassDefault.present
          ? data.faoClassDefault.value
          : this.faoClassDefault,
      citationKey: data.citationKey.present
          ? data.citationKey.value
          : this.citationKey,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SoilTypeSimpleRow(')
          ..write('id: $id, ')
          ..write('nameDari: $nameDari, ')
          ..write('namePashto: $namePashto, ')
          ..write('nameEnglish: $nameEnglish, ')
          ..write('description: $description, ')
          ..write('identificationHint: $identificationHint, ')
          ..write('faoClassDefault: $faoClassDefault, ')
          ..write('citationKey: $citationKey')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    nameDari,
    namePashto,
    nameEnglish,
    description,
    identificationHint,
    faoClassDefault,
    citationKey,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SoilTypeSimpleRow &&
          other.id == this.id &&
          other.nameDari == this.nameDari &&
          other.namePashto == this.namePashto &&
          other.nameEnglish == this.nameEnglish &&
          other.description == this.description &&
          other.identificationHint == this.identificationHint &&
          other.faoClassDefault == this.faoClassDefault &&
          other.citationKey == this.citationKey);
}

class SoilTypesSimpleCompanion extends UpdateCompanion<SoilTypeSimpleRow> {
  final Value<int> id;
  final Value<String> nameDari;
  final Value<String?> namePashto;
  final Value<String?> nameEnglish;
  final Value<String?> description;
  final Value<String?> identificationHint;
  final Value<String?> faoClassDefault;
  final Value<String> citationKey;
  const SoilTypesSimpleCompanion({
    this.id = const Value.absent(),
    this.nameDari = const Value.absent(),
    this.namePashto = const Value.absent(),
    this.nameEnglish = const Value.absent(),
    this.description = const Value.absent(),
    this.identificationHint = const Value.absent(),
    this.faoClassDefault = const Value.absent(),
    this.citationKey = const Value.absent(),
  });
  SoilTypesSimpleCompanion.insert({
    this.id = const Value.absent(),
    required String nameDari,
    this.namePashto = const Value.absent(),
    this.nameEnglish = const Value.absent(),
    this.description = const Value.absent(),
    this.identificationHint = const Value.absent(),
    this.faoClassDefault = const Value.absent(),
    this.citationKey = const Value.absent(),
  }) : nameDari = Value(nameDari);
  static Insertable<SoilTypeSimpleRow> custom({
    Expression<int>? id,
    Expression<String>? nameDari,
    Expression<String>? namePashto,
    Expression<String>? nameEnglish,
    Expression<String>? description,
    Expression<String>? identificationHint,
    Expression<String>? faoClassDefault,
    Expression<String>? citationKey,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nameDari != null) 'name_dari': nameDari,
      if (namePashto != null) 'name_pashto': namePashto,
      if (nameEnglish != null) 'name_english': nameEnglish,
      if (description != null) 'description': description,
      if (identificationHint != null) 'identification_hint': identificationHint,
      if (faoClassDefault != null) 'fao_class_default': faoClassDefault,
      if (citationKey != null) 'citation_key': citationKey,
    });
  }

  SoilTypesSimpleCompanion copyWith({
    Value<int>? id,
    Value<String>? nameDari,
    Value<String?>? namePashto,
    Value<String?>? nameEnglish,
    Value<String?>? description,
    Value<String?>? identificationHint,
    Value<String?>? faoClassDefault,
    Value<String>? citationKey,
  }) {
    return SoilTypesSimpleCompanion(
      id: id ?? this.id,
      nameDari: nameDari ?? this.nameDari,
      namePashto: namePashto ?? this.namePashto,
      nameEnglish: nameEnglish ?? this.nameEnglish,
      description: description ?? this.description,
      identificationHint: identificationHint ?? this.identificationHint,
      faoClassDefault: faoClassDefault ?? this.faoClassDefault,
      citationKey: citationKey ?? this.citationKey,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nameDari.present) {
      map['name_dari'] = Variable<String>(nameDari.value);
    }
    if (namePashto.present) {
      map['name_pashto'] = Variable<String>(namePashto.value);
    }
    if (nameEnglish.present) {
      map['name_english'] = Variable<String>(nameEnglish.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (identificationHint.present) {
      map['identification_hint'] = Variable<String>(identificationHint.value);
    }
    if (faoClassDefault.present) {
      map['fao_class_default'] = Variable<String>(faoClassDefault.value);
    }
    if (citationKey.present) {
      map['citation_key'] = Variable<String>(citationKey.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SoilTypesSimpleCompanion(')
          ..write('id: $id, ')
          ..write('nameDari: $nameDari, ')
          ..write('namePashto: $namePashto, ')
          ..write('nameEnglish: $nameEnglish, ')
          ..write('description: $description, ')
          ..write('identificationHint: $identificationHint, ')
          ..write('faoClassDefault: $faoClassDefault, ')
          ..write('citationKey: $citationKey')
          ..write(')'))
        .toString();
  }
}

class $SoilFaoClassesTable extends SoilFaoClasses
    with TableInfo<$SoilFaoClassesTable, SoilFaoClassRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SoilFaoClassesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _faoClassCodeMeta = const VerificationMeta(
    'faoClassCode',
  );
  @override
  late final GeneratedColumn<String> faoClassCode = GeneratedColumn<String>(
    'fao_class_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _faoClassNameMeta = const VerificationMeta(
    'faoClassName',
  );
  @override
  late final GeneratedColumn<String> faoClassName = GeneratedColumn<String>(
    'fao_class_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _citationKeyMeta = const VerificationMeta(
    'citationKey',
  );
  @override
  late final GeneratedColumn<String> citationKey = GeneratedColumn<String>(
    'citation_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('fao_2020_soil_atlas'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    faoClassCode,
    faoClassName,
    description,
    citationKey,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'soil_fao_classes';
  @override
  VerificationContext validateIntegrity(
    Insertable<SoilFaoClassRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('fao_class_code')) {
      context.handle(
        _faoClassCodeMeta,
        faoClassCode.isAcceptableOrUnknown(
          data['fao_class_code']!,
          _faoClassCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_faoClassCodeMeta);
    }
    if (data.containsKey('fao_class_name')) {
      context.handle(
        _faoClassNameMeta,
        faoClassName.isAcceptableOrUnknown(
          data['fao_class_name']!,
          _faoClassNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_faoClassNameMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('citation_key')) {
      context.handle(
        _citationKeyMeta,
        citationKey.isAcceptableOrUnknown(
          data['citation_key']!,
          _citationKeyMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SoilFaoClassRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SoilFaoClassRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      faoClassCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fao_class_code'],
      )!,
      faoClassName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fao_class_name'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      citationKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}citation_key'],
      )!,
    );
  }

  @override
  $SoilFaoClassesTable createAlias(String alias) {
    return $SoilFaoClassesTable(attachedDatabase, alias);
  }
}

class SoilFaoClassRow extends DataClass implements Insertable<SoilFaoClassRow> {
  final int id;
  final String faoClassCode;
  final String faoClassName;
  final String? description;
  final String citationKey;
  const SoilFaoClassRow({
    required this.id,
    required this.faoClassCode,
    required this.faoClassName,
    this.description,
    required this.citationKey,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['fao_class_code'] = Variable<String>(faoClassCode);
    map['fao_class_name'] = Variable<String>(faoClassName);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    map['citation_key'] = Variable<String>(citationKey);
    return map;
  }

  SoilFaoClassesCompanion toCompanion(bool nullToAbsent) {
    return SoilFaoClassesCompanion(
      id: Value(id),
      faoClassCode: Value(faoClassCode),
      faoClassName: Value(faoClassName),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      citationKey: Value(citationKey),
    );
  }

  factory SoilFaoClassRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SoilFaoClassRow(
      id: serializer.fromJson<int>(json['id']),
      faoClassCode: serializer.fromJson<String>(json['faoClassCode']),
      faoClassName: serializer.fromJson<String>(json['faoClassName']),
      description: serializer.fromJson<String?>(json['description']),
      citationKey: serializer.fromJson<String>(json['citationKey']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'faoClassCode': serializer.toJson<String>(faoClassCode),
      'faoClassName': serializer.toJson<String>(faoClassName),
      'description': serializer.toJson<String?>(description),
      'citationKey': serializer.toJson<String>(citationKey),
    };
  }

  SoilFaoClassRow copyWith({
    int? id,
    String? faoClassCode,
    String? faoClassName,
    Value<String?> description = const Value.absent(),
    String? citationKey,
  }) => SoilFaoClassRow(
    id: id ?? this.id,
    faoClassCode: faoClassCode ?? this.faoClassCode,
    faoClassName: faoClassName ?? this.faoClassName,
    description: description.present ? description.value : this.description,
    citationKey: citationKey ?? this.citationKey,
  );
  SoilFaoClassRow copyWithCompanion(SoilFaoClassesCompanion data) {
    return SoilFaoClassRow(
      id: data.id.present ? data.id.value : this.id,
      faoClassCode: data.faoClassCode.present
          ? data.faoClassCode.value
          : this.faoClassCode,
      faoClassName: data.faoClassName.present
          ? data.faoClassName.value
          : this.faoClassName,
      description: data.description.present
          ? data.description.value
          : this.description,
      citationKey: data.citationKey.present
          ? data.citationKey.value
          : this.citationKey,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SoilFaoClassRow(')
          ..write('id: $id, ')
          ..write('faoClassCode: $faoClassCode, ')
          ..write('faoClassName: $faoClassName, ')
          ..write('description: $description, ')
          ..write('citationKey: $citationKey')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, faoClassCode, faoClassName, description, citationKey);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SoilFaoClassRow &&
          other.id == this.id &&
          other.faoClassCode == this.faoClassCode &&
          other.faoClassName == this.faoClassName &&
          other.description == this.description &&
          other.citationKey == this.citationKey);
}

class SoilFaoClassesCompanion extends UpdateCompanion<SoilFaoClassRow> {
  final Value<int> id;
  final Value<String> faoClassCode;
  final Value<String> faoClassName;
  final Value<String?> description;
  final Value<String> citationKey;
  const SoilFaoClassesCompanion({
    this.id = const Value.absent(),
    this.faoClassCode = const Value.absent(),
    this.faoClassName = const Value.absent(),
    this.description = const Value.absent(),
    this.citationKey = const Value.absent(),
  });
  SoilFaoClassesCompanion.insert({
    this.id = const Value.absent(),
    required String faoClassCode,
    required String faoClassName,
    this.description = const Value.absent(),
    this.citationKey = const Value.absent(),
  }) : faoClassCode = Value(faoClassCode),
       faoClassName = Value(faoClassName);
  static Insertable<SoilFaoClassRow> custom({
    Expression<int>? id,
    Expression<String>? faoClassCode,
    Expression<String>? faoClassName,
    Expression<String>? description,
    Expression<String>? citationKey,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (faoClassCode != null) 'fao_class_code': faoClassCode,
      if (faoClassName != null) 'fao_class_name': faoClassName,
      if (description != null) 'description': description,
      if (citationKey != null) 'citation_key': citationKey,
    });
  }

  SoilFaoClassesCompanion copyWith({
    Value<int>? id,
    Value<String>? faoClassCode,
    Value<String>? faoClassName,
    Value<String?>? description,
    Value<String>? citationKey,
  }) {
    return SoilFaoClassesCompanion(
      id: id ?? this.id,
      faoClassCode: faoClassCode ?? this.faoClassCode,
      faoClassName: faoClassName ?? this.faoClassName,
      description: description ?? this.description,
      citationKey: citationKey ?? this.citationKey,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (faoClassCode.present) {
      map['fao_class_code'] = Variable<String>(faoClassCode.value);
    }
    if (faoClassName.present) {
      map['fao_class_name'] = Variable<String>(faoClassName.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (citationKey.present) {
      map['citation_key'] = Variable<String>(citationKey.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SoilFaoClassesCompanion(')
          ..write('id: $id, ')
          ..write('faoClassCode: $faoClassCode, ')
          ..write('faoClassName: $faoClassName, ')
          ..write('description: $description, ')
          ..write('citationKey: $citationKey')
          ..write(')'))
        .toString();
  }
}

class $SoilSimpleToFaoTable extends SoilSimpleToFao
    with TableInfo<$SoilSimpleToFaoTable, SoilSimpleToFaoRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SoilSimpleToFaoTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _soilSimpleIdMeta = const VerificationMeta(
    'soilSimpleId',
  );
  @override
  late final GeneratedColumn<int> soilSimpleId = GeneratedColumn<int>(
    'soil_simple_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES soil_types_simple (id)',
    ),
  );
  static const VerificationMeta _faoClassIdMeta = const VerificationMeta(
    'faoClassId',
  );
  @override
  late final GeneratedColumn<int> faoClassId = GeneratedColumn<int>(
    'fao_class_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES soil_fao_classes (id)',
    ),
  );
  static const VerificationMeta _prevalenceNoteMeta = const VerificationMeta(
    'prevalenceNote',
  );
  @override
  late final GeneratedColumn<String> prevalenceNote = GeneratedColumn<String>(
    'prevalence_note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    soilSimpleId,
    faoClassId,
    prevalenceNote,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'soil_simple_to_fao';
  @override
  VerificationContext validateIntegrity(
    Insertable<SoilSimpleToFaoRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('soil_simple_id')) {
      context.handle(
        _soilSimpleIdMeta,
        soilSimpleId.isAcceptableOrUnknown(
          data['soil_simple_id']!,
          _soilSimpleIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_soilSimpleIdMeta);
    }
    if (data.containsKey('fao_class_id')) {
      context.handle(
        _faoClassIdMeta,
        faoClassId.isAcceptableOrUnknown(
          data['fao_class_id']!,
          _faoClassIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_faoClassIdMeta);
    }
    if (data.containsKey('prevalence_note')) {
      context.handle(
        _prevalenceNoteMeta,
        prevalenceNote.isAcceptableOrUnknown(
          data['prevalence_note']!,
          _prevalenceNoteMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {soilSimpleId, faoClassId};
  @override
  SoilSimpleToFaoRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SoilSimpleToFaoRow(
      soilSimpleId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}soil_simple_id'],
      )!,
      faoClassId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}fao_class_id'],
      )!,
      prevalenceNote: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}prevalence_note'],
      ),
    );
  }

  @override
  $SoilSimpleToFaoTable createAlias(String alias) {
    return $SoilSimpleToFaoTable(attachedDatabase, alias);
  }
}

class SoilSimpleToFaoRow extends DataClass
    implements Insertable<SoilSimpleToFaoRow> {
  final int soilSimpleId;
  final int faoClassId;
  final String? prevalenceNote;
  const SoilSimpleToFaoRow({
    required this.soilSimpleId,
    required this.faoClassId,
    this.prevalenceNote,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['soil_simple_id'] = Variable<int>(soilSimpleId);
    map['fao_class_id'] = Variable<int>(faoClassId);
    if (!nullToAbsent || prevalenceNote != null) {
      map['prevalence_note'] = Variable<String>(prevalenceNote);
    }
    return map;
  }

  SoilSimpleToFaoCompanion toCompanion(bool nullToAbsent) {
    return SoilSimpleToFaoCompanion(
      soilSimpleId: Value(soilSimpleId),
      faoClassId: Value(faoClassId),
      prevalenceNote: prevalenceNote == null && nullToAbsent
          ? const Value.absent()
          : Value(prevalenceNote),
    );
  }

  factory SoilSimpleToFaoRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SoilSimpleToFaoRow(
      soilSimpleId: serializer.fromJson<int>(json['soilSimpleId']),
      faoClassId: serializer.fromJson<int>(json['faoClassId']),
      prevalenceNote: serializer.fromJson<String?>(json['prevalenceNote']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'soilSimpleId': serializer.toJson<int>(soilSimpleId),
      'faoClassId': serializer.toJson<int>(faoClassId),
      'prevalenceNote': serializer.toJson<String?>(prevalenceNote),
    };
  }

  SoilSimpleToFaoRow copyWith({
    int? soilSimpleId,
    int? faoClassId,
    Value<String?> prevalenceNote = const Value.absent(),
  }) => SoilSimpleToFaoRow(
    soilSimpleId: soilSimpleId ?? this.soilSimpleId,
    faoClassId: faoClassId ?? this.faoClassId,
    prevalenceNote: prevalenceNote.present
        ? prevalenceNote.value
        : this.prevalenceNote,
  );
  SoilSimpleToFaoRow copyWithCompanion(SoilSimpleToFaoCompanion data) {
    return SoilSimpleToFaoRow(
      soilSimpleId: data.soilSimpleId.present
          ? data.soilSimpleId.value
          : this.soilSimpleId,
      faoClassId: data.faoClassId.present
          ? data.faoClassId.value
          : this.faoClassId,
      prevalenceNote: data.prevalenceNote.present
          ? data.prevalenceNote.value
          : this.prevalenceNote,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SoilSimpleToFaoRow(')
          ..write('soilSimpleId: $soilSimpleId, ')
          ..write('faoClassId: $faoClassId, ')
          ..write('prevalenceNote: $prevalenceNote')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(soilSimpleId, faoClassId, prevalenceNote);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SoilSimpleToFaoRow &&
          other.soilSimpleId == this.soilSimpleId &&
          other.faoClassId == this.faoClassId &&
          other.prevalenceNote == this.prevalenceNote);
}

class SoilSimpleToFaoCompanion extends UpdateCompanion<SoilSimpleToFaoRow> {
  final Value<int> soilSimpleId;
  final Value<int> faoClassId;
  final Value<String?> prevalenceNote;
  final Value<int> rowid;
  const SoilSimpleToFaoCompanion({
    this.soilSimpleId = const Value.absent(),
    this.faoClassId = const Value.absent(),
    this.prevalenceNote = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SoilSimpleToFaoCompanion.insert({
    required int soilSimpleId,
    required int faoClassId,
    this.prevalenceNote = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : soilSimpleId = Value(soilSimpleId),
       faoClassId = Value(faoClassId);
  static Insertable<SoilSimpleToFaoRow> custom({
    Expression<int>? soilSimpleId,
    Expression<int>? faoClassId,
    Expression<String>? prevalenceNote,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (soilSimpleId != null) 'soil_simple_id': soilSimpleId,
      if (faoClassId != null) 'fao_class_id': faoClassId,
      if (prevalenceNote != null) 'prevalence_note': prevalenceNote,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SoilSimpleToFaoCompanion copyWith({
    Value<int>? soilSimpleId,
    Value<int>? faoClassId,
    Value<String?>? prevalenceNote,
    Value<int>? rowid,
  }) {
    return SoilSimpleToFaoCompanion(
      soilSimpleId: soilSimpleId ?? this.soilSimpleId,
      faoClassId: faoClassId ?? this.faoClassId,
      prevalenceNote: prevalenceNote ?? this.prevalenceNote,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (soilSimpleId.present) {
      map['soil_simple_id'] = Variable<int>(soilSimpleId.value);
    }
    if (faoClassId.present) {
      map['fao_class_id'] = Variable<int>(faoClassId.value);
    }
    if (prevalenceNote.present) {
      map['prevalence_note'] = Variable<String>(prevalenceNote.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SoilSimpleToFaoCompanion(')
          ..write('soilSimpleId: $soilSimpleId, ')
          ..write('faoClassId: $faoClassId, ')
          ..write('prevalenceNote: $prevalenceNote, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SoilFertilizerAdjustmentsTable extends SoilFertilizerAdjustments
    with
        TableInfo<
          $SoilFertilizerAdjustmentsTable,
          SoilFertilizerAdjustmentRow
        > {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SoilFertilizerAdjustmentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _soilSimpleIdMeta = const VerificationMeta(
    'soilSimpleId',
  );
  @override
  late final GeneratedColumn<int> soilSimpleId = GeneratedColumn<int>(
    'soil_simple_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES soil_types_simple (id)',
    ),
  );
  static const VerificationMeta _ureaMultiplierMeta = const VerificationMeta(
    'ureaMultiplier',
  );
  @override
  late final GeneratedColumn<double> ureaMultiplier = GeneratedColumn<double>(
    'urea_multiplier',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _dapMultiplierMeta = const VerificationMeta(
    'dapMultiplier',
  );
  @override
  late final GeneratedColumn<double> dapMultiplier = GeneratedColumn<double>(
    'dap_multiplier',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _organicMultiplierMeta = const VerificationMeta(
    'organicMultiplier',
  );
  @override
  late final GeneratedColumn<double> organicMultiplier =
      GeneratedColumn<double>(
        'organic_multiplier',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(1),
      );
  static const VerificationMeta _rationaleKeyMeta = const VerificationMeta(
    'rationaleKey',
  );
  @override
  late final GeneratedColumn<String> rationaleKey = GeneratedColumn<String>(
    'rationale_key',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _citationKeyMeta = const VerificationMeta(
    'citationKey',
  );
  @override
  late final GeneratedColumn<String> citationKey = GeneratedColumn<String>(
    'citation_key',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _requiresExpertReviewMeta =
      const VerificationMeta('requiresExpertReview');
  @override
  late final GeneratedColumn<int> requiresExpertReview = GeneratedColumn<int>(
    'requires_expert_review',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  @override
  List<GeneratedColumn> get $columns => [
    soilSimpleId,
    ureaMultiplier,
    dapMultiplier,
    organicMultiplier,
    rationaleKey,
    citationKey,
    requiresExpertReview,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'soil_fertilizer_adjustments';
  @override
  VerificationContext validateIntegrity(
    Insertable<SoilFertilizerAdjustmentRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('soil_simple_id')) {
      context.handle(
        _soilSimpleIdMeta,
        soilSimpleId.isAcceptableOrUnknown(
          data['soil_simple_id']!,
          _soilSimpleIdMeta,
        ),
      );
    }
    if (data.containsKey('urea_multiplier')) {
      context.handle(
        _ureaMultiplierMeta,
        ureaMultiplier.isAcceptableOrUnknown(
          data['urea_multiplier']!,
          _ureaMultiplierMeta,
        ),
      );
    }
    if (data.containsKey('dap_multiplier')) {
      context.handle(
        _dapMultiplierMeta,
        dapMultiplier.isAcceptableOrUnknown(
          data['dap_multiplier']!,
          _dapMultiplierMeta,
        ),
      );
    }
    if (data.containsKey('organic_multiplier')) {
      context.handle(
        _organicMultiplierMeta,
        organicMultiplier.isAcceptableOrUnknown(
          data['organic_multiplier']!,
          _organicMultiplierMeta,
        ),
      );
    }
    if (data.containsKey('rationale_key')) {
      context.handle(
        _rationaleKeyMeta,
        rationaleKey.isAcceptableOrUnknown(
          data['rationale_key']!,
          _rationaleKeyMeta,
        ),
      );
    }
    if (data.containsKey('citation_key')) {
      context.handle(
        _citationKeyMeta,
        citationKey.isAcceptableOrUnknown(
          data['citation_key']!,
          _citationKeyMeta,
        ),
      );
    }
    if (data.containsKey('requires_expert_review')) {
      context.handle(
        _requiresExpertReviewMeta,
        requiresExpertReview.isAcceptableOrUnknown(
          data['requires_expert_review']!,
          _requiresExpertReviewMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {soilSimpleId};
  @override
  SoilFertilizerAdjustmentRow map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SoilFertilizerAdjustmentRow(
      soilSimpleId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}soil_simple_id'],
      )!,
      ureaMultiplier: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}urea_multiplier'],
      )!,
      dapMultiplier: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}dap_multiplier'],
      )!,
      organicMultiplier: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}organic_multiplier'],
      )!,
      rationaleKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rationale_key'],
      ),
      citationKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}citation_key'],
      ),
      requiresExpertReview: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}requires_expert_review'],
      )!,
    );
  }

  @override
  $SoilFertilizerAdjustmentsTable createAlias(String alias) {
    return $SoilFertilizerAdjustmentsTable(attachedDatabase, alias);
  }
}

class SoilFertilizerAdjustmentRow extends DataClass
    implements Insertable<SoilFertilizerAdjustmentRow> {
  final int soilSimpleId;
  final double ureaMultiplier;
  final double dapMultiplier;
  final double organicMultiplier;
  final String? rationaleKey;
  final String? citationKey;
  final int requiresExpertReview;
  const SoilFertilizerAdjustmentRow({
    required this.soilSimpleId,
    required this.ureaMultiplier,
    required this.dapMultiplier,
    required this.organicMultiplier,
    this.rationaleKey,
    this.citationKey,
    required this.requiresExpertReview,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['soil_simple_id'] = Variable<int>(soilSimpleId);
    map['urea_multiplier'] = Variable<double>(ureaMultiplier);
    map['dap_multiplier'] = Variable<double>(dapMultiplier);
    map['organic_multiplier'] = Variable<double>(organicMultiplier);
    if (!nullToAbsent || rationaleKey != null) {
      map['rationale_key'] = Variable<String>(rationaleKey);
    }
    if (!nullToAbsent || citationKey != null) {
      map['citation_key'] = Variable<String>(citationKey);
    }
    map['requires_expert_review'] = Variable<int>(requiresExpertReview);
    return map;
  }

  SoilFertilizerAdjustmentsCompanion toCompanion(bool nullToAbsent) {
    return SoilFertilizerAdjustmentsCompanion(
      soilSimpleId: Value(soilSimpleId),
      ureaMultiplier: Value(ureaMultiplier),
      dapMultiplier: Value(dapMultiplier),
      organicMultiplier: Value(organicMultiplier),
      rationaleKey: rationaleKey == null && nullToAbsent
          ? const Value.absent()
          : Value(rationaleKey),
      citationKey: citationKey == null && nullToAbsent
          ? const Value.absent()
          : Value(citationKey),
      requiresExpertReview: Value(requiresExpertReview),
    );
  }

  factory SoilFertilizerAdjustmentRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SoilFertilizerAdjustmentRow(
      soilSimpleId: serializer.fromJson<int>(json['soilSimpleId']),
      ureaMultiplier: serializer.fromJson<double>(json['ureaMultiplier']),
      dapMultiplier: serializer.fromJson<double>(json['dapMultiplier']),
      organicMultiplier: serializer.fromJson<double>(json['organicMultiplier']),
      rationaleKey: serializer.fromJson<String?>(json['rationaleKey']),
      citationKey: serializer.fromJson<String?>(json['citationKey']),
      requiresExpertReview: serializer.fromJson<int>(
        json['requiresExpertReview'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'soilSimpleId': serializer.toJson<int>(soilSimpleId),
      'ureaMultiplier': serializer.toJson<double>(ureaMultiplier),
      'dapMultiplier': serializer.toJson<double>(dapMultiplier),
      'organicMultiplier': serializer.toJson<double>(organicMultiplier),
      'rationaleKey': serializer.toJson<String?>(rationaleKey),
      'citationKey': serializer.toJson<String?>(citationKey),
      'requiresExpertReview': serializer.toJson<int>(requiresExpertReview),
    };
  }

  SoilFertilizerAdjustmentRow copyWith({
    int? soilSimpleId,
    double? ureaMultiplier,
    double? dapMultiplier,
    double? organicMultiplier,
    Value<String?> rationaleKey = const Value.absent(),
    Value<String?> citationKey = const Value.absent(),
    int? requiresExpertReview,
  }) => SoilFertilizerAdjustmentRow(
    soilSimpleId: soilSimpleId ?? this.soilSimpleId,
    ureaMultiplier: ureaMultiplier ?? this.ureaMultiplier,
    dapMultiplier: dapMultiplier ?? this.dapMultiplier,
    organicMultiplier: organicMultiplier ?? this.organicMultiplier,
    rationaleKey: rationaleKey.present ? rationaleKey.value : this.rationaleKey,
    citationKey: citationKey.present ? citationKey.value : this.citationKey,
    requiresExpertReview: requiresExpertReview ?? this.requiresExpertReview,
  );
  SoilFertilizerAdjustmentRow copyWithCompanion(
    SoilFertilizerAdjustmentsCompanion data,
  ) {
    return SoilFertilizerAdjustmentRow(
      soilSimpleId: data.soilSimpleId.present
          ? data.soilSimpleId.value
          : this.soilSimpleId,
      ureaMultiplier: data.ureaMultiplier.present
          ? data.ureaMultiplier.value
          : this.ureaMultiplier,
      dapMultiplier: data.dapMultiplier.present
          ? data.dapMultiplier.value
          : this.dapMultiplier,
      organicMultiplier: data.organicMultiplier.present
          ? data.organicMultiplier.value
          : this.organicMultiplier,
      rationaleKey: data.rationaleKey.present
          ? data.rationaleKey.value
          : this.rationaleKey,
      citationKey: data.citationKey.present
          ? data.citationKey.value
          : this.citationKey,
      requiresExpertReview: data.requiresExpertReview.present
          ? data.requiresExpertReview.value
          : this.requiresExpertReview,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SoilFertilizerAdjustmentRow(')
          ..write('soilSimpleId: $soilSimpleId, ')
          ..write('ureaMultiplier: $ureaMultiplier, ')
          ..write('dapMultiplier: $dapMultiplier, ')
          ..write('organicMultiplier: $organicMultiplier, ')
          ..write('rationaleKey: $rationaleKey, ')
          ..write('citationKey: $citationKey, ')
          ..write('requiresExpertReview: $requiresExpertReview')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    soilSimpleId,
    ureaMultiplier,
    dapMultiplier,
    organicMultiplier,
    rationaleKey,
    citationKey,
    requiresExpertReview,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SoilFertilizerAdjustmentRow &&
          other.soilSimpleId == this.soilSimpleId &&
          other.ureaMultiplier == this.ureaMultiplier &&
          other.dapMultiplier == this.dapMultiplier &&
          other.organicMultiplier == this.organicMultiplier &&
          other.rationaleKey == this.rationaleKey &&
          other.citationKey == this.citationKey &&
          other.requiresExpertReview == this.requiresExpertReview);
}

class SoilFertilizerAdjustmentsCompanion
    extends UpdateCompanion<SoilFertilizerAdjustmentRow> {
  final Value<int> soilSimpleId;
  final Value<double> ureaMultiplier;
  final Value<double> dapMultiplier;
  final Value<double> organicMultiplier;
  final Value<String?> rationaleKey;
  final Value<String?> citationKey;
  final Value<int> requiresExpertReview;
  const SoilFertilizerAdjustmentsCompanion({
    this.soilSimpleId = const Value.absent(),
    this.ureaMultiplier = const Value.absent(),
    this.dapMultiplier = const Value.absent(),
    this.organicMultiplier = const Value.absent(),
    this.rationaleKey = const Value.absent(),
    this.citationKey = const Value.absent(),
    this.requiresExpertReview = const Value.absent(),
  });
  SoilFertilizerAdjustmentsCompanion.insert({
    this.soilSimpleId = const Value.absent(),
    this.ureaMultiplier = const Value.absent(),
    this.dapMultiplier = const Value.absent(),
    this.organicMultiplier = const Value.absent(),
    this.rationaleKey = const Value.absent(),
    this.citationKey = const Value.absent(),
    this.requiresExpertReview = const Value.absent(),
  });
  static Insertable<SoilFertilizerAdjustmentRow> custom({
    Expression<int>? soilSimpleId,
    Expression<double>? ureaMultiplier,
    Expression<double>? dapMultiplier,
    Expression<double>? organicMultiplier,
    Expression<String>? rationaleKey,
    Expression<String>? citationKey,
    Expression<int>? requiresExpertReview,
  }) {
    return RawValuesInsertable({
      if (soilSimpleId != null) 'soil_simple_id': soilSimpleId,
      if (ureaMultiplier != null) 'urea_multiplier': ureaMultiplier,
      if (dapMultiplier != null) 'dap_multiplier': dapMultiplier,
      if (organicMultiplier != null) 'organic_multiplier': organicMultiplier,
      if (rationaleKey != null) 'rationale_key': rationaleKey,
      if (citationKey != null) 'citation_key': citationKey,
      if (requiresExpertReview != null)
        'requires_expert_review': requiresExpertReview,
    });
  }

  SoilFertilizerAdjustmentsCompanion copyWith({
    Value<int>? soilSimpleId,
    Value<double>? ureaMultiplier,
    Value<double>? dapMultiplier,
    Value<double>? organicMultiplier,
    Value<String?>? rationaleKey,
    Value<String?>? citationKey,
    Value<int>? requiresExpertReview,
  }) {
    return SoilFertilizerAdjustmentsCompanion(
      soilSimpleId: soilSimpleId ?? this.soilSimpleId,
      ureaMultiplier: ureaMultiplier ?? this.ureaMultiplier,
      dapMultiplier: dapMultiplier ?? this.dapMultiplier,
      organicMultiplier: organicMultiplier ?? this.organicMultiplier,
      rationaleKey: rationaleKey ?? this.rationaleKey,
      citationKey: citationKey ?? this.citationKey,
      requiresExpertReview: requiresExpertReview ?? this.requiresExpertReview,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (soilSimpleId.present) {
      map['soil_simple_id'] = Variable<int>(soilSimpleId.value);
    }
    if (ureaMultiplier.present) {
      map['urea_multiplier'] = Variable<double>(ureaMultiplier.value);
    }
    if (dapMultiplier.present) {
      map['dap_multiplier'] = Variable<double>(dapMultiplier.value);
    }
    if (organicMultiplier.present) {
      map['organic_multiplier'] = Variable<double>(organicMultiplier.value);
    }
    if (rationaleKey.present) {
      map['rationale_key'] = Variable<String>(rationaleKey.value);
    }
    if (citationKey.present) {
      map['citation_key'] = Variable<String>(citationKey.value);
    }
    if (requiresExpertReview.present) {
      map['requires_expert_review'] = Variable<int>(requiresExpertReview.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SoilFertilizerAdjustmentsCompanion(')
          ..write('soilSimpleId: $soilSimpleId, ')
          ..write('ureaMultiplier: $ureaMultiplier, ')
          ..write('dapMultiplier: $dapMultiplier, ')
          ..write('organicMultiplier: $organicMultiplier, ')
          ..write('rationaleKey: $rationaleKey, ')
          ..write('citationKey: $citationKey, ')
          ..write('requiresExpertReview: $requiresExpertReview')
          ..write(')'))
        .toString();
  }
}

class $RotationPrinciplesTable extends RotationPrinciples
    with TableInfo<$RotationPrinciplesTable, RotationPrincipleRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RotationPrinciplesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _principleKeyMeta = const VerificationMeta(
    'principleKey',
  );
  @override
  late final GeneratedColumn<String> principleKey = GeneratedColumn<String>(
    'principle_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _descriptionEnMeta = const VerificationMeta(
    'descriptionEn',
  );
  @override
  late final GeneratedColumn<String> descriptionEn = GeneratedColumn<String>(
    'description_en',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scoreMeta = const VerificationMeta('score');
  @override
  late final GeneratedColumn<int> score = GeneratedColumn<int>(
    'score',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _citationKeyMeta = const VerificationMeta(
    'citationKey',
  );
  @override
  late final GeneratedColumn<String> citationKey = GeneratedColumn<String>(
    'citation_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    principleKey,
    descriptionEn,
    score,
    citationKey,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'rotation_principles';
  @override
  VerificationContext validateIntegrity(
    Insertable<RotationPrincipleRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('principle_key')) {
      context.handle(
        _principleKeyMeta,
        principleKey.isAcceptableOrUnknown(
          data['principle_key']!,
          _principleKeyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_principleKeyMeta);
    }
    if (data.containsKey('description_en')) {
      context.handle(
        _descriptionEnMeta,
        descriptionEn.isAcceptableOrUnknown(
          data['description_en']!,
          _descriptionEnMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionEnMeta);
    }
    if (data.containsKey('score')) {
      context.handle(
        _scoreMeta,
        score.isAcceptableOrUnknown(data['score']!, _scoreMeta),
      );
    } else if (isInserting) {
      context.missing(_scoreMeta);
    }
    if (data.containsKey('citation_key')) {
      context.handle(
        _citationKeyMeta,
        citationKey.isAcceptableOrUnknown(
          data['citation_key']!,
          _citationKeyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_citationKeyMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RotationPrincipleRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RotationPrincipleRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      principleKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}principle_key'],
      )!,
      descriptionEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description_en'],
      )!,
      score: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}score'],
      )!,
      citationKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}citation_key'],
      )!,
    );
  }

  @override
  $RotationPrinciplesTable createAlias(String alias) {
    return $RotationPrinciplesTable(attachedDatabase, alias);
  }
}

class RotationPrincipleRow extends DataClass
    implements Insertable<RotationPrincipleRow> {
  final int id;
  final String principleKey;
  final String descriptionEn;
  final int score;
  final String citationKey;
  const RotationPrincipleRow({
    required this.id,
    required this.principleKey,
    required this.descriptionEn,
    required this.score,
    required this.citationKey,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['principle_key'] = Variable<String>(principleKey);
    map['description_en'] = Variable<String>(descriptionEn);
    map['score'] = Variable<int>(score);
    map['citation_key'] = Variable<String>(citationKey);
    return map;
  }

  RotationPrinciplesCompanion toCompanion(bool nullToAbsent) {
    return RotationPrinciplesCompanion(
      id: Value(id),
      principleKey: Value(principleKey),
      descriptionEn: Value(descriptionEn),
      score: Value(score),
      citationKey: Value(citationKey),
    );
  }

  factory RotationPrincipleRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RotationPrincipleRow(
      id: serializer.fromJson<int>(json['id']),
      principleKey: serializer.fromJson<String>(json['principleKey']),
      descriptionEn: serializer.fromJson<String>(json['descriptionEn']),
      score: serializer.fromJson<int>(json['score']),
      citationKey: serializer.fromJson<String>(json['citationKey']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'principleKey': serializer.toJson<String>(principleKey),
      'descriptionEn': serializer.toJson<String>(descriptionEn),
      'score': serializer.toJson<int>(score),
      'citationKey': serializer.toJson<String>(citationKey),
    };
  }

  RotationPrincipleRow copyWith({
    int? id,
    String? principleKey,
    String? descriptionEn,
    int? score,
    String? citationKey,
  }) => RotationPrincipleRow(
    id: id ?? this.id,
    principleKey: principleKey ?? this.principleKey,
    descriptionEn: descriptionEn ?? this.descriptionEn,
    score: score ?? this.score,
    citationKey: citationKey ?? this.citationKey,
  );
  RotationPrincipleRow copyWithCompanion(RotationPrinciplesCompanion data) {
    return RotationPrincipleRow(
      id: data.id.present ? data.id.value : this.id,
      principleKey: data.principleKey.present
          ? data.principleKey.value
          : this.principleKey,
      descriptionEn: data.descriptionEn.present
          ? data.descriptionEn.value
          : this.descriptionEn,
      score: data.score.present ? data.score.value : this.score,
      citationKey: data.citationKey.present
          ? data.citationKey.value
          : this.citationKey,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RotationPrincipleRow(')
          ..write('id: $id, ')
          ..write('principleKey: $principleKey, ')
          ..write('descriptionEn: $descriptionEn, ')
          ..write('score: $score, ')
          ..write('citationKey: $citationKey')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, principleKey, descriptionEn, score, citationKey);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RotationPrincipleRow &&
          other.id == this.id &&
          other.principleKey == this.principleKey &&
          other.descriptionEn == this.descriptionEn &&
          other.score == this.score &&
          other.citationKey == this.citationKey);
}

class RotationPrinciplesCompanion
    extends UpdateCompanion<RotationPrincipleRow> {
  final Value<int> id;
  final Value<String> principleKey;
  final Value<String> descriptionEn;
  final Value<int> score;
  final Value<String> citationKey;
  const RotationPrinciplesCompanion({
    this.id = const Value.absent(),
    this.principleKey = const Value.absent(),
    this.descriptionEn = const Value.absent(),
    this.score = const Value.absent(),
    this.citationKey = const Value.absent(),
  });
  RotationPrinciplesCompanion.insert({
    this.id = const Value.absent(),
    required String principleKey,
    required String descriptionEn,
    required int score,
    required String citationKey,
  }) : principleKey = Value(principleKey),
       descriptionEn = Value(descriptionEn),
       score = Value(score),
       citationKey = Value(citationKey);
  static Insertable<RotationPrincipleRow> custom({
    Expression<int>? id,
    Expression<String>? principleKey,
    Expression<String>? descriptionEn,
    Expression<int>? score,
    Expression<String>? citationKey,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (principleKey != null) 'principle_key': principleKey,
      if (descriptionEn != null) 'description_en': descriptionEn,
      if (score != null) 'score': score,
      if (citationKey != null) 'citation_key': citationKey,
    });
  }

  RotationPrinciplesCompanion copyWith({
    Value<int>? id,
    Value<String>? principleKey,
    Value<String>? descriptionEn,
    Value<int>? score,
    Value<String>? citationKey,
  }) {
    return RotationPrinciplesCompanion(
      id: id ?? this.id,
      principleKey: principleKey ?? this.principleKey,
      descriptionEn: descriptionEn ?? this.descriptionEn,
      score: score ?? this.score,
      citationKey: citationKey ?? this.citationKey,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (principleKey.present) {
      map['principle_key'] = Variable<String>(principleKey.value);
    }
    if (descriptionEn.present) {
      map['description_en'] = Variable<String>(descriptionEn.value);
    }
    if (score.present) {
      map['score'] = Variable<int>(score.value);
    }
    if (citationKey.present) {
      map['citation_key'] = Variable<String>(citationKey.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RotationPrinciplesCompanion(')
          ..write('id: $id, ')
          ..write('principleKey: $principleKey, ')
          ..write('descriptionEn: $descriptionEn, ')
          ..write('score: $score, ')
          ..write('citationKey: $citationKey')
          ..write(')'))
        .toString();
  }
}

class $CropRotationCompatTable extends CropRotationCompat
    with TableInfo<$CropRotationCompatTable, CropRotationCompatRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CropRotationCompatTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _predecessorCropIdMeta = const VerificationMeta(
    'predecessorCropId',
  );
  @override
  late final GeneratedColumn<int> predecessorCropId = GeneratedColumn<int>(
    'predecessor_crop_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES crops (crop_id)',
    ),
  );
  static const VerificationMeta _successorCropIdMeta = const VerificationMeta(
    'successorCropId',
  );
  @override
  late final GeneratedColumn<int> successorCropId = GeneratedColumn<int>(
    'successor_crop_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES crops (crop_id)',
    ),
  );
  static const VerificationMeta _scoreMeta = const VerificationMeta('score');
  @override
  late final GeneratedColumn<int> score = GeneratedColumn<int>(
    'score',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (score BETWEEN -2 AND 2)',
  );
  static const VerificationMeta _reasonKeyMeta = const VerificationMeta(
    'reasonKey',
  );
  @override
  late final GeneratedColumn<String> reasonKey = GeneratedColumn<String>(
    'reason_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _citationKeyMeta = const VerificationMeta(
    'citationKey',
  );
  @override
  late final GeneratedColumn<String> citationKey = GeneratedColumn<String>(
    'citation_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _requiresExpertReviewMeta =
      const VerificationMeta('requiresExpertReview');
  @override
  late final GeneratedColumn<int> requiresExpertReview = GeneratedColumn<int>(
    'requires_expert_review',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  @override
  List<GeneratedColumn> get $columns => [
    predecessorCropId,
    successorCropId,
    score,
    reasonKey,
    citationKey,
    requiresExpertReview,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'crop_rotation_compat';
  @override
  VerificationContext validateIntegrity(
    Insertable<CropRotationCompatRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('predecessor_crop_id')) {
      context.handle(
        _predecessorCropIdMeta,
        predecessorCropId.isAcceptableOrUnknown(
          data['predecessor_crop_id']!,
          _predecessorCropIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_predecessorCropIdMeta);
    }
    if (data.containsKey('successor_crop_id')) {
      context.handle(
        _successorCropIdMeta,
        successorCropId.isAcceptableOrUnknown(
          data['successor_crop_id']!,
          _successorCropIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_successorCropIdMeta);
    }
    if (data.containsKey('score')) {
      context.handle(
        _scoreMeta,
        score.isAcceptableOrUnknown(data['score']!, _scoreMeta),
      );
    } else if (isInserting) {
      context.missing(_scoreMeta);
    }
    if (data.containsKey('reason_key')) {
      context.handle(
        _reasonKeyMeta,
        reasonKey.isAcceptableOrUnknown(data['reason_key']!, _reasonKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_reasonKeyMeta);
    }
    if (data.containsKey('citation_key')) {
      context.handle(
        _citationKeyMeta,
        citationKey.isAcceptableOrUnknown(
          data['citation_key']!,
          _citationKeyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_citationKeyMeta);
    }
    if (data.containsKey('requires_expert_review')) {
      context.handle(
        _requiresExpertReviewMeta,
        requiresExpertReview.isAcceptableOrUnknown(
          data['requires_expert_review']!,
          _requiresExpertReviewMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {predecessorCropId, successorCropId};
  @override
  CropRotationCompatRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CropRotationCompatRow(
      predecessorCropId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}predecessor_crop_id'],
      )!,
      successorCropId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}successor_crop_id'],
      )!,
      score: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}score'],
      )!,
      reasonKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reason_key'],
      )!,
      citationKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}citation_key'],
      )!,
      requiresExpertReview: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}requires_expert_review'],
      )!,
    );
  }

  @override
  $CropRotationCompatTable createAlias(String alias) {
    return $CropRotationCompatTable(attachedDatabase, alias);
  }
}

class CropRotationCompatRow extends DataClass
    implements Insertable<CropRotationCompatRow> {
  final int predecessorCropId;
  final int successorCropId;
  final int score;
  final String reasonKey;
  final String citationKey;
  final int requiresExpertReview;
  const CropRotationCompatRow({
    required this.predecessorCropId,
    required this.successorCropId,
    required this.score,
    required this.reasonKey,
    required this.citationKey,
    required this.requiresExpertReview,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['predecessor_crop_id'] = Variable<int>(predecessorCropId);
    map['successor_crop_id'] = Variable<int>(successorCropId);
    map['score'] = Variable<int>(score);
    map['reason_key'] = Variable<String>(reasonKey);
    map['citation_key'] = Variable<String>(citationKey);
    map['requires_expert_review'] = Variable<int>(requiresExpertReview);
    return map;
  }

  CropRotationCompatCompanion toCompanion(bool nullToAbsent) {
    return CropRotationCompatCompanion(
      predecessorCropId: Value(predecessorCropId),
      successorCropId: Value(successorCropId),
      score: Value(score),
      reasonKey: Value(reasonKey),
      citationKey: Value(citationKey),
      requiresExpertReview: Value(requiresExpertReview),
    );
  }

  factory CropRotationCompatRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CropRotationCompatRow(
      predecessorCropId: serializer.fromJson<int>(json['predecessorCropId']),
      successorCropId: serializer.fromJson<int>(json['successorCropId']),
      score: serializer.fromJson<int>(json['score']),
      reasonKey: serializer.fromJson<String>(json['reasonKey']),
      citationKey: serializer.fromJson<String>(json['citationKey']),
      requiresExpertReview: serializer.fromJson<int>(
        json['requiresExpertReview'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'predecessorCropId': serializer.toJson<int>(predecessorCropId),
      'successorCropId': serializer.toJson<int>(successorCropId),
      'score': serializer.toJson<int>(score),
      'reasonKey': serializer.toJson<String>(reasonKey),
      'citationKey': serializer.toJson<String>(citationKey),
      'requiresExpertReview': serializer.toJson<int>(requiresExpertReview),
    };
  }

  CropRotationCompatRow copyWith({
    int? predecessorCropId,
    int? successorCropId,
    int? score,
    String? reasonKey,
    String? citationKey,
    int? requiresExpertReview,
  }) => CropRotationCompatRow(
    predecessorCropId: predecessorCropId ?? this.predecessorCropId,
    successorCropId: successorCropId ?? this.successorCropId,
    score: score ?? this.score,
    reasonKey: reasonKey ?? this.reasonKey,
    citationKey: citationKey ?? this.citationKey,
    requiresExpertReview: requiresExpertReview ?? this.requiresExpertReview,
  );
  CropRotationCompatRow copyWithCompanion(CropRotationCompatCompanion data) {
    return CropRotationCompatRow(
      predecessorCropId: data.predecessorCropId.present
          ? data.predecessorCropId.value
          : this.predecessorCropId,
      successorCropId: data.successorCropId.present
          ? data.successorCropId.value
          : this.successorCropId,
      score: data.score.present ? data.score.value : this.score,
      reasonKey: data.reasonKey.present ? data.reasonKey.value : this.reasonKey,
      citationKey: data.citationKey.present
          ? data.citationKey.value
          : this.citationKey,
      requiresExpertReview: data.requiresExpertReview.present
          ? data.requiresExpertReview.value
          : this.requiresExpertReview,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CropRotationCompatRow(')
          ..write('predecessorCropId: $predecessorCropId, ')
          ..write('successorCropId: $successorCropId, ')
          ..write('score: $score, ')
          ..write('reasonKey: $reasonKey, ')
          ..write('citationKey: $citationKey, ')
          ..write('requiresExpertReview: $requiresExpertReview')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    predecessorCropId,
    successorCropId,
    score,
    reasonKey,
    citationKey,
    requiresExpertReview,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CropRotationCompatRow &&
          other.predecessorCropId == this.predecessorCropId &&
          other.successorCropId == this.successorCropId &&
          other.score == this.score &&
          other.reasonKey == this.reasonKey &&
          other.citationKey == this.citationKey &&
          other.requiresExpertReview == this.requiresExpertReview);
}

class CropRotationCompatCompanion
    extends UpdateCompanion<CropRotationCompatRow> {
  final Value<int> predecessorCropId;
  final Value<int> successorCropId;
  final Value<int> score;
  final Value<String> reasonKey;
  final Value<String> citationKey;
  final Value<int> requiresExpertReview;
  final Value<int> rowid;
  const CropRotationCompatCompanion({
    this.predecessorCropId = const Value.absent(),
    this.successorCropId = const Value.absent(),
    this.score = const Value.absent(),
    this.reasonKey = const Value.absent(),
    this.citationKey = const Value.absent(),
    this.requiresExpertReview = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CropRotationCompatCompanion.insert({
    required int predecessorCropId,
    required int successorCropId,
    required int score,
    required String reasonKey,
    required String citationKey,
    this.requiresExpertReview = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : predecessorCropId = Value(predecessorCropId),
       successorCropId = Value(successorCropId),
       score = Value(score),
       reasonKey = Value(reasonKey),
       citationKey = Value(citationKey);
  static Insertable<CropRotationCompatRow> custom({
    Expression<int>? predecessorCropId,
    Expression<int>? successorCropId,
    Expression<int>? score,
    Expression<String>? reasonKey,
    Expression<String>? citationKey,
    Expression<int>? requiresExpertReview,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (predecessorCropId != null) 'predecessor_crop_id': predecessorCropId,
      if (successorCropId != null) 'successor_crop_id': successorCropId,
      if (score != null) 'score': score,
      if (reasonKey != null) 'reason_key': reasonKey,
      if (citationKey != null) 'citation_key': citationKey,
      if (requiresExpertReview != null)
        'requires_expert_review': requiresExpertReview,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CropRotationCompatCompanion copyWith({
    Value<int>? predecessorCropId,
    Value<int>? successorCropId,
    Value<int>? score,
    Value<String>? reasonKey,
    Value<String>? citationKey,
    Value<int>? requiresExpertReview,
    Value<int>? rowid,
  }) {
    return CropRotationCompatCompanion(
      predecessorCropId: predecessorCropId ?? this.predecessorCropId,
      successorCropId: successorCropId ?? this.successorCropId,
      score: score ?? this.score,
      reasonKey: reasonKey ?? this.reasonKey,
      citationKey: citationKey ?? this.citationKey,
      requiresExpertReview: requiresExpertReview ?? this.requiresExpertReview,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (predecessorCropId.present) {
      map['predecessor_crop_id'] = Variable<int>(predecessorCropId.value);
    }
    if (successorCropId.present) {
      map['successor_crop_id'] = Variable<int>(successorCropId.value);
    }
    if (score.present) {
      map['score'] = Variable<int>(score.value);
    }
    if (reasonKey.present) {
      map['reason_key'] = Variable<String>(reasonKey.value);
    }
    if (citationKey.present) {
      map['citation_key'] = Variable<String>(citationKey.value);
    }
    if (requiresExpertReview.present) {
      map['requires_expert_review'] = Variable<int>(requiresExpertReview.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CropRotationCompatCompanion(')
          ..write('predecessorCropId: $predecessorCropId, ')
          ..write('successorCropId: $successorCropId, ')
          ..write('score: $score, ')
          ..write('reasonKey: $reasonKey, ')
          ..write('citationKey: $citationKey, ')
          ..write('requiresExpertReview: $requiresExpertReview, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$DssDatabase extends GeneratedDatabase {
  _$DssDatabase(QueryExecutor e) : super(e);
  $DssDatabaseManager get managers => $DssDatabaseManager(this);
  late final $SchemaMetaTable schemaMeta = $SchemaMetaTable(this);
  late final $CropsTable crops = $CropsTable(this);
  late final $CropAliasesTable cropAliases = $CropAliasesTable(this);
  late final $ProvincesTable provinces = $ProvincesTable(this);
  late final $AgronomicGuidelinesTable agronomicGuidelines =
      $AgronomicGuidelinesTable(this);
  late final $CropCalendarTable cropCalendar = $CropCalendarTable(this);
  late final $ProductionAreaTable productionArea = $ProductionAreaTable(this);
  late final $FertilizerImportsTable fertilizerImports =
      $FertilizerImportsTable(this);
  late final $SoilTypesSimpleTable soilTypesSimple = $SoilTypesSimpleTable(
    this,
  );
  late final $SoilFaoClassesTable soilFaoClasses = $SoilFaoClassesTable(this);
  late final $SoilSimpleToFaoTable soilSimpleToFao = $SoilSimpleToFaoTable(
    this,
  );
  late final $SoilFertilizerAdjustmentsTable soilFertilizerAdjustments =
      $SoilFertilizerAdjustmentsTable(this);
  late final $RotationPrinciplesTable rotationPrinciples =
      $RotationPrinciplesTable(this);
  late final $CropRotationCompatTable cropRotationCompat =
      $CropRotationCompatTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    schemaMeta,
    crops,
    cropAliases,
    provinces,
    agronomicGuidelines,
    cropCalendar,
    productionArea,
    fertilizerImports,
    soilTypesSimple,
    soilFaoClasses,
    soilSimpleToFao,
    soilFertilizerAdjustments,
    rotationPrinciples,
    cropRotationCompat,
  ];
}

typedef $$SchemaMetaTableCreateCompanionBuilder =
    SchemaMetaCompanion Function({
      required String key,
      required String value,
      Value<int> rowid,
    });
typedef $$SchemaMetaTableUpdateCompanionBuilder =
    SchemaMetaCompanion Function({
      Value<String> key,
      Value<String> value,
      Value<int> rowid,
    });

class $$SchemaMetaTableFilterComposer
    extends Composer<_$DssDatabase, $SchemaMetaTable> {
  $$SchemaMetaTableFilterComposer({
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

class $$SchemaMetaTableOrderingComposer
    extends Composer<_$DssDatabase, $SchemaMetaTable> {
  $$SchemaMetaTableOrderingComposer({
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

class $$SchemaMetaTableAnnotationComposer
    extends Composer<_$DssDatabase, $SchemaMetaTable> {
  $$SchemaMetaTableAnnotationComposer({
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

class $$SchemaMetaTableTableManager
    extends
        RootTableManager<
          _$DssDatabase,
          $SchemaMetaTable,
          SchemaMetaRow,
          $$SchemaMetaTableFilterComposer,
          $$SchemaMetaTableOrderingComposer,
          $$SchemaMetaTableAnnotationComposer,
          $$SchemaMetaTableCreateCompanionBuilder,
          $$SchemaMetaTableUpdateCompanionBuilder,
          (
            SchemaMetaRow,
            BaseReferences<_$DssDatabase, $SchemaMetaTable, SchemaMetaRow>,
          ),
          SchemaMetaRow,
          PrefetchHooks Function()
        > {
  $$SchemaMetaTableTableManager(_$DssDatabase db, $SchemaMetaTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SchemaMetaTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SchemaMetaTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SchemaMetaTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> key = const Value.absent(),
                Value<String> value = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SchemaMetaCompanion(key: key, value: value, rowid: rowid),
          createCompanionCallback:
              ({
                required String key,
                required String value,
                Value<int> rowid = const Value.absent(),
              }) => SchemaMetaCompanion.insert(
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

typedef $$SchemaMetaTableProcessedTableManager =
    ProcessedTableManager<
      _$DssDatabase,
      $SchemaMetaTable,
      SchemaMetaRow,
      $$SchemaMetaTableFilterComposer,
      $$SchemaMetaTableOrderingComposer,
      $$SchemaMetaTableAnnotationComposer,
      $$SchemaMetaTableCreateCompanionBuilder,
      $$SchemaMetaTableUpdateCompanionBuilder,
      (
        SchemaMetaRow,
        BaseReferences<_$DssDatabase, $SchemaMetaTable, SchemaMetaRow>,
      ),
      SchemaMetaRow,
      PrefetchHooks Function()
    >;
typedef $$CropsTableCreateCompanionBuilder =
    CropsCompanion Function({
      Value<int> cropId,
      required String canonicalDari,
      Value<String?> canonicalPashto,
      Value<String?> canonicalEnglish,
      Value<String?> scientificName,
      Value<String?> cropFamily,
      Value<String?> cropCategory,
      Value<String?> iconAsset,
      Value<int> verifiedByExpert,
      Value<String?> notes,
    });
typedef $$CropsTableUpdateCompanionBuilder =
    CropsCompanion Function({
      Value<int> cropId,
      Value<String> canonicalDari,
      Value<String?> canonicalPashto,
      Value<String?> canonicalEnglish,
      Value<String?> scientificName,
      Value<String?> cropFamily,
      Value<String?> cropCategory,
      Value<String?> iconAsset,
      Value<int> verifiedByExpert,
      Value<String?> notes,
    });

final class $$CropsTableReferences
    extends BaseReferences<_$DssDatabase, $CropsTable, CropRow> {
  $$CropsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$CropAliasesTable, List<CropAliasRow>>
  _cropAliasesRefsTable(_$DssDatabase db) => MultiTypedResultKey.fromTable(
    db.cropAliases,
    aliasName: $_aliasNameGenerator(db.crops.cropId, db.cropAliases.cropId),
  );

  $$CropAliasesTableProcessedTableManager get cropAliasesRefs {
    final manager = $$CropAliasesTableTableManager(
      $_db,
      $_db.cropAliases,
    ).filter((f) => f.cropId.cropId.sqlEquals($_itemColumn<int>('crop_id')!));

    final cache = $_typedResult.readTableOrNull(_cropAliasesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $AgronomicGuidelinesTable,
    List<AgronomicGuidelineRow>
  >
  _agronomicGuidelinesRefsTable(_$DssDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.agronomicGuidelines,
        aliasName: $_aliasNameGenerator(
          db.crops.cropId,
          db.agronomicGuidelines.cropId,
        ),
      );

  $$AgronomicGuidelinesTableProcessedTableManager get agronomicGuidelinesRefs {
    final manager = $$AgronomicGuidelinesTableTableManager(
      $_db,
      $_db.agronomicGuidelines,
    ).filter((f) => f.cropId.cropId.sqlEquals($_itemColumn<int>('crop_id')!));

    final cache = $_typedResult.readTableOrNull(
      _agronomicGuidelinesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$CropCalendarTable, List<CropCalendarRow>>
  _cropCalendarRefsTable(_$DssDatabase db) => MultiTypedResultKey.fromTable(
    db.cropCalendar,
    aliasName: $_aliasNameGenerator(db.crops.cropId, db.cropCalendar.cropId),
  );

  $$CropCalendarTableProcessedTableManager get cropCalendarRefs {
    final manager = $$CropCalendarTableTableManager(
      $_db,
      $_db.cropCalendar,
    ).filter((f) => f.cropId.cropId.sqlEquals($_itemColumn<int>('crop_id')!));

    final cache = $_typedResult.readTableOrNull(_cropCalendarRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ProductionAreaTable, List<ProductionAreaRow>>
  _productionAreaRefsTable(_$DssDatabase db) => MultiTypedResultKey.fromTable(
    db.productionArea,
    aliasName: $_aliasNameGenerator(db.crops.cropId, db.productionArea.cropId),
  );

  $$ProductionAreaTableProcessedTableManager get productionAreaRefs {
    final manager = $$ProductionAreaTableTableManager(
      $_db,
      $_db.productionArea,
    ).filter((f) => f.cropId.cropId.sqlEquals($_itemColumn<int>('crop_id')!));

    final cache = $_typedResult.readTableOrNull(_productionAreaRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CropsTableFilterComposer extends Composer<_$DssDatabase, $CropsTable> {
  $$CropsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get cropId => $composableBuilder(
    column: $table.cropId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get canonicalDari => $composableBuilder(
    column: $table.canonicalDari,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get canonicalPashto => $composableBuilder(
    column: $table.canonicalPashto,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get canonicalEnglish => $composableBuilder(
    column: $table.canonicalEnglish,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scientificName => $composableBuilder(
    column: $table.scientificName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cropFamily => $composableBuilder(
    column: $table.cropFamily,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cropCategory => $composableBuilder(
    column: $table.cropCategory,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get iconAsset => $composableBuilder(
    column: $table.iconAsset,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get verifiedByExpert => $composableBuilder(
    column: $table.verifiedByExpert,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> cropAliasesRefs(
    Expression<bool> Function($$CropAliasesTableFilterComposer f) f,
  ) {
    final $$CropAliasesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cropId,
      referencedTable: $db.cropAliases,
      getReferencedColumn: (t) => t.cropId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CropAliasesTableFilterComposer(
            $db: $db,
            $table: $db.cropAliases,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> agronomicGuidelinesRefs(
    Expression<bool> Function($$AgronomicGuidelinesTableFilterComposer f) f,
  ) {
    final $$AgronomicGuidelinesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cropId,
      referencedTable: $db.agronomicGuidelines,
      getReferencedColumn: (t) => t.cropId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AgronomicGuidelinesTableFilterComposer(
            $db: $db,
            $table: $db.agronomicGuidelines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> cropCalendarRefs(
    Expression<bool> Function($$CropCalendarTableFilterComposer f) f,
  ) {
    final $$CropCalendarTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cropId,
      referencedTable: $db.cropCalendar,
      getReferencedColumn: (t) => t.cropId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CropCalendarTableFilterComposer(
            $db: $db,
            $table: $db.cropCalendar,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> productionAreaRefs(
    Expression<bool> Function($$ProductionAreaTableFilterComposer f) f,
  ) {
    final $$ProductionAreaTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cropId,
      referencedTable: $db.productionArea,
      getReferencedColumn: (t) => t.cropId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductionAreaTableFilterComposer(
            $db: $db,
            $table: $db.productionArea,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CropsTableOrderingComposer
    extends Composer<_$DssDatabase, $CropsTable> {
  $$CropsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get cropId => $composableBuilder(
    column: $table.cropId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get canonicalDari => $composableBuilder(
    column: $table.canonicalDari,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get canonicalPashto => $composableBuilder(
    column: $table.canonicalPashto,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get canonicalEnglish => $composableBuilder(
    column: $table.canonicalEnglish,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scientificName => $composableBuilder(
    column: $table.scientificName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cropFamily => $composableBuilder(
    column: $table.cropFamily,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cropCategory => $composableBuilder(
    column: $table.cropCategory,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get iconAsset => $composableBuilder(
    column: $table.iconAsset,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get verifiedByExpert => $composableBuilder(
    column: $table.verifiedByExpert,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CropsTableAnnotationComposer
    extends Composer<_$DssDatabase, $CropsTable> {
  $$CropsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get cropId =>
      $composableBuilder(column: $table.cropId, builder: (column) => column);

  GeneratedColumn<String> get canonicalDari => $composableBuilder(
    column: $table.canonicalDari,
    builder: (column) => column,
  );

  GeneratedColumn<String> get canonicalPashto => $composableBuilder(
    column: $table.canonicalPashto,
    builder: (column) => column,
  );

  GeneratedColumn<String> get canonicalEnglish => $composableBuilder(
    column: $table.canonicalEnglish,
    builder: (column) => column,
  );

  GeneratedColumn<String> get scientificName => $composableBuilder(
    column: $table.scientificName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get cropFamily => $composableBuilder(
    column: $table.cropFamily,
    builder: (column) => column,
  );

  GeneratedColumn<String> get cropCategory => $composableBuilder(
    column: $table.cropCategory,
    builder: (column) => column,
  );

  GeneratedColumn<String> get iconAsset =>
      $composableBuilder(column: $table.iconAsset, builder: (column) => column);

  GeneratedColumn<int> get verifiedByExpert => $composableBuilder(
    column: $table.verifiedByExpert,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  Expression<T> cropAliasesRefs<T extends Object>(
    Expression<T> Function($$CropAliasesTableAnnotationComposer a) f,
  ) {
    final $$CropAliasesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cropId,
      referencedTable: $db.cropAliases,
      getReferencedColumn: (t) => t.cropId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CropAliasesTableAnnotationComposer(
            $db: $db,
            $table: $db.cropAliases,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> agronomicGuidelinesRefs<T extends Object>(
    Expression<T> Function($$AgronomicGuidelinesTableAnnotationComposer a) f,
  ) {
    final $$AgronomicGuidelinesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.cropId,
          referencedTable: $db.agronomicGuidelines,
          getReferencedColumn: (t) => t.cropId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$AgronomicGuidelinesTableAnnotationComposer(
                $db: $db,
                $table: $db.agronomicGuidelines,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> cropCalendarRefs<T extends Object>(
    Expression<T> Function($$CropCalendarTableAnnotationComposer a) f,
  ) {
    final $$CropCalendarTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cropId,
      referencedTable: $db.cropCalendar,
      getReferencedColumn: (t) => t.cropId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CropCalendarTableAnnotationComposer(
            $db: $db,
            $table: $db.cropCalendar,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> productionAreaRefs<T extends Object>(
    Expression<T> Function($$ProductionAreaTableAnnotationComposer a) f,
  ) {
    final $$ProductionAreaTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cropId,
      referencedTable: $db.productionArea,
      getReferencedColumn: (t) => t.cropId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductionAreaTableAnnotationComposer(
            $db: $db,
            $table: $db.productionArea,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CropsTableTableManager
    extends
        RootTableManager<
          _$DssDatabase,
          $CropsTable,
          CropRow,
          $$CropsTableFilterComposer,
          $$CropsTableOrderingComposer,
          $$CropsTableAnnotationComposer,
          $$CropsTableCreateCompanionBuilder,
          $$CropsTableUpdateCompanionBuilder,
          (CropRow, $$CropsTableReferences),
          CropRow,
          PrefetchHooks Function({
            bool cropAliasesRefs,
            bool agronomicGuidelinesRefs,
            bool cropCalendarRefs,
            bool productionAreaRefs,
          })
        > {
  $$CropsTableTableManager(_$DssDatabase db, $CropsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CropsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CropsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CropsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> cropId = const Value.absent(),
                Value<String> canonicalDari = const Value.absent(),
                Value<String?> canonicalPashto = const Value.absent(),
                Value<String?> canonicalEnglish = const Value.absent(),
                Value<String?> scientificName = const Value.absent(),
                Value<String?> cropFamily = const Value.absent(),
                Value<String?> cropCategory = const Value.absent(),
                Value<String?> iconAsset = const Value.absent(),
                Value<int> verifiedByExpert = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => CropsCompanion(
                cropId: cropId,
                canonicalDari: canonicalDari,
                canonicalPashto: canonicalPashto,
                canonicalEnglish: canonicalEnglish,
                scientificName: scientificName,
                cropFamily: cropFamily,
                cropCategory: cropCategory,
                iconAsset: iconAsset,
                verifiedByExpert: verifiedByExpert,
                notes: notes,
              ),
          createCompanionCallback:
              ({
                Value<int> cropId = const Value.absent(),
                required String canonicalDari,
                Value<String?> canonicalPashto = const Value.absent(),
                Value<String?> canonicalEnglish = const Value.absent(),
                Value<String?> scientificName = const Value.absent(),
                Value<String?> cropFamily = const Value.absent(),
                Value<String?> cropCategory = const Value.absent(),
                Value<String?> iconAsset = const Value.absent(),
                Value<int> verifiedByExpert = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => CropsCompanion.insert(
                cropId: cropId,
                canonicalDari: canonicalDari,
                canonicalPashto: canonicalPashto,
                canonicalEnglish: canonicalEnglish,
                scientificName: scientificName,
                cropFamily: cropFamily,
                cropCategory: cropCategory,
                iconAsset: iconAsset,
                verifiedByExpert: verifiedByExpert,
                notes: notes,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$CropsTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                cropAliasesRefs = false,
                agronomicGuidelinesRefs = false,
                cropCalendarRefs = false,
                productionAreaRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (cropAliasesRefs) db.cropAliases,
                    if (agronomicGuidelinesRefs) db.agronomicGuidelines,
                    if (cropCalendarRefs) db.cropCalendar,
                    if (productionAreaRefs) db.productionArea,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (cropAliasesRefs)
                        await $_getPrefetchedData<
                          CropRow,
                          $CropsTable,
                          CropAliasRow
                        >(
                          currentTable: table,
                          referencedTable: $$CropsTableReferences
                              ._cropAliasesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CropsTableReferences(
                                db,
                                table,
                                p0,
                              ).cropAliasesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.cropId == item.cropId,
                              ),
                          typedResults: items,
                        ),
                      if (agronomicGuidelinesRefs)
                        await $_getPrefetchedData<
                          CropRow,
                          $CropsTable,
                          AgronomicGuidelineRow
                        >(
                          currentTable: table,
                          referencedTable: $$CropsTableReferences
                              ._agronomicGuidelinesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CropsTableReferences(
                                db,
                                table,
                                p0,
                              ).agronomicGuidelinesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.cropId == item.cropId,
                              ),
                          typedResults: items,
                        ),
                      if (cropCalendarRefs)
                        await $_getPrefetchedData<
                          CropRow,
                          $CropsTable,
                          CropCalendarRow
                        >(
                          currentTable: table,
                          referencedTable: $$CropsTableReferences
                              ._cropCalendarRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CropsTableReferences(
                                db,
                                table,
                                p0,
                              ).cropCalendarRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.cropId == item.cropId,
                              ),
                          typedResults: items,
                        ),
                      if (productionAreaRefs)
                        await $_getPrefetchedData<
                          CropRow,
                          $CropsTable,
                          ProductionAreaRow
                        >(
                          currentTable: table,
                          referencedTable: $$CropsTableReferences
                              ._productionAreaRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CropsTableReferences(
                                db,
                                table,
                                p0,
                              ).productionAreaRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.cropId == item.cropId,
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

typedef $$CropsTableProcessedTableManager =
    ProcessedTableManager<
      _$DssDatabase,
      $CropsTable,
      CropRow,
      $$CropsTableFilterComposer,
      $$CropsTableOrderingComposer,
      $$CropsTableAnnotationComposer,
      $$CropsTableCreateCompanionBuilder,
      $$CropsTableUpdateCompanionBuilder,
      (CropRow, $$CropsTableReferences),
      CropRow,
      PrefetchHooks Function({
        bool cropAliasesRefs,
        bool agronomicGuidelinesRefs,
        bool cropCalendarRefs,
        bool productionAreaRefs,
      })
    >;
typedef $$CropAliasesTableCreateCompanionBuilder =
    CropAliasesCompanion Function({
      required String aliasDari,
      required String canonicalDari,
      required int cropId,
      Value<String?> source,
      Value<int> rowid,
    });
typedef $$CropAliasesTableUpdateCompanionBuilder =
    CropAliasesCompanion Function({
      Value<String> aliasDari,
      Value<String> canonicalDari,
      Value<int> cropId,
      Value<String?> source,
      Value<int> rowid,
    });

final class $$CropAliasesTableReferences
    extends BaseReferences<_$DssDatabase, $CropAliasesTable, CropAliasRow> {
  $$CropAliasesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CropsTable _cropIdTable(_$DssDatabase db) => db.crops.createAlias(
    $_aliasNameGenerator(db.cropAliases.cropId, db.crops.cropId),
  );

  $$CropsTableProcessedTableManager get cropId {
    final $_column = $_itemColumn<int>('crop_id')!;

    final manager = $$CropsTableTableManager(
      $_db,
      $_db.crops,
    ).filter((f) => f.cropId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_cropIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CropAliasesTableFilterComposer
    extends Composer<_$DssDatabase, $CropAliasesTable> {
  $$CropAliasesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get aliasDari => $composableBuilder(
    column: $table.aliasDari,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get canonicalDari => $composableBuilder(
    column: $table.canonicalDari,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  $$CropsTableFilterComposer get cropId {
    final $$CropsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cropId,
      referencedTable: $db.crops,
      getReferencedColumn: (t) => t.cropId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CropsTableFilterComposer(
            $db: $db,
            $table: $db.crops,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CropAliasesTableOrderingComposer
    extends Composer<_$DssDatabase, $CropAliasesTable> {
  $$CropAliasesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get aliasDari => $composableBuilder(
    column: $table.aliasDari,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get canonicalDari => $composableBuilder(
    column: $table.canonicalDari,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  $$CropsTableOrderingComposer get cropId {
    final $$CropsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cropId,
      referencedTable: $db.crops,
      getReferencedColumn: (t) => t.cropId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CropsTableOrderingComposer(
            $db: $db,
            $table: $db.crops,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CropAliasesTableAnnotationComposer
    extends Composer<_$DssDatabase, $CropAliasesTable> {
  $$CropAliasesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get aliasDari =>
      $composableBuilder(column: $table.aliasDari, builder: (column) => column);

  GeneratedColumn<String> get canonicalDari => $composableBuilder(
    column: $table.canonicalDari,
    builder: (column) => column,
  );

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  $$CropsTableAnnotationComposer get cropId {
    final $$CropsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cropId,
      referencedTable: $db.crops,
      getReferencedColumn: (t) => t.cropId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CropsTableAnnotationComposer(
            $db: $db,
            $table: $db.crops,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CropAliasesTableTableManager
    extends
        RootTableManager<
          _$DssDatabase,
          $CropAliasesTable,
          CropAliasRow,
          $$CropAliasesTableFilterComposer,
          $$CropAliasesTableOrderingComposer,
          $$CropAliasesTableAnnotationComposer,
          $$CropAliasesTableCreateCompanionBuilder,
          $$CropAliasesTableUpdateCompanionBuilder,
          (CropAliasRow, $$CropAliasesTableReferences),
          CropAliasRow,
          PrefetchHooks Function({bool cropId})
        > {
  $$CropAliasesTableTableManager(_$DssDatabase db, $CropAliasesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CropAliasesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CropAliasesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CropAliasesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> aliasDari = const Value.absent(),
                Value<String> canonicalDari = const Value.absent(),
                Value<int> cropId = const Value.absent(),
                Value<String?> source = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CropAliasesCompanion(
                aliasDari: aliasDari,
                canonicalDari: canonicalDari,
                cropId: cropId,
                source: source,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String aliasDari,
                required String canonicalDari,
                required int cropId,
                Value<String?> source = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CropAliasesCompanion.insert(
                aliasDari: aliasDari,
                canonicalDari: canonicalDari,
                cropId: cropId,
                source: source,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$CropAliasesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({cropId = false}) {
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
                    if (cropId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.cropId,
                                referencedTable: $$CropAliasesTableReferences
                                    ._cropIdTable(db),
                                referencedColumn: $$CropAliasesTableReferences
                                    ._cropIdTable(db)
                                    .cropId,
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

typedef $$CropAliasesTableProcessedTableManager =
    ProcessedTableManager<
      _$DssDatabase,
      $CropAliasesTable,
      CropAliasRow,
      $$CropAliasesTableFilterComposer,
      $$CropAliasesTableOrderingComposer,
      $$CropAliasesTableAnnotationComposer,
      $$CropAliasesTableCreateCompanionBuilder,
      $$CropAliasesTableUpdateCompanionBuilder,
      (CropAliasRow, $$CropAliasesTableReferences),
      CropAliasRow,
      PrefetchHooks Function({bool cropId})
    >;
typedef $$ProvincesTableCreateCompanionBuilder =
    ProvincesCompanion Function({
      Value<int> provinceId,
      required String nameDari,
      Value<String?> namePashto,
      Value<String?> nameEnglish,
      required String defaultClimateZone,
      Value<String?> faoNaezZone,
      Value<String?> soilAtlasZone,
      Value<String?> elevationBand,
      Value<String?> citationKey,
      Value<int> requiresExpertReview,
    });
typedef $$ProvincesTableUpdateCompanionBuilder =
    ProvincesCompanion Function({
      Value<int> provinceId,
      Value<String> nameDari,
      Value<String?> namePashto,
      Value<String?> nameEnglish,
      Value<String> defaultClimateZone,
      Value<String?> faoNaezZone,
      Value<String?> soilAtlasZone,
      Value<String?> elevationBand,
      Value<String?> citationKey,
      Value<int> requiresExpertReview,
    });

final class $$ProvincesTableReferences
    extends BaseReferences<_$DssDatabase, $ProvincesTable, ProvinceRow> {
  $$ProvincesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$ProductionAreaTable, List<ProductionAreaRow>>
  _productionAreaRefsTable(_$DssDatabase db) => MultiTypedResultKey.fromTable(
    db.productionArea,
    aliasName: $_aliasNameGenerator(
      db.provinces.provinceId,
      db.productionArea.provinceId,
    ),
  );

  $$ProductionAreaTableProcessedTableManager get productionAreaRefs {
    final manager = $$ProductionAreaTableTableManager($_db, $_db.productionArea)
        .filter(
          (f) => f.provinceId.provinceId.sqlEquals(
            $_itemColumn<int>('province_id')!,
          ),
        );

    final cache = $_typedResult.readTableOrNull(_productionAreaRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ProvincesTableFilterComposer
    extends Composer<_$DssDatabase, $ProvincesTable> {
  $$ProvincesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get provinceId => $composableBuilder(
    column: $table.provinceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameDari => $composableBuilder(
    column: $table.nameDari,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get namePashto => $composableBuilder(
    column: $table.namePashto,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameEnglish => $composableBuilder(
    column: $table.nameEnglish,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get defaultClimateZone => $composableBuilder(
    column: $table.defaultClimateZone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get faoNaezZone => $composableBuilder(
    column: $table.faoNaezZone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get soilAtlasZone => $composableBuilder(
    column: $table.soilAtlasZone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get elevationBand => $composableBuilder(
    column: $table.elevationBand,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get citationKey => $composableBuilder(
    column: $table.citationKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get requiresExpertReview => $composableBuilder(
    column: $table.requiresExpertReview,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> productionAreaRefs(
    Expression<bool> Function($$ProductionAreaTableFilterComposer f) f,
  ) {
    final $$ProductionAreaTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.provinceId,
      referencedTable: $db.productionArea,
      getReferencedColumn: (t) => t.provinceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductionAreaTableFilterComposer(
            $db: $db,
            $table: $db.productionArea,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProvincesTableOrderingComposer
    extends Composer<_$DssDatabase, $ProvincesTable> {
  $$ProvincesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get provinceId => $composableBuilder(
    column: $table.provinceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameDari => $composableBuilder(
    column: $table.nameDari,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get namePashto => $composableBuilder(
    column: $table.namePashto,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameEnglish => $composableBuilder(
    column: $table.nameEnglish,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get defaultClimateZone => $composableBuilder(
    column: $table.defaultClimateZone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get faoNaezZone => $composableBuilder(
    column: $table.faoNaezZone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get soilAtlasZone => $composableBuilder(
    column: $table.soilAtlasZone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get elevationBand => $composableBuilder(
    column: $table.elevationBand,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get citationKey => $composableBuilder(
    column: $table.citationKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get requiresExpertReview => $composableBuilder(
    column: $table.requiresExpertReview,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProvincesTableAnnotationComposer
    extends Composer<_$DssDatabase, $ProvincesTable> {
  $$ProvincesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get provinceId => $composableBuilder(
    column: $table.provinceId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nameDari =>
      $composableBuilder(column: $table.nameDari, builder: (column) => column);

  GeneratedColumn<String> get namePashto => $composableBuilder(
    column: $table.namePashto,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nameEnglish => $composableBuilder(
    column: $table.nameEnglish,
    builder: (column) => column,
  );

  GeneratedColumn<String> get defaultClimateZone => $composableBuilder(
    column: $table.defaultClimateZone,
    builder: (column) => column,
  );

  GeneratedColumn<String> get faoNaezZone => $composableBuilder(
    column: $table.faoNaezZone,
    builder: (column) => column,
  );

  GeneratedColumn<String> get soilAtlasZone => $composableBuilder(
    column: $table.soilAtlasZone,
    builder: (column) => column,
  );

  GeneratedColumn<String> get elevationBand => $composableBuilder(
    column: $table.elevationBand,
    builder: (column) => column,
  );

  GeneratedColumn<String> get citationKey => $composableBuilder(
    column: $table.citationKey,
    builder: (column) => column,
  );

  GeneratedColumn<int> get requiresExpertReview => $composableBuilder(
    column: $table.requiresExpertReview,
    builder: (column) => column,
  );

  Expression<T> productionAreaRefs<T extends Object>(
    Expression<T> Function($$ProductionAreaTableAnnotationComposer a) f,
  ) {
    final $$ProductionAreaTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.provinceId,
      referencedTable: $db.productionArea,
      getReferencedColumn: (t) => t.provinceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductionAreaTableAnnotationComposer(
            $db: $db,
            $table: $db.productionArea,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProvincesTableTableManager
    extends
        RootTableManager<
          _$DssDatabase,
          $ProvincesTable,
          ProvinceRow,
          $$ProvincesTableFilterComposer,
          $$ProvincesTableOrderingComposer,
          $$ProvincesTableAnnotationComposer,
          $$ProvincesTableCreateCompanionBuilder,
          $$ProvincesTableUpdateCompanionBuilder,
          (ProvinceRow, $$ProvincesTableReferences),
          ProvinceRow,
          PrefetchHooks Function({bool productionAreaRefs})
        > {
  $$ProvincesTableTableManager(_$DssDatabase db, $ProvincesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProvincesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProvincesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProvincesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> provinceId = const Value.absent(),
                Value<String> nameDari = const Value.absent(),
                Value<String?> namePashto = const Value.absent(),
                Value<String?> nameEnglish = const Value.absent(),
                Value<String> defaultClimateZone = const Value.absent(),
                Value<String?> faoNaezZone = const Value.absent(),
                Value<String?> soilAtlasZone = const Value.absent(),
                Value<String?> elevationBand = const Value.absent(),
                Value<String?> citationKey = const Value.absent(),
                Value<int> requiresExpertReview = const Value.absent(),
              }) => ProvincesCompanion(
                provinceId: provinceId,
                nameDari: nameDari,
                namePashto: namePashto,
                nameEnglish: nameEnglish,
                defaultClimateZone: defaultClimateZone,
                faoNaezZone: faoNaezZone,
                soilAtlasZone: soilAtlasZone,
                elevationBand: elevationBand,
                citationKey: citationKey,
                requiresExpertReview: requiresExpertReview,
              ),
          createCompanionCallback:
              ({
                Value<int> provinceId = const Value.absent(),
                required String nameDari,
                Value<String?> namePashto = const Value.absent(),
                Value<String?> nameEnglish = const Value.absent(),
                required String defaultClimateZone,
                Value<String?> faoNaezZone = const Value.absent(),
                Value<String?> soilAtlasZone = const Value.absent(),
                Value<String?> elevationBand = const Value.absent(),
                Value<String?> citationKey = const Value.absent(),
                Value<int> requiresExpertReview = const Value.absent(),
              }) => ProvincesCompanion.insert(
                provinceId: provinceId,
                nameDari: nameDari,
                namePashto: namePashto,
                nameEnglish: nameEnglish,
                defaultClimateZone: defaultClimateZone,
                faoNaezZone: faoNaezZone,
                soilAtlasZone: soilAtlasZone,
                elevationBand: elevationBand,
                citationKey: citationKey,
                requiresExpertReview: requiresExpertReview,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ProvincesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({productionAreaRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (productionAreaRefs) db.productionArea,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (productionAreaRefs)
                    await $_getPrefetchedData<
                      ProvinceRow,
                      $ProvincesTable,
                      ProductionAreaRow
                    >(
                      currentTable: table,
                      referencedTable: $$ProvincesTableReferences
                          ._productionAreaRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$ProvincesTableReferences(
                            db,
                            table,
                            p0,
                          ).productionAreaRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where(
                            (e) => e.provinceId == item.provinceId,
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

typedef $$ProvincesTableProcessedTableManager =
    ProcessedTableManager<
      _$DssDatabase,
      $ProvincesTable,
      ProvinceRow,
      $$ProvincesTableFilterComposer,
      $$ProvincesTableOrderingComposer,
      $$ProvincesTableAnnotationComposer,
      $$ProvincesTableCreateCompanionBuilder,
      $$ProvincesTableUpdateCompanionBuilder,
      (ProvinceRow, $$ProvincesTableReferences),
      ProvinceRow,
      PrefetchHooks Function({bool productionAreaRefs})
    >;
typedef $$AgronomicGuidelinesTableCreateCompanionBuilder =
    AgronomicGuidelinesCompanion Function({
      Value<int> id,
      required int cropId,
      Value<String?> sowDateColdRaw,
      Value<String?> sowDateWarmRaw,
      Value<double?> seedDrillKgMin,
      Value<double?> seedDrillKgMax,
      Value<double?> seedBroadcastKgMin,
      Value<double?> seedBroadcastKgMax,
      Value<double?> ureaKgPerJerib,
      Value<double?> dapKgPerJerib,
      Value<double?> organicTonsPerJerib,
      Value<String?> remarks,
      Value<String> citationKey,
    });
typedef $$AgronomicGuidelinesTableUpdateCompanionBuilder =
    AgronomicGuidelinesCompanion Function({
      Value<int> id,
      Value<int> cropId,
      Value<String?> sowDateColdRaw,
      Value<String?> sowDateWarmRaw,
      Value<double?> seedDrillKgMin,
      Value<double?> seedDrillKgMax,
      Value<double?> seedBroadcastKgMin,
      Value<double?> seedBroadcastKgMax,
      Value<double?> ureaKgPerJerib,
      Value<double?> dapKgPerJerib,
      Value<double?> organicTonsPerJerib,
      Value<String?> remarks,
      Value<String> citationKey,
    });

final class $$AgronomicGuidelinesTableReferences
    extends
        BaseReferences<
          _$DssDatabase,
          $AgronomicGuidelinesTable,
          AgronomicGuidelineRow
        > {
  $$AgronomicGuidelinesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CropsTable _cropIdTable(_$DssDatabase db) => db.crops.createAlias(
    $_aliasNameGenerator(db.agronomicGuidelines.cropId, db.crops.cropId),
  );

  $$CropsTableProcessedTableManager get cropId {
    final $_column = $_itemColumn<int>('crop_id')!;

    final manager = $$CropsTableTableManager(
      $_db,
      $_db.crops,
    ).filter((f) => f.cropId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_cropIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$AgronomicGuidelinesTableFilterComposer
    extends Composer<_$DssDatabase, $AgronomicGuidelinesTable> {
  $$AgronomicGuidelinesTableFilterComposer({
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

  ColumnFilters<String> get sowDateColdRaw => $composableBuilder(
    column: $table.sowDateColdRaw,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sowDateWarmRaw => $composableBuilder(
    column: $table.sowDateWarmRaw,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get seedDrillKgMin => $composableBuilder(
    column: $table.seedDrillKgMin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get seedDrillKgMax => $composableBuilder(
    column: $table.seedDrillKgMax,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get seedBroadcastKgMin => $composableBuilder(
    column: $table.seedBroadcastKgMin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get seedBroadcastKgMax => $composableBuilder(
    column: $table.seedBroadcastKgMax,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get ureaKgPerJerib => $composableBuilder(
    column: $table.ureaKgPerJerib,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get dapKgPerJerib => $composableBuilder(
    column: $table.dapKgPerJerib,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get organicTonsPerJerib => $composableBuilder(
    column: $table.organicTonsPerJerib,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get remarks => $composableBuilder(
    column: $table.remarks,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get citationKey => $composableBuilder(
    column: $table.citationKey,
    builder: (column) => ColumnFilters(column),
  );

  $$CropsTableFilterComposer get cropId {
    final $$CropsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cropId,
      referencedTable: $db.crops,
      getReferencedColumn: (t) => t.cropId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CropsTableFilterComposer(
            $db: $db,
            $table: $db.crops,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AgronomicGuidelinesTableOrderingComposer
    extends Composer<_$DssDatabase, $AgronomicGuidelinesTable> {
  $$AgronomicGuidelinesTableOrderingComposer({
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

  ColumnOrderings<String> get sowDateColdRaw => $composableBuilder(
    column: $table.sowDateColdRaw,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sowDateWarmRaw => $composableBuilder(
    column: $table.sowDateWarmRaw,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get seedDrillKgMin => $composableBuilder(
    column: $table.seedDrillKgMin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get seedDrillKgMax => $composableBuilder(
    column: $table.seedDrillKgMax,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get seedBroadcastKgMin => $composableBuilder(
    column: $table.seedBroadcastKgMin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get seedBroadcastKgMax => $composableBuilder(
    column: $table.seedBroadcastKgMax,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get ureaKgPerJerib => $composableBuilder(
    column: $table.ureaKgPerJerib,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get dapKgPerJerib => $composableBuilder(
    column: $table.dapKgPerJerib,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get organicTonsPerJerib => $composableBuilder(
    column: $table.organicTonsPerJerib,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get remarks => $composableBuilder(
    column: $table.remarks,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get citationKey => $composableBuilder(
    column: $table.citationKey,
    builder: (column) => ColumnOrderings(column),
  );

  $$CropsTableOrderingComposer get cropId {
    final $$CropsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cropId,
      referencedTable: $db.crops,
      getReferencedColumn: (t) => t.cropId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CropsTableOrderingComposer(
            $db: $db,
            $table: $db.crops,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AgronomicGuidelinesTableAnnotationComposer
    extends Composer<_$DssDatabase, $AgronomicGuidelinesTable> {
  $$AgronomicGuidelinesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get sowDateColdRaw => $composableBuilder(
    column: $table.sowDateColdRaw,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sowDateWarmRaw => $composableBuilder(
    column: $table.sowDateWarmRaw,
    builder: (column) => column,
  );

  GeneratedColumn<double> get seedDrillKgMin => $composableBuilder(
    column: $table.seedDrillKgMin,
    builder: (column) => column,
  );

  GeneratedColumn<double> get seedDrillKgMax => $composableBuilder(
    column: $table.seedDrillKgMax,
    builder: (column) => column,
  );

  GeneratedColumn<double> get seedBroadcastKgMin => $composableBuilder(
    column: $table.seedBroadcastKgMin,
    builder: (column) => column,
  );

  GeneratedColumn<double> get seedBroadcastKgMax => $composableBuilder(
    column: $table.seedBroadcastKgMax,
    builder: (column) => column,
  );

  GeneratedColumn<double> get ureaKgPerJerib => $composableBuilder(
    column: $table.ureaKgPerJerib,
    builder: (column) => column,
  );

  GeneratedColumn<double> get dapKgPerJerib => $composableBuilder(
    column: $table.dapKgPerJerib,
    builder: (column) => column,
  );

  GeneratedColumn<double> get organicTonsPerJerib => $composableBuilder(
    column: $table.organicTonsPerJerib,
    builder: (column) => column,
  );

  GeneratedColumn<String> get remarks =>
      $composableBuilder(column: $table.remarks, builder: (column) => column);

  GeneratedColumn<String> get citationKey => $composableBuilder(
    column: $table.citationKey,
    builder: (column) => column,
  );

  $$CropsTableAnnotationComposer get cropId {
    final $$CropsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cropId,
      referencedTable: $db.crops,
      getReferencedColumn: (t) => t.cropId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CropsTableAnnotationComposer(
            $db: $db,
            $table: $db.crops,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AgronomicGuidelinesTableTableManager
    extends
        RootTableManager<
          _$DssDatabase,
          $AgronomicGuidelinesTable,
          AgronomicGuidelineRow,
          $$AgronomicGuidelinesTableFilterComposer,
          $$AgronomicGuidelinesTableOrderingComposer,
          $$AgronomicGuidelinesTableAnnotationComposer,
          $$AgronomicGuidelinesTableCreateCompanionBuilder,
          $$AgronomicGuidelinesTableUpdateCompanionBuilder,
          (AgronomicGuidelineRow, $$AgronomicGuidelinesTableReferences),
          AgronomicGuidelineRow,
          PrefetchHooks Function({bool cropId})
        > {
  $$AgronomicGuidelinesTableTableManager(
    _$DssDatabase db,
    $AgronomicGuidelinesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AgronomicGuidelinesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AgronomicGuidelinesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$AgronomicGuidelinesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> cropId = const Value.absent(),
                Value<String?> sowDateColdRaw = const Value.absent(),
                Value<String?> sowDateWarmRaw = const Value.absent(),
                Value<double?> seedDrillKgMin = const Value.absent(),
                Value<double?> seedDrillKgMax = const Value.absent(),
                Value<double?> seedBroadcastKgMin = const Value.absent(),
                Value<double?> seedBroadcastKgMax = const Value.absent(),
                Value<double?> ureaKgPerJerib = const Value.absent(),
                Value<double?> dapKgPerJerib = const Value.absent(),
                Value<double?> organicTonsPerJerib = const Value.absent(),
                Value<String?> remarks = const Value.absent(),
                Value<String> citationKey = const Value.absent(),
              }) => AgronomicGuidelinesCompanion(
                id: id,
                cropId: cropId,
                sowDateColdRaw: sowDateColdRaw,
                sowDateWarmRaw: sowDateWarmRaw,
                seedDrillKgMin: seedDrillKgMin,
                seedDrillKgMax: seedDrillKgMax,
                seedBroadcastKgMin: seedBroadcastKgMin,
                seedBroadcastKgMax: seedBroadcastKgMax,
                ureaKgPerJerib: ureaKgPerJerib,
                dapKgPerJerib: dapKgPerJerib,
                organicTonsPerJerib: organicTonsPerJerib,
                remarks: remarks,
                citationKey: citationKey,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int cropId,
                Value<String?> sowDateColdRaw = const Value.absent(),
                Value<String?> sowDateWarmRaw = const Value.absent(),
                Value<double?> seedDrillKgMin = const Value.absent(),
                Value<double?> seedDrillKgMax = const Value.absent(),
                Value<double?> seedBroadcastKgMin = const Value.absent(),
                Value<double?> seedBroadcastKgMax = const Value.absent(),
                Value<double?> ureaKgPerJerib = const Value.absent(),
                Value<double?> dapKgPerJerib = const Value.absent(),
                Value<double?> organicTonsPerJerib = const Value.absent(),
                Value<String?> remarks = const Value.absent(),
                Value<String> citationKey = const Value.absent(),
              }) => AgronomicGuidelinesCompanion.insert(
                id: id,
                cropId: cropId,
                sowDateColdRaw: sowDateColdRaw,
                sowDateWarmRaw: sowDateWarmRaw,
                seedDrillKgMin: seedDrillKgMin,
                seedDrillKgMax: seedDrillKgMax,
                seedBroadcastKgMin: seedBroadcastKgMin,
                seedBroadcastKgMax: seedBroadcastKgMax,
                ureaKgPerJerib: ureaKgPerJerib,
                dapKgPerJerib: dapKgPerJerib,
                organicTonsPerJerib: organicTonsPerJerib,
                remarks: remarks,
                citationKey: citationKey,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$AgronomicGuidelinesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({cropId = false}) {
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
                    if (cropId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.cropId,
                                referencedTable:
                                    $$AgronomicGuidelinesTableReferences
                                        ._cropIdTable(db),
                                referencedColumn:
                                    $$AgronomicGuidelinesTableReferences
                                        ._cropIdTable(db)
                                        .cropId,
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

typedef $$AgronomicGuidelinesTableProcessedTableManager =
    ProcessedTableManager<
      _$DssDatabase,
      $AgronomicGuidelinesTable,
      AgronomicGuidelineRow,
      $$AgronomicGuidelinesTableFilterComposer,
      $$AgronomicGuidelinesTableOrderingComposer,
      $$AgronomicGuidelinesTableAnnotationComposer,
      $$AgronomicGuidelinesTableCreateCompanionBuilder,
      $$AgronomicGuidelinesTableUpdateCompanionBuilder,
      (AgronomicGuidelineRow, $$AgronomicGuidelinesTableReferences),
      AgronomicGuidelineRow,
      PrefetchHooks Function({bool cropId})
    >;
typedef $$CropCalendarTableCreateCompanionBuilder =
    CropCalendarCompanion Function({
      Value<int> id,
      required int cropId,
      Value<int?> sowStartWeek,
      Value<int?> sowStartMonth,
      Value<int?> sowEndWeek,
      Value<int?> sowEndMonth,
      Value<int?> harvestStartWeek,
      Value<int?> harvestStartMonth,
      Value<int?> harvestEndWeek,
      Value<int?> harvestEndMonth,
      Value<int> hasCompleteData,
      Value<String> citationKey,
    });
typedef $$CropCalendarTableUpdateCompanionBuilder =
    CropCalendarCompanion Function({
      Value<int> id,
      Value<int> cropId,
      Value<int?> sowStartWeek,
      Value<int?> sowStartMonth,
      Value<int?> sowEndWeek,
      Value<int?> sowEndMonth,
      Value<int?> harvestStartWeek,
      Value<int?> harvestStartMonth,
      Value<int?> harvestEndWeek,
      Value<int?> harvestEndMonth,
      Value<int> hasCompleteData,
      Value<String> citationKey,
    });

final class $$CropCalendarTableReferences
    extends BaseReferences<_$DssDatabase, $CropCalendarTable, CropCalendarRow> {
  $$CropCalendarTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CropsTable _cropIdTable(_$DssDatabase db) => db.crops.createAlias(
    $_aliasNameGenerator(db.cropCalendar.cropId, db.crops.cropId),
  );

  $$CropsTableProcessedTableManager get cropId {
    final $_column = $_itemColumn<int>('crop_id')!;

    final manager = $$CropsTableTableManager(
      $_db,
      $_db.crops,
    ).filter((f) => f.cropId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_cropIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CropCalendarTableFilterComposer
    extends Composer<_$DssDatabase, $CropCalendarTable> {
  $$CropCalendarTableFilterComposer({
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

  ColumnFilters<int> get sowStartWeek => $composableBuilder(
    column: $table.sowStartWeek,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sowStartMonth => $composableBuilder(
    column: $table.sowStartMonth,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sowEndWeek => $composableBuilder(
    column: $table.sowEndWeek,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sowEndMonth => $composableBuilder(
    column: $table.sowEndMonth,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get harvestStartWeek => $composableBuilder(
    column: $table.harvestStartWeek,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get harvestStartMonth => $composableBuilder(
    column: $table.harvestStartMonth,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get harvestEndWeek => $composableBuilder(
    column: $table.harvestEndWeek,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get harvestEndMonth => $composableBuilder(
    column: $table.harvestEndMonth,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hasCompleteData => $composableBuilder(
    column: $table.hasCompleteData,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get citationKey => $composableBuilder(
    column: $table.citationKey,
    builder: (column) => ColumnFilters(column),
  );

  $$CropsTableFilterComposer get cropId {
    final $$CropsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cropId,
      referencedTable: $db.crops,
      getReferencedColumn: (t) => t.cropId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CropsTableFilterComposer(
            $db: $db,
            $table: $db.crops,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CropCalendarTableOrderingComposer
    extends Composer<_$DssDatabase, $CropCalendarTable> {
  $$CropCalendarTableOrderingComposer({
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

  ColumnOrderings<int> get sowStartWeek => $composableBuilder(
    column: $table.sowStartWeek,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sowStartMonth => $composableBuilder(
    column: $table.sowStartMonth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sowEndWeek => $composableBuilder(
    column: $table.sowEndWeek,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sowEndMonth => $composableBuilder(
    column: $table.sowEndMonth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get harvestStartWeek => $composableBuilder(
    column: $table.harvestStartWeek,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get harvestStartMonth => $composableBuilder(
    column: $table.harvestStartMonth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get harvestEndWeek => $composableBuilder(
    column: $table.harvestEndWeek,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get harvestEndMonth => $composableBuilder(
    column: $table.harvestEndMonth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hasCompleteData => $composableBuilder(
    column: $table.hasCompleteData,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get citationKey => $composableBuilder(
    column: $table.citationKey,
    builder: (column) => ColumnOrderings(column),
  );

  $$CropsTableOrderingComposer get cropId {
    final $$CropsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cropId,
      referencedTable: $db.crops,
      getReferencedColumn: (t) => t.cropId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CropsTableOrderingComposer(
            $db: $db,
            $table: $db.crops,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CropCalendarTableAnnotationComposer
    extends Composer<_$DssDatabase, $CropCalendarTable> {
  $$CropCalendarTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get sowStartWeek => $composableBuilder(
    column: $table.sowStartWeek,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sowStartMonth => $composableBuilder(
    column: $table.sowStartMonth,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sowEndWeek => $composableBuilder(
    column: $table.sowEndWeek,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sowEndMonth => $composableBuilder(
    column: $table.sowEndMonth,
    builder: (column) => column,
  );

  GeneratedColumn<int> get harvestStartWeek => $composableBuilder(
    column: $table.harvestStartWeek,
    builder: (column) => column,
  );

  GeneratedColumn<int> get harvestStartMonth => $composableBuilder(
    column: $table.harvestStartMonth,
    builder: (column) => column,
  );

  GeneratedColumn<int> get harvestEndWeek => $composableBuilder(
    column: $table.harvestEndWeek,
    builder: (column) => column,
  );

  GeneratedColumn<int> get harvestEndMonth => $composableBuilder(
    column: $table.harvestEndMonth,
    builder: (column) => column,
  );

  GeneratedColumn<int> get hasCompleteData => $composableBuilder(
    column: $table.hasCompleteData,
    builder: (column) => column,
  );

  GeneratedColumn<String> get citationKey => $composableBuilder(
    column: $table.citationKey,
    builder: (column) => column,
  );

  $$CropsTableAnnotationComposer get cropId {
    final $$CropsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cropId,
      referencedTable: $db.crops,
      getReferencedColumn: (t) => t.cropId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CropsTableAnnotationComposer(
            $db: $db,
            $table: $db.crops,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CropCalendarTableTableManager
    extends
        RootTableManager<
          _$DssDatabase,
          $CropCalendarTable,
          CropCalendarRow,
          $$CropCalendarTableFilterComposer,
          $$CropCalendarTableOrderingComposer,
          $$CropCalendarTableAnnotationComposer,
          $$CropCalendarTableCreateCompanionBuilder,
          $$CropCalendarTableUpdateCompanionBuilder,
          (CropCalendarRow, $$CropCalendarTableReferences),
          CropCalendarRow,
          PrefetchHooks Function({bool cropId})
        > {
  $$CropCalendarTableTableManager(_$DssDatabase db, $CropCalendarTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CropCalendarTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CropCalendarTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CropCalendarTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> cropId = const Value.absent(),
                Value<int?> sowStartWeek = const Value.absent(),
                Value<int?> sowStartMonth = const Value.absent(),
                Value<int?> sowEndWeek = const Value.absent(),
                Value<int?> sowEndMonth = const Value.absent(),
                Value<int?> harvestStartWeek = const Value.absent(),
                Value<int?> harvestStartMonth = const Value.absent(),
                Value<int?> harvestEndWeek = const Value.absent(),
                Value<int?> harvestEndMonth = const Value.absent(),
                Value<int> hasCompleteData = const Value.absent(),
                Value<String> citationKey = const Value.absent(),
              }) => CropCalendarCompanion(
                id: id,
                cropId: cropId,
                sowStartWeek: sowStartWeek,
                sowStartMonth: sowStartMonth,
                sowEndWeek: sowEndWeek,
                sowEndMonth: sowEndMonth,
                harvestStartWeek: harvestStartWeek,
                harvestStartMonth: harvestStartMonth,
                harvestEndWeek: harvestEndWeek,
                harvestEndMonth: harvestEndMonth,
                hasCompleteData: hasCompleteData,
                citationKey: citationKey,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int cropId,
                Value<int?> sowStartWeek = const Value.absent(),
                Value<int?> sowStartMonth = const Value.absent(),
                Value<int?> sowEndWeek = const Value.absent(),
                Value<int?> sowEndMonth = const Value.absent(),
                Value<int?> harvestStartWeek = const Value.absent(),
                Value<int?> harvestStartMonth = const Value.absent(),
                Value<int?> harvestEndWeek = const Value.absent(),
                Value<int?> harvestEndMonth = const Value.absent(),
                Value<int> hasCompleteData = const Value.absent(),
                Value<String> citationKey = const Value.absent(),
              }) => CropCalendarCompanion.insert(
                id: id,
                cropId: cropId,
                sowStartWeek: sowStartWeek,
                sowStartMonth: sowStartMonth,
                sowEndWeek: sowEndWeek,
                sowEndMonth: sowEndMonth,
                harvestStartWeek: harvestStartWeek,
                harvestStartMonth: harvestStartMonth,
                harvestEndWeek: harvestEndWeek,
                harvestEndMonth: harvestEndMonth,
                hasCompleteData: hasCompleteData,
                citationKey: citationKey,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$CropCalendarTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({cropId = false}) {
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
                    if (cropId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.cropId,
                                referencedTable: $$CropCalendarTableReferences
                                    ._cropIdTable(db),
                                referencedColumn: $$CropCalendarTableReferences
                                    ._cropIdTable(db)
                                    .cropId,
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

typedef $$CropCalendarTableProcessedTableManager =
    ProcessedTableManager<
      _$DssDatabase,
      $CropCalendarTable,
      CropCalendarRow,
      $$CropCalendarTableFilterComposer,
      $$CropCalendarTableOrderingComposer,
      $$CropCalendarTableAnnotationComposer,
      $$CropCalendarTableCreateCompanionBuilder,
      $$CropCalendarTableUpdateCompanionBuilder,
      (CropCalendarRow, $$CropCalendarTableReferences),
      CropCalendarRow,
      PrefetchHooks Function({bool cropId})
    >;
typedef $$ProductionAreaTableCreateCompanionBuilder =
    ProductionAreaCompanion Function({
      Value<int> id,
      Value<int?> provinceId,
      Value<int> isNationalTotal,
      required int cropId,
      Value<double?> areaHa,
      Value<double?> yieldTPerHa,
      Value<double?> productionT,
      Value<String> citationKey,
    });
typedef $$ProductionAreaTableUpdateCompanionBuilder =
    ProductionAreaCompanion Function({
      Value<int> id,
      Value<int?> provinceId,
      Value<int> isNationalTotal,
      Value<int> cropId,
      Value<double?> areaHa,
      Value<double?> yieldTPerHa,
      Value<double?> productionT,
      Value<String> citationKey,
    });

final class $$ProductionAreaTableReferences
    extends
        BaseReferences<_$DssDatabase, $ProductionAreaTable, ProductionAreaRow> {
  $$ProductionAreaTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ProvincesTable _provinceIdTable(_$DssDatabase db) =>
      db.provinces.createAlias(
        $_aliasNameGenerator(
          db.productionArea.provinceId,
          db.provinces.provinceId,
        ),
      );

  $$ProvincesTableProcessedTableManager? get provinceId {
    final $_column = $_itemColumn<int>('province_id');
    if ($_column == null) return null;
    final manager = $$ProvincesTableTableManager(
      $_db,
      $_db.provinces,
    ).filter((f) => f.provinceId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_provinceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $CropsTable _cropIdTable(_$DssDatabase db) => db.crops.createAlias(
    $_aliasNameGenerator(db.productionArea.cropId, db.crops.cropId),
  );

  $$CropsTableProcessedTableManager get cropId {
    final $_column = $_itemColumn<int>('crop_id')!;

    final manager = $$CropsTableTableManager(
      $_db,
      $_db.crops,
    ).filter((f) => f.cropId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_cropIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ProductionAreaTableFilterComposer
    extends Composer<_$DssDatabase, $ProductionAreaTable> {
  $$ProductionAreaTableFilterComposer({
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

  ColumnFilters<int> get isNationalTotal => $composableBuilder(
    column: $table.isNationalTotal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get areaHa => $composableBuilder(
    column: $table.areaHa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get yieldTPerHa => $composableBuilder(
    column: $table.yieldTPerHa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get productionT => $composableBuilder(
    column: $table.productionT,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get citationKey => $composableBuilder(
    column: $table.citationKey,
    builder: (column) => ColumnFilters(column),
  );

  $$ProvincesTableFilterComposer get provinceId {
    final $$ProvincesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.provinceId,
      referencedTable: $db.provinces,
      getReferencedColumn: (t) => t.provinceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProvincesTableFilterComposer(
            $db: $db,
            $table: $db.provinces,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CropsTableFilterComposer get cropId {
    final $$CropsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cropId,
      referencedTable: $db.crops,
      getReferencedColumn: (t) => t.cropId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CropsTableFilterComposer(
            $db: $db,
            $table: $db.crops,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProductionAreaTableOrderingComposer
    extends Composer<_$DssDatabase, $ProductionAreaTable> {
  $$ProductionAreaTableOrderingComposer({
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

  ColumnOrderings<int> get isNationalTotal => $composableBuilder(
    column: $table.isNationalTotal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get areaHa => $composableBuilder(
    column: $table.areaHa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get yieldTPerHa => $composableBuilder(
    column: $table.yieldTPerHa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get productionT => $composableBuilder(
    column: $table.productionT,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get citationKey => $composableBuilder(
    column: $table.citationKey,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProvincesTableOrderingComposer get provinceId {
    final $$ProvincesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.provinceId,
      referencedTable: $db.provinces,
      getReferencedColumn: (t) => t.provinceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProvincesTableOrderingComposer(
            $db: $db,
            $table: $db.provinces,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CropsTableOrderingComposer get cropId {
    final $$CropsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cropId,
      referencedTable: $db.crops,
      getReferencedColumn: (t) => t.cropId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CropsTableOrderingComposer(
            $db: $db,
            $table: $db.crops,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProductionAreaTableAnnotationComposer
    extends Composer<_$DssDatabase, $ProductionAreaTable> {
  $$ProductionAreaTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get isNationalTotal => $composableBuilder(
    column: $table.isNationalTotal,
    builder: (column) => column,
  );

  GeneratedColumn<double> get areaHa =>
      $composableBuilder(column: $table.areaHa, builder: (column) => column);

  GeneratedColumn<double> get yieldTPerHa => $composableBuilder(
    column: $table.yieldTPerHa,
    builder: (column) => column,
  );

  GeneratedColumn<double> get productionT => $composableBuilder(
    column: $table.productionT,
    builder: (column) => column,
  );

  GeneratedColumn<String> get citationKey => $composableBuilder(
    column: $table.citationKey,
    builder: (column) => column,
  );

  $$ProvincesTableAnnotationComposer get provinceId {
    final $$ProvincesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.provinceId,
      referencedTable: $db.provinces,
      getReferencedColumn: (t) => t.provinceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProvincesTableAnnotationComposer(
            $db: $db,
            $table: $db.provinces,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CropsTableAnnotationComposer get cropId {
    final $$CropsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cropId,
      referencedTable: $db.crops,
      getReferencedColumn: (t) => t.cropId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CropsTableAnnotationComposer(
            $db: $db,
            $table: $db.crops,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProductionAreaTableTableManager
    extends
        RootTableManager<
          _$DssDatabase,
          $ProductionAreaTable,
          ProductionAreaRow,
          $$ProductionAreaTableFilterComposer,
          $$ProductionAreaTableOrderingComposer,
          $$ProductionAreaTableAnnotationComposer,
          $$ProductionAreaTableCreateCompanionBuilder,
          $$ProductionAreaTableUpdateCompanionBuilder,
          (ProductionAreaRow, $$ProductionAreaTableReferences),
          ProductionAreaRow,
          PrefetchHooks Function({bool provinceId, bool cropId})
        > {
  $$ProductionAreaTableTableManager(
    _$DssDatabase db,
    $ProductionAreaTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProductionAreaTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProductionAreaTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProductionAreaTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> provinceId = const Value.absent(),
                Value<int> isNationalTotal = const Value.absent(),
                Value<int> cropId = const Value.absent(),
                Value<double?> areaHa = const Value.absent(),
                Value<double?> yieldTPerHa = const Value.absent(),
                Value<double?> productionT = const Value.absent(),
                Value<String> citationKey = const Value.absent(),
              }) => ProductionAreaCompanion(
                id: id,
                provinceId: provinceId,
                isNationalTotal: isNationalTotal,
                cropId: cropId,
                areaHa: areaHa,
                yieldTPerHa: yieldTPerHa,
                productionT: productionT,
                citationKey: citationKey,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> provinceId = const Value.absent(),
                Value<int> isNationalTotal = const Value.absent(),
                required int cropId,
                Value<double?> areaHa = const Value.absent(),
                Value<double?> yieldTPerHa = const Value.absent(),
                Value<double?> productionT = const Value.absent(),
                Value<String> citationKey = const Value.absent(),
              }) => ProductionAreaCompanion.insert(
                id: id,
                provinceId: provinceId,
                isNationalTotal: isNationalTotal,
                cropId: cropId,
                areaHa: areaHa,
                yieldTPerHa: yieldTPerHa,
                productionT: productionT,
                citationKey: citationKey,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ProductionAreaTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({provinceId = false, cropId = false}) {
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
                    if (provinceId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.provinceId,
                                referencedTable: $$ProductionAreaTableReferences
                                    ._provinceIdTable(db),
                                referencedColumn:
                                    $$ProductionAreaTableReferences
                                        ._provinceIdTable(db)
                                        .provinceId,
                              )
                              as T;
                    }
                    if (cropId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.cropId,
                                referencedTable: $$ProductionAreaTableReferences
                                    ._cropIdTable(db),
                                referencedColumn:
                                    $$ProductionAreaTableReferences
                                        ._cropIdTable(db)
                                        .cropId,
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

typedef $$ProductionAreaTableProcessedTableManager =
    ProcessedTableManager<
      _$DssDatabase,
      $ProductionAreaTable,
      ProductionAreaRow,
      $$ProductionAreaTableFilterComposer,
      $$ProductionAreaTableOrderingComposer,
      $$ProductionAreaTableAnnotationComposer,
      $$ProductionAreaTableCreateCompanionBuilder,
      $$ProductionAreaTableUpdateCompanionBuilder,
      (ProductionAreaRow, $$ProductionAreaTableReferences),
      ProductionAreaRow,
      PrefetchHooks Function({bool provinceId, bool cropId})
    >;
typedef $$FertilizerImportsTableCreateCompanionBuilder =
    FertilizerImportsCompanion Function({
      Value<int> id,
      required String fertilizerNameDari,
      Value<String?> unit,
      Value<double?> quantityKg,
      Value<double?> valueUsd,
      required int yearSolarHijri,
      Value<String> citationKey,
    });
typedef $$FertilizerImportsTableUpdateCompanionBuilder =
    FertilizerImportsCompanion Function({
      Value<int> id,
      Value<String> fertilizerNameDari,
      Value<String?> unit,
      Value<double?> quantityKg,
      Value<double?> valueUsd,
      Value<int> yearSolarHijri,
      Value<String> citationKey,
    });

class $$FertilizerImportsTableFilterComposer
    extends Composer<_$DssDatabase, $FertilizerImportsTable> {
  $$FertilizerImportsTableFilterComposer({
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

  ColumnFilters<String> get fertilizerNameDari => $composableBuilder(
    column: $table.fertilizerNameDari,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get quantityKg => $composableBuilder(
    column: $table.quantityKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get valueUsd => $composableBuilder(
    column: $table.valueUsd,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get yearSolarHijri => $composableBuilder(
    column: $table.yearSolarHijri,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get citationKey => $composableBuilder(
    column: $table.citationKey,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FertilizerImportsTableOrderingComposer
    extends Composer<_$DssDatabase, $FertilizerImportsTable> {
  $$FertilizerImportsTableOrderingComposer({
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

  ColumnOrderings<String> get fertilizerNameDari => $composableBuilder(
    column: $table.fertilizerNameDari,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get quantityKg => $composableBuilder(
    column: $table.quantityKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get valueUsd => $composableBuilder(
    column: $table.valueUsd,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get yearSolarHijri => $composableBuilder(
    column: $table.yearSolarHijri,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get citationKey => $composableBuilder(
    column: $table.citationKey,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FertilizerImportsTableAnnotationComposer
    extends Composer<_$DssDatabase, $FertilizerImportsTable> {
  $$FertilizerImportsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get fertilizerNameDari => $composableBuilder(
    column: $table.fertilizerNameDari,
    builder: (column) => column,
  );

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);

  GeneratedColumn<double> get quantityKg => $composableBuilder(
    column: $table.quantityKg,
    builder: (column) => column,
  );

  GeneratedColumn<double> get valueUsd =>
      $composableBuilder(column: $table.valueUsd, builder: (column) => column);

  GeneratedColumn<int> get yearSolarHijri => $composableBuilder(
    column: $table.yearSolarHijri,
    builder: (column) => column,
  );

  GeneratedColumn<String> get citationKey => $composableBuilder(
    column: $table.citationKey,
    builder: (column) => column,
  );
}

class $$FertilizerImportsTableTableManager
    extends
        RootTableManager<
          _$DssDatabase,
          $FertilizerImportsTable,
          FertilizerImportRow,
          $$FertilizerImportsTableFilterComposer,
          $$FertilizerImportsTableOrderingComposer,
          $$FertilizerImportsTableAnnotationComposer,
          $$FertilizerImportsTableCreateCompanionBuilder,
          $$FertilizerImportsTableUpdateCompanionBuilder,
          (
            FertilizerImportRow,
            BaseReferences<
              _$DssDatabase,
              $FertilizerImportsTable,
              FertilizerImportRow
            >,
          ),
          FertilizerImportRow,
          PrefetchHooks Function()
        > {
  $$FertilizerImportsTableTableManager(
    _$DssDatabase db,
    $FertilizerImportsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FertilizerImportsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FertilizerImportsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FertilizerImportsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> fertilizerNameDari = const Value.absent(),
                Value<String?> unit = const Value.absent(),
                Value<double?> quantityKg = const Value.absent(),
                Value<double?> valueUsd = const Value.absent(),
                Value<int> yearSolarHijri = const Value.absent(),
                Value<String> citationKey = const Value.absent(),
              }) => FertilizerImportsCompanion(
                id: id,
                fertilizerNameDari: fertilizerNameDari,
                unit: unit,
                quantityKg: quantityKg,
                valueUsd: valueUsd,
                yearSolarHijri: yearSolarHijri,
                citationKey: citationKey,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String fertilizerNameDari,
                Value<String?> unit = const Value.absent(),
                Value<double?> quantityKg = const Value.absent(),
                Value<double?> valueUsd = const Value.absent(),
                required int yearSolarHijri,
                Value<String> citationKey = const Value.absent(),
              }) => FertilizerImportsCompanion.insert(
                id: id,
                fertilizerNameDari: fertilizerNameDari,
                unit: unit,
                quantityKg: quantityKg,
                valueUsd: valueUsd,
                yearSolarHijri: yearSolarHijri,
                citationKey: citationKey,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FertilizerImportsTableProcessedTableManager =
    ProcessedTableManager<
      _$DssDatabase,
      $FertilizerImportsTable,
      FertilizerImportRow,
      $$FertilizerImportsTableFilterComposer,
      $$FertilizerImportsTableOrderingComposer,
      $$FertilizerImportsTableAnnotationComposer,
      $$FertilizerImportsTableCreateCompanionBuilder,
      $$FertilizerImportsTableUpdateCompanionBuilder,
      (
        FertilizerImportRow,
        BaseReferences<
          _$DssDatabase,
          $FertilizerImportsTable,
          FertilizerImportRow
        >,
      ),
      FertilizerImportRow,
      PrefetchHooks Function()
    >;
typedef $$SoilTypesSimpleTableCreateCompanionBuilder =
    SoilTypesSimpleCompanion Function({
      Value<int> id,
      required String nameDari,
      Value<String?> namePashto,
      Value<String?> nameEnglish,
      Value<String?> description,
      Value<String?> identificationHint,
      Value<String?> faoClassDefault,
      Value<String> citationKey,
    });
typedef $$SoilTypesSimpleTableUpdateCompanionBuilder =
    SoilTypesSimpleCompanion Function({
      Value<int> id,
      Value<String> nameDari,
      Value<String?> namePashto,
      Value<String?> nameEnglish,
      Value<String?> description,
      Value<String?> identificationHint,
      Value<String?> faoClassDefault,
      Value<String> citationKey,
    });

final class $$SoilTypesSimpleTableReferences
    extends
        BaseReferences<
          _$DssDatabase,
          $SoilTypesSimpleTable,
          SoilTypeSimpleRow
        > {
  $$SoilTypesSimpleTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$SoilSimpleToFaoTable, List<SoilSimpleToFaoRow>>
  _soilSimpleToFaoRefsTable(_$DssDatabase db) => MultiTypedResultKey.fromTable(
    db.soilSimpleToFao,
    aliasName: $_aliasNameGenerator(
      db.soilTypesSimple.id,
      db.soilSimpleToFao.soilSimpleId,
    ),
  );

  $$SoilSimpleToFaoTableProcessedTableManager get soilSimpleToFaoRefs {
    final manager = $$SoilSimpleToFaoTableTableManager(
      $_db,
      $_db.soilSimpleToFao,
    ).filter((f) => f.soilSimpleId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _soilSimpleToFaoRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $SoilFertilizerAdjustmentsTable,
    List<SoilFertilizerAdjustmentRow>
  >
  _soilFertilizerAdjustmentsRefsTable(_$DssDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.soilFertilizerAdjustments,
        aliasName: $_aliasNameGenerator(
          db.soilTypesSimple.id,
          db.soilFertilizerAdjustments.soilSimpleId,
        ),
      );

  $$SoilFertilizerAdjustmentsTableProcessedTableManager
  get soilFertilizerAdjustmentsRefs {
    final manager = $$SoilFertilizerAdjustmentsTableTableManager(
      $_db,
      $_db.soilFertilizerAdjustments,
    ).filter((f) => f.soilSimpleId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _soilFertilizerAdjustmentsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SoilTypesSimpleTableFilterComposer
    extends Composer<_$DssDatabase, $SoilTypesSimpleTable> {
  $$SoilTypesSimpleTableFilterComposer({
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

  ColumnFilters<String> get nameDari => $composableBuilder(
    column: $table.nameDari,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get namePashto => $composableBuilder(
    column: $table.namePashto,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameEnglish => $composableBuilder(
    column: $table.nameEnglish,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get identificationHint => $composableBuilder(
    column: $table.identificationHint,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get faoClassDefault => $composableBuilder(
    column: $table.faoClassDefault,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get citationKey => $composableBuilder(
    column: $table.citationKey,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> soilSimpleToFaoRefs(
    Expression<bool> Function($$SoilSimpleToFaoTableFilterComposer f) f,
  ) {
    final $$SoilSimpleToFaoTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.soilSimpleToFao,
      getReferencedColumn: (t) => t.soilSimpleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SoilSimpleToFaoTableFilterComposer(
            $db: $db,
            $table: $db.soilSimpleToFao,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> soilFertilizerAdjustmentsRefs(
    Expression<bool> Function($$SoilFertilizerAdjustmentsTableFilterComposer f)
    f,
  ) {
    final $$SoilFertilizerAdjustmentsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.soilFertilizerAdjustments,
          getReferencedColumn: (t) => t.soilSimpleId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$SoilFertilizerAdjustmentsTableFilterComposer(
                $db: $db,
                $table: $db.soilFertilizerAdjustments,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$SoilTypesSimpleTableOrderingComposer
    extends Composer<_$DssDatabase, $SoilTypesSimpleTable> {
  $$SoilTypesSimpleTableOrderingComposer({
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

  ColumnOrderings<String> get nameDari => $composableBuilder(
    column: $table.nameDari,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get namePashto => $composableBuilder(
    column: $table.namePashto,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameEnglish => $composableBuilder(
    column: $table.nameEnglish,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get identificationHint => $composableBuilder(
    column: $table.identificationHint,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get faoClassDefault => $composableBuilder(
    column: $table.faoClassDefault,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get citationKey => $composableBuilder(
    column: $table.citationKey,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SoilTypesSimpleTableAnnotationComposer
    extends Composer<_$DssDatabase, $SoilTypesSimpleTable> {
  $$SoilTypesSimpleTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nameDari =>
      $composableBuilder(column: $table.nameDari, builder: (column) => column);

  GeneratedColumn<String> get namePashto => $composableBuilder(
    column: $table.namePashto,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nameEnglish => $composableBuilder(
    column: $table.nameEnglish,
    builder: (column) => column,
  );

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get identificationHint => $composableBuilder(
    column: $table.identificationHint,
    builder: (column) => column,
  );

  GeneratedColumn<String> get faoClassDefault => $composableBuilder(
    column: $table.faoClassDefault,
    builder: (column) => column,
  );

  GeneratedColumn<String> get citationKey => $composableBuilder(
    column: $table.citationKey,
    builder: (column) => column,
  );

  Expression<T> soilSimpleToFaoRefs<T extends Object>(
    Expression<T> Function($$SoilSimpleToFaoTableAnnotationComposer a) f,
  ) {
    final $$SoilSimpleToFaoTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.soilSimpleToFao,
      getReferencedColumn: (t) => t.soilSimpleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SoilSimpleToFaoTableAnnotationComposer(
            $db: $db,
            $table: $db.soilSimpleToFao,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> soilFertilizerAdjustmentsRefs<T extends Object>(
    Expression<T> Function($$SoilFertilizerAdjustmentsTableAnnotationComposer a)
    f,
  ) {
    final $$SoilFertilizerAdjustmentsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.soilFertilizerAdjustments,
          getReferencedColumn: (t) => t.soilSimpleId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$SoilFertilizerAdjustmentsTableAnnotationComposer(
                $db: $db,
                $table: $db.soilFertilizerAdjustments,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$SoilTypesSimpleTableTableManager
    extends
        RootTableManager<
          _$DssDatabase,
          $SoilTypesSimpleTable,
          SoilTypeSimpleRow,
          $$SoilTypesSimpleTableFilterComposer,
          $$SoilTypesSimpleTableOrderingComposer,
          $$SoilTypesSimpleTableAnnotationComposer,
          $$SoilTypesSimpleTableCreateCompanionBuilder,
          $$SoilTypesSimpleTableUpdateCompanionBuilder,
          (SoilTypeSimpleRow, $$SoilTypesSimpleTableReferences),
          SoilTypeSimpleRow,
          PrefetchHooks Function({
            bool soilSimpleToFaoRefs,
            bool soilFertilizerAdjustmentsRefs,
          })
        > {
  $$SoilTypesSimpleTableTableManager(
    _$DssDatabase db,
    $SoilTypesSimpleTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SoilTypesSimpleTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SoilTypesSimpleTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SoilTypesSimpleTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> nameDari = const Value.absent(),
                Value<String?> namePashto = const Value.absent(),
                Value<String?> nameEnglish = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String?> identificationHint = const Value.absent(),
                Value<String?> faoClassDefault = const Value.absent(),
                Value<String> citationKey = const Value.absent(),
              }) => SoilTypesSimpleCompanion(
                id: id,
                nameDari: nameDari,
                namePashto: namePashto,
                nameEnglish: nameEnglish,
                description: description,
                identificationHint: identificationHint,
                faoClassDefault: faoClassDefault,
                citationKey: citationKey,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String nameDari,
                Value<String?> namePashto = const Value.absent(),
                Value<String?> nameEnglish = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String?> identificationHint = const Value.absent(),
                Value<String?> faoClassDefault = const Value.absent(),
                Value<String> citationKey = const Value.absent(),
              }) => SoilTypesSimpleCompanion.insert(
                id: id,
                nameDari: nameDari,
                namePashto: namePashto,
                nameEnglish: nameEnglish,
                description: description,
                identificationHint: identificationHint,
                faoClassDefault: faoClassDefault,
                citationKey: citationKey,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$SoilTypesSimpleTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                soilSimpleToFaoRefs = false,
                soilFertilizerAdjustmentsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (soilSimpleToFaoRefs) db.soilSimpleToFao,
                    if (soilFertilizerAdjustmentsRefs)
                      db.soilFertilizerAdjustments,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (soilSimpleToFaoRefs)
                        await $_getPrefetchedData<
                          SoilTypeSimpleRow,
                          $SoilTypesSimpleTable,
                          SoilSimpleToFaoRow
                        >(
                          currentTable: table,
                          referencedTable: $$SoilTypesSimpleTableReferences
                              ._soilSimpleToFaoRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SoilTypesSimpleTableReferences(
                                db,
                                table,
                                p0,
                              ).soilSimpleToFaoRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.soilSimpleId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (soilFertilizerAdjustmentsRefs)
                        await $_getPrefetchedData<
                          SoilTypeSimpleRow,
                          $SoilTypesSimpleTable,
                          SoilFertilizerAdjustmentRow
                        >(
                          currentTable: table,
                          referencedTable: $$SoilTypesSimpleTableReferences
                              ._soilFertilizerAdjustmentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SoilTypesSimpleTableReferences(
                                db,
                                table,
                                p0,
                              ).soilFertilizerAdjustmentsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.soilSimpleId == item.id,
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

typedef $$SoilTypesSimpleTableProcessedTableManager =
    ProcessedTableManager<
      _$DssDatabase,
      $SoilTypesSimpleTable,
      SoilTypeSimpleRow,
      $$SoilTypesSimpleTableFilterComposer,
      $$SoilTypesSimpleTableOrderingComposer,
      $$SoilTypesSimpleTableAnnotationComposer,
      $$SoilTypesSimpleTableCreateCompanionBuilder,
      $$SoilTypesSimpleTableUpdateCompanionBuilder,
      (SoilTypeSimpleRow, $$SoilTypesSimpleTableReferences),
      SoilTypeSimpleRow,
      PrefetchHooks Function({
        bool soilSimpleToFaoRefs,
        bool soilFertilizerAdjustmentsRefs,
      })
    >;
typedef $$SoilFaoClassesTableCreateCompanionBuilder =
    SoilFaoClassesCompanion Function({
      Value<int> id,
      required String faoClassCode,
      required String faoClassName,
      Value<String?> description,
      Value<String> citationKey,
    });
typedef $$SoilFaoClassesTableUpdateCompanionBuilder =
    SoilFaoClassesCompanion Function({
      Value<int> id,
      Value<String> faoClassCode,
      Value<String> faoClassName,
      Value<String?> description,
      Value<String> citationKey,
    });

final class $$SoilFaoClassesTableReferences
    extends
        BaseReferences<_$DssDatabase, $SoilFaoClassesTable, SoilFaoClassRow> {
  $$SoilFaoClassesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$SoilSimpleToFaoTable, List<SoilSimpleToFaoRow>>
  _soilSimpleToFaoRefsTable(_$DssDatabase db) => MultiTypedResultKey.fromTable(
    db.soilSimpleToFao,
    aliasName: $_aliasNameGenerator(
      db.soilFaoClasses.id,
      db.soilSimpleToFao.faoClassId,
    ),
  );

  $$SoilSimpleToFaoTableProcessedTableManager get soilSimpleToFaoRefs {
    final manager = $$SoilSimpleToFaoTableTableManager(
      $_db,
      $_db.soilSimpleToFao,
    ).filter((f) => f.faoClassId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _soilSimpleToFaoRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SoilFaoClassesTableFilterComposer
    extends Composer<_$DssDatabase, $SoilFaoClassesTable> {
  $$SoilFaoClassesTableFilterComposer({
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

  ColumnFilters<String> get faoClassCode => $composableBuilder(
    column: $table.faoClassCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get faoClassName => $composableBuilder(
    column: $table.faoClassName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get citationKey => $composableBuilder(
    column: $table.citationKey,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> soilSimpleToFaoRefs(
    Expression<bool> Function($$SoilSimpleToFaoTableFilterComposer f) f,
  ) {
    final $$SoilSimpleToFaoTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.soilSimpleToFao,
      getReferencedColumn: (t) => t.faoClassId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SoilSimpleToFaoTableFilterComposer(
            $db: $db,
            $table: $db.soilSimpleToFao,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SoilFaoClassesTableOrderingComposer
    extends Composer<_$DssDatabase, $SoilFaoClassesTable> {
  $$SoilFaoClassesTableOrderingComposer({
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

  ColumnOrderings<String> get faoClassCode => $composableBuilder(
    column: $table.faoClassCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get faoClassName => $composableBuilder(
    column: $table.faoClassName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get citationKey => $composableBuilder(
    column: $table.citationKey,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SoilFaoClassesTableAnnotationComposer
    extends Composer<_$DssDatabase, $SoilFaoClassesTable> {
  $$SoilFaoClassesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get faoClassCode => $composableBuilder(
    column: $table.faoClassCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get faoClassName => $composableBuilder(
    column: $table.faoClassName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get citationKey => $composableBuilder(
    column: $table.citationKey,
    builder: (column) => column,
  );

  Expression<T> soilSimpleToFaoRefs<T extends Object>(
    Expression<T> Function($$SoilSimpleToFaoTableAnnotationComposer a) f,
  ) {
    final $$SoilSimpleToFaoTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.soilSimpleToFao,
      getReferencedColumn: (t) => t.faoClassId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SoilSimpleToFaoTableAnnotationComposer(
            $db: $db,
            $table: $db.soilSimpleToFao,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SoilFaoClassesTableTableManager
    extends
        RootTableManager<
          _$DssDatabase,
          $SoilFaoClassesTable,
          SoilFaoClassRow,
          $$SoilFaoClassesTableFilterComposer,
          $$SoilFaoClassesTableOrderingComposer,
          $$SoilFaoClassesTableAnnotationComposer,
          $$SoilFaoClassesTableCreateCompanionBuilder,
          $$SoilFaoClassesTableUpdateCompanionBuilder,
          (SoilFaoClassRow, $$SoilFaoClassesTableReferences),
          SoilFaoClassRow,
          PrefetchHooks Function({bool soilSimpleToFaoRefs})
        > {
  $$SoilFaoClassesTableTableManager(
    _$DssDatabase db,
    $SoilFaoClassesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SoilFaoClassesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SoilFaoClassesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SoilFaoClassesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> faoClassCode = const Value.absent(),
                Value<String> faoClassName = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String> citationKey = const Value.absent(),
              }) => SoilFaoClassesCompanion(
                id: id,
                faoClassCode: faoClassCode,
                faoClassName: faoClassName,
                description: description,
                citationKey: citationKey,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String faoClassCode,
                required String faoClassName,
                Value<String?> description = const Value.absent(),
                Value<String> citationKey = const Value.absent(),
              }) => SoilFaoClassesCompanion.insert(
                id: id,
                faoClassCode: faoClassCode,
                faoClassName: faoClassName,
                description: description,
                citationKey: citationKey,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$SoilFaoClassesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({soilSimpleToFaoRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (soilSimpleToFaoRefs) db.soilSimpleToFao,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (soilSimpleToFaoRefs)
                    await $_getPrefetchedData<
                      SoilFaoClassRow,
                      $SoilFaoClassesTable,
                      SoilSimpleToFaoRow
                    >(
                      currentTable: table,
                      referencedTable: $$SoilFaoClassesTableReferences
                          ._soilSimpleToFaoRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$SoilFaoClassesTableReferences(
                            db,
                            table,
                            p0,
                          ).soilSimpleToFaoRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.faoClassId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$SoilFaoClassesTableProcessedTableManager =
    ProcessedTableManager<
      _$DssDatabase,
      $SoilFaoClassesTable,
      SoilFaoClassRow,
      $$SoilFaoClassesTableFilterComposer,
      $$SoilFaoClassesTableOrderingComposer,
      $$SoilFaoClassesTableAnnotationComposer,
      $$SoilFaoClassesTableCreateCompanionBuilder,
      $$SoilFaoClassesTableUpdateCompanionBuilder,
      (SoilFaoClassRow, $$SoilFaoClassesTableReferences),
      SoilFaoClassRow,
      PrefetchHooks Function({bool soilSimpleToFaoRefs})
    >;
typedef $$SoilSimpleToFaoTableCreateCompanionBuilder =
    SoilSimpleToFaoCompanion Function({
      required int soilSimpleId,
      required int faoClassId,
      Value<String?> prevalenceNote,
      Value<int> rowid,
    });
typedef $$SoilSimpleToFaoTableUpdateCompanionBuilder =
    SoilSimpleToFaoCompanion Function({
      Value<int> soilSimpleId,
      Value<int> faoClassId,
      Value<String?> prevalenceNote,
      Value<int> rowid,
    });

final class $$SoilSimpleToFaoTableReferences
    extends
        BaseReferences<
          _$DssDatabase,
          $SoilSimpleToFaoTable,
          SoilSimpleToFaoRow
        > {
  $$SoilSimpleToFaoTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $SoilTypesSimpleTable _soilSimpleIdTable(_$DssDatabase db) =>
      db.soilTypesSimple.createAlias(
        $_aliasNameGenerator(
          db.soilSimpleToFao.soilSimpleId,
          db.soilTypesSimple.id,
        ),
      );

  $$SoilTypesSimpleTableProcessedTableManager get soilSimpleId {
    final $_column = $_itemColumn<int>('soil_simple_id')!;

    final manager = $$SoilTypesSimpleTableTableManager(
      $_db,
      $_db.soilTypesSimple,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_soilSimpleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SoilFaoClassesTable _faoClassIdTable(_$DssDatabase db) =>
      db.soilFaoClasses.createAlias(
        $_aliasNameGenerator(
          db.soilSimpleToFao.faoClassId,
          db.soilFaoClasses.id,
        ),
      );

  $$SoilFaoClassesTableProcessedTableManager get faoClassId {
    final $_column = $_itemColumn<int>('fao_class_id')!;

    final manager = $$SoilFaoClassesTableTableManager(
      $_db,
      $_db.soilFaoClasses,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_faoClassIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SoilSimpleToFaoTableFilterComposer
    extends Composer<_$DssDatabase, $SoilSimpleToFaoTable> {
  $$SoilSimpleToFaoTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get prevalenceNote => $composableBuilder(
    column: $table.prevalenceNote,
    builder: (column) => ColumnFilters(column),
  );

  $$SoilTypesSimpleTableFilterComposer get soilSimpleId {
    final $$SoilTypesSimpleTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.soilSimpleId,
      referencedTable: $db.soilTypesSimple,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SoilTypesSimpleTableFilterComposer(
            $db: $db,
            $table: $db.soilTypesSimple,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SoilFaoClassesTableFilterComposer get faoClassId {
    final $$SoilFaoClassesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.faoClassId,
      referencedTable: $db.soilFaoClasses,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SoilFaoClassesTableFilterComposer(
            $db: $db,
            $table: $db.soilFaoClasses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SoilSimpleToFaoTableOrderingComposer
    extends Composer<_$DssDatabase, $SoilSimpleToFaoTable> {
  $$SoilSimpleToFaoTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get prevalenceNote => $composableBuilder(
    column: $table.prevalenceNote,
    builder: (column) => ColumnOrderings(column),
  );

  $$SoilTypesSimpleTableOrderingComposer get soilSimpleId {
    final $$SoilTypesSimpleTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.soilSimpleId,
      referencedTable: $db.soilTypesSimple,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SoilTypesSimpleTableOrderingComposer(
            $db: $db,
            $table: $db.soilTypesSimple,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SoilFaoClassesTableOrderingComposer get faoClassId {
    final $$SoilFaoClassesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.faoClassId,
      referencedTable: $db.soilFaoClasses,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SoilFaoClassesTableOrderingComposer(
            $db: $db,
            $table: $db.soilFaoClasses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SoilSimpleToFaoTableAnnotationComposer
    extends Composer<_$DssDatabase, $SoilSimpleToFaoTable> {
  $$SoilSimpleToFaoTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get prevalenceNote => $composableBuilder(
    column: $table.prevalenceNote,
    builder: (column) => column,
  );

  $$SoilTypesSimpleTableAnnotationComposer get soilSimpleId {
    final $$SoilTypesSimpleTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.soilSimpleId,
      referencedTable: $db.soilTypesSimple,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SoilTypesSimpleTableAnnotationComposer(
            $db: $db,
            $table: $db.soilTypesSimple,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SoilFaoClassesTableAnnotationComposer get faoClassId {
    final $$SoilFaoClassesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.faoClassId,
      referencedTable: $db.soilFaoClasses,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SoilFaoClassesTableAnnotationComposer(
            $db: $db,
            $table: $db.soilFaoClasses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SoilSimpleToFaoTableTableManager
    extends
        RootTableManager<
          _$DssDatabase,
          $SoilSimpleToFaoTable,
          SoilSimpleToFaoRow,
          $$SoilSimpleToFaoTableFilterComposer,
          $$SoilSimpleToFaoTableOrderingComposer,
          $$SoilSimpleToFaoTableAnnotationComposer,
          $$SoilSimpleToFaoTableCreateCompanionBuilder,
          $$SoilSimpleToFaoTableUpdateCompanionBuilder,
          (SoilSimpleToFaoRow, $$SoilSimpleToFaoTableReferences),
          SoilSimpleToFaoRow,
          PrefetchHooks Function({bool soilSimpleId, bool faoClassId})
        > {
  $$SoilSimpleToFaoTableTableManager(
    _$DssDatabase db,
    $SoilSimpleToFaoTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SoilSimpleToFaoTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SoilSimpleToFaoTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SoilSimpleToFaoTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> soilSimpleId = const Value.absent(),
                Value<int> faoClassId = const Value.absent(),
                Value<String?> prevalenceNote = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SoilSimpleToFaoCompanion(
                soilSimpleId: soilSimpleId,
                faoClassId: faoClassId,
                prevalenceNote: prevalenceNote,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int soilSimpleId,
                required int faoClassId,
                Value<String?> prevalenceNote = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SoilSimpleToFaoCompanion.insert(
                soilSimpleId: soilSimpleId,
                faoClassId: faoClassId,
                prevalenceNote: prevalenceNote,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$SoilSimpleToFaoTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({soilSimpleId = false, faoClassId = false}) {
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
                    if (soilSimpleId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.soilSimpleId,
                                referencedTable:
                                    $$SoilSimpleToFaoTableReferences
                                        ._soilSimpleIdTable(db),
                                referencedColumn:
                                    $$SoilSimpleToFaoTableReferences
                                        ._soilSimpleIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (faoClassId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.faoClassId,
                                referencedTable:
                                    $$SoilSimpleToFaoTableReferences
                                        ._faoClassIdTable(db),
                                referencedColumn:
                                    $$SoilSimpleToFaoTableReferences
                                        ._faoClassIdTable(db)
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

typedef $$SoilSimpleToFaoTableProcessedTableManager =
    ProcessedTableManager<
      _$DssDatabase,
      $SoilSimpleToFaoTable,
      SoilSimpleToFaoRow,
      $$SoilSimpleToFaoTableFilterComposer,
      $$SoilSimpleToFaoTableOrderingComposer,
      $$SoilSimpleToFaoTableAnnotationComposer,
      $$SoilSimpleToFaoTableCreateCompanionBuilder,
      $$SoilSimpleToFaoTableUpdateCompanionBuilder,
      (SoilSimpleToFaoRow, $$SoilSimpleToFaoTableReferences),
      SoilSimpleToFaoRow,
      PrefetchHooks Function({bool soilSimpleId, bool faoClassId})
    >;
typedef $$SoilFertilizerAdjustmentsTableCreateCompanionBuilder =
    SoilFertilizerAdjustmentsCompanion Function({
      Value<int> soilSimpleId,
      Value<double> ureaMultiplier,
      Value<double> dapMultiplier,
      Value<double> organicMultiplier,
      Value<String?> rationaleKey,
      Value<String?> citationKey,
      Value<int> requiresExpertReview,
    });
typedef $$SoilFertilizerAdjustmentsTableUpdateCompanionBuilder =
    SoilFertilizerAdjustmentsCompanion Function({
      Value<int> soilSimpleId,
      Value<double> ureaMultiplier,
      Value<double> dapMultiplier,
      Value<double> organicMultiplier,
      Value<String?> rationaleKey,
      Value<String?> citationKey,
      Value<int> requiresExpertReview,
    });

final class $$SoilFertilizerAdjustmentsTableReferences
    extends
        BaseReferences<
          _$DssDatabase,
          $SoilFertilizerAdjustmentsTable,
          SoilFertilizerAdjustmentRow
        > {
  $$SoilFertilizerAdjustmentsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $SoilTypesSimpleTable _soilSimpleIdTable(_$DssDatabase db) =>
      db.soilTypesSimple.createAlias(
        $_aliasNameGenerator(
          db.soilFertilizerAdjustments.soilSimpleId,
          db.soilTypesSimple.id,
        ),
      );

  $$SoilTypesSimpleTableProcessedTableManager get soilSimpleId {
    final $_column = $_itemColumn<int>('soil_simple_id')!;

    final manager = $$SoilTypesSimpleTableTableManager(
      $_db,
      $_db.soilTypesSimple,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_soilSimpleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SoilFertilizerAdjustmentsTableFilterComposer
    extends Composer<_$DssDatabase, $SoilFertilizerAdjustmentsTable> {
  $$SoilFertilizerAdjustmentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<double> get ureaMultiplier => $composableBuilder(
    column: $table.ureaMultiplier,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get dapMultiplier => $composableBuilder(
    column: $table.dapMultiplier,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get organicMultiplier => $composableBuilder(
    column: $table.organicMultiplier,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rationaleKey => $composableBuilder(
    column: $table.rationaleKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get citationKey => $composableBuilder(
    column: $table.citationKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get requiresExpertReview => $composableBuilder(
    column: $table.requiresExpertReview,
    builder: (column) => ColumnFilters(column),
  );

  $$SoilTypesSimpleTableFilterComposer get soilSimpleId {
    final $$SoilTypesSimpleTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.soilSimpleId,
      referencedTable: $db.soilTypesSimple,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SoilTypesSimpleTableFilterComposer(
            $db: $db,
            $table: $db.soilTypesSimple,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SoilFertilizerAdjustmentsTableOrderingComposer
    extends Composer<_$DssDatabase, $SoilFertilizerAdjustmentsTable> {
  $$SoilFertilizerAdjustmentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<double> get ureaMultiplier => $composableBuilder(
    column: $table.ureaMultiplier,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get dapMultiplier => $composableBuilder(
    column: $table.dapMultiplier,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get organicMultiplier => $composableBuilder(
    column: $table.organicMultiplier,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rationaleKey => $composableBuilder(
    column: $table.rationaleKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get citationKey => $composableBuilder(
    column: $table.citationKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get requiresExpertReview => $composableBuilder(
    column: $table.requiresExpertReview,
    builder: (column) => ColumnOrderings(column),
  );

  $$SoilTypesSimpleTableOrderingComposer get soilSimpleId {
    final $$SoilTypesSimpleTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.soilSimpleId,
      referencedTable: $db.soilTypesSimple,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SoilTypesSimpleTableOrderingComposer(
            $db: $db,
            $table: $db.soilTypesSimple,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SoilFertilizerAdjustmentsTableAnnotationComposer
    extends Composer<_$DssDatabase, $SoilFertilizerAdjustmentsTable> {
  $$SoilFertilizerAdjustmentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<double> get ureaMultiplier => $composableBuilder(
    column: $table.ureaMultiplier,
    builder: (column) => column,
  );

  GeneratedColumn<double> get dapMultiplier => $composableBuilder(
    column: $table.dapMultiplier,
    builder: (column) => column,
  );

  GeneratedColumn<double> get organicMultiplier => $composableBuilder(
    column: $table.organicMultiplier,
    builder: (column) => column,
  );

  GeneratedColumn<String> get rationaleKey => $composableBuilder(
    column: $table.rationaleKey,
    builder: (column) => column,
  );

  GeneratedColumn<String> get citationKey => $composableBuilder(
    column: $table.citationKey,
    builder: (column) => column,
  );

  GeneratedColumn<int> get requiresExpertReview => $composableBuilder(
    column: $table.requiresExpertReview,
    builder: (column) => column,
  );

  $$SoilTypesSimpleTableAnnotationComposer get soilSimpleId {
    final $$SoilTypesSimpleTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.soilSimpleId,
      referencedTable: $db.soilTypesSimple,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SoilTypesSimpleTableAnnotationComposer(
            $db: $db,
            $table: $db.soilTypesSimple,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SoilFertilizerAdjustmentsTableTableManager
    extends
        RootTableManager<
          _$DssDatabase,
          $SoilFertilizerAdjustmentsTable,
          SoilFertilizerAdjustmentRow,
          $$SoilFertilizerAdjustmentsTableFilterComposer,
          $$SoilFertilizerAdjustmentsTableOrderingComposer,
          $$SoilFertilizerAdjustmentsTableAnnotationComposer,
          $$SoilFertilizerAdjustmentsTableCreateCompanionBuilder,
          $$SoilFertilizerAdjustmentsTableUpdateCompanionBuilder,
          (
            SoilFertilizerAdjustmentRow,
            $$SoilFertilizerAdjustmentsTableReferences,
          ),
          SoilFertilizerAdjustmentRow,
          PrefetchHooks Function({bool soilSimpleId})
        > {
  $$SoilFertilizerAdjustmentsTableTableManager(
    _$DssDatabase db,
    $SoilFertilizerAdjustmentsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SoilFertilizerAdjustmentsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$SoilFertilizerAdjustmentsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$SoilFertilizerAdjustmentsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> soilSimpleId = const Value.absent(),
                Value<double> ureaMultiplier = const Value.absent(),
                Value<double> dapMultiplier = const Value.absent(),
                Value<double> organicMultiplier = const Value.absent(),
                Value<String?> rationaleKey = const Value.absent(),
                Value<String?> citationKey = const Value.absent(),
                Value<int> requiresExpertReview = const Value.absent(),
              }) => SoilFertilizerAdjustmentsCompanion(
                soilSimpleId: soilSimpleId,
                ureaMultiplier: ureaMultiplier,
                dapMultiplier: dapMultiplier,
                organicMultiplier: organicMultiplier,
                rationaleKey: rationaleKey,
                citationKey: citationKey,
                requiresExpertReview: requiresExpertReview,
              ),
          createCompanionCallback:
              ({
                Value<int> soilSimpleId = const Value.absent(),
                Value<double> ureaMultiplier = const Value.absent(),
                Value<double> dapMultiplier = const Value.absent(),
                Value<double> organicMultiplier = const Value.absent(),
                Value<String?> rationaleKey = const Value.absent(),
                Value<String?> citationKey = const Value.absent(),
                Value<int> requiresExpertReview = const Value.absent(),
              }) => SoilFertilizerAdjustmentsCompanion.insert(
                soilSimpleId: soilSimpleId,
                ureaMultiplier: ureaMultiplier,
                dapMultiplier: dapMultiplier,
                organicMultiplier: organicMultiplier,
                rationaleKey: rationaleKey,
                citationKey: citationKey,
                requiresExpertReview: requiresExpertReview,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$SoilFertilizerAdjustmentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({soilSimpleId = false}) {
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
                    if (soilSimpleId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.soilSimpleId,
                                referencedTable:
                                    $$SoilFertilizerAdjustmentsTableReferences
                                        ._soilSimpleIdTable(db),
                                referencedColumn:
                                    $$SoilFertilizerAdjustmentsTableReferences
                                        ._soilSimpleIdTable(db)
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

typedef $$SoilFertilizerAdjustmentsTableProcessedTableManager =
    ProcessedTableManager<
      _$DssDatabase,
      $SoilFertilizerAdjustmentsTable,
      SoilFertilizerAdjustmentRow,
      $$SoilFertilizerAdjustmentsTableFilterComposer,
      $$SoilFertilizerAdjustmentsTableOrderingComposer,
      $$SoilFertilizerAdjustmentsTableAnnotationComposer,
      $$SoilFertilizerAdjustmentsTableCreateCompanionBuilder,
      $$SoilFertilizerAdjustmentsTableUpdateCompanionBuilder,
      (SoilFertilizerAdjustmentRow, $$SoilFertilizerAdjustmentsTableReferences),
      SoilFertilizerAdjustmentRow,
      PrefetchHooks Function({bool soilSimpleId})
    >;
typedef $$RotationPrinciplesTableCreateCompanionBuilder =
    RotationPrinciplesCompanion Function({
      Value<int> id,
      required String principleKey,
      required String descriptionEn,
      required int score,
      required String citationKey,
    });
typedef $$RotationPrinciplesTableUpdateCompanionBuilder =
    RotationPrinciplesCompanion Function({
      Value<int> id,
      Value<String> principleKey,
      Value<String> descriptionEn,
      Value<int> score,
      Value<String> citationKey,
    });

class $$RotationPrinciplesTableFilterComposer
    extends Composer<_$DssDatabase, $RotationPrinciplesTable> {
  $$RotationPrinciplesTableFilterComposer({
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

  ColumnFilters<String> get principleKey => $composableBuilder(
    column: $table.principleKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get descriptionEn => $composableBuilder(
    column: $table.descriptionEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get score => $composableBuilder(
    column: $table.score,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get citationKey => $composableBuilder(
    column: $table.citationKey,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RotationPrinciplesTableOrderingComposer
    extends Composer<_$DssDatabase, $RotationPrinciplesTable> {
  $$RotationPrinciplesTableOrderingComposer({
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

  ColumnOrderings<String> get principleKey => $composableBuilder(
    column: $table.principleKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get descriptionEn => $composableBuilder(
    column: $table.descriptionEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get score => $composableBuilder(
    column: $table.score,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get citationKey => $composableBuilder(
    column: $table.citationKey,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RotationPrinciplesTableAnnotationComposer
    extends Composer<_$DssDatabase, $RotationPrinciplesTable> {
  $$RotationPrinciplesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get principleKey => $composableBuilder(
    column: $table.principleKey,
    builder: (column) => column,
  );

  GeneratedColumn<String> get descriptionEn => $composableBuilder(
    column: $table.descriptionEn,
    builder: (column) => column,
  );

  GeneratedColumn<int> get score =>
      $composableBuilder(column: $table.score, builder: (column) => column);

  GeneratedColumn<String> get citationKey => $composableBuilder(
    column: $table.citationKey,
    builder: (column) => column,
  );
}

class $$RotationPrinciplesTableTableManager
    extends
        RootTableManager<
          _$DssDatabase,
          $RotationPrinciplesTable,
          RotationPrincipleRow,
          $$RotationPrinciplesTableFilterComposer,
          $$RotationPrinciplesTableOrderingComposer,
          $$RotationPrinciplesTableAnnotationComposer,
          $$RotationPrinciplesTableCreateCompanionBuilder,
          $$RotationPrinciplesTableUpdateCompanionBuilder,
          (
            RotationPrincipleRow,
            BaseReferences<
              _$DssDatabase,
              $RotationPrinciplesTable,
              RotationPrincipleRow
            >,
          ),
          RotationPrincipleRow,
          PrefetchHooks Function()
        > {
  $$RotationPrinciplesTableTableManager(
    _$DssDatabase db,
    $RotationPrinciplesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RotationPrinciplesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RotationPrinciplesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RotationPrinciplesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> principleKey = const Value.absent(),
                Value<String> descriptionEn = const Value.absent(),
                Value<int> score = const Value.absent(),
                Value<String> citationKey = const Value.absent(),
              }) => RotationPrinciplesCompanion(
                id: id,
                principleKey: principleKey,
                descriptionEn: descriptionEn,
                score: score,
                citationKey: citationKey,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String principleKey,
                required String descriptionEn,
                required int score,
                required String citationKey,
              }) => RotationPrinciplesCompanion.insert(
                id: id,
                principleKey: principleKey,
                descriptionEn: descriptionEn,
                score: score,
                citationKey: citationKey,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RotationPrinciplesTableProcessedTableManager =
    ProcessedTableManager<
      _$DssDatabase,
      $RotationPrinciplesTable,
      RotationPrincipleRow,
      $$RotationPrinciplesTableFilterComposer,
      $$RotationPrinciplesTableOrderingComposer,
      $$RotationPrinciplesTableAnnotationComposer,
      $$RotationPrinciplesTableCreateCompanionBuilder,
      $$RotationPrinciplesTableUpdateCompanionBuilder,
      (
        RotationPrincipleRow,
        BaseReferences<
          _$DssDatabase,
          $RotationPrinciplesTable,
          RotationPrincipleRow
        >,
      ),
      RotationPrincipleRow,
      PrefetchHooks Function()
    >;
typedef $$CropRotationCompatTableCreateCompanionBuilder =
    CropRotationCompatCompanion Function({
      required int predecessorCropId,
      required int successorCropId,
      required int score,
      required String reasonKey,
      required String citationKey,
      Value<int> requiresExpertReview,
      Value<int> rowid,
    });
typedef $$CropRotationCompatTableUpdateCompanionBuilder =
    CropRotationCompatCompanion Function({
      Value<int> predecessorCropId,
      Value<int> successorCropId,
      Value<int> score,
      Value<String> reasonKey,
      Value<String> citationKey,
      Value<int> requiresExpertReview,
      Value<int> rowid,
    });

final class $$CropRotationCompatTableReferences
    extends
        BaseReferences<
          _$DssDatabase,
          $CropRotationCompatTable,
          CropRotationCompatRow
        > {
  $$CropRotationCompatTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CropsTable _predecessorCropIdTable(_$DssDatabase db) =>
      db.crops.createAlias(
        $_aliasNameGenerator(
          db.cropRotationCompat.predecessorCropId,
          db.crops.cropId,
        ),
      );

  $$CropsTableProcessedTableManager get predecessorCropId {
    final $_column = $_itemColumn<int>('predecessor_crop_id')!;

    final manager = $$CropsTableTableManager(
      $_db,
      $_db.crops,
    ).filter((f) => f.cropId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_predecessorCropIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $CropsTable _successorCropIdTable(_$DssDatabase db) =>
      db.crops.createAlias(
        $_aliasNameGenerator(
          db.cropRotationCompat.successorCropId,
          db.crops.cropId,
        ),
      );

  $$CropsTableProcessedTableManager get successorCropId {
    final $_column = $_itemColumn<int>('successor_crop_id')!;

    final manager = $$CropsTableTableManager(
      $_db,
      $_db.crops,
    ).filter((f) => f.cropId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_successorCropIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CropRotationCompatTableFilterComposer
    extends Composer<_$DssDatabase, $CropRotationCompatTable> {
  $$CropRotationCompatTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get score => $composableBuilder(
    column: $table.score,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reasonKey => $composableBuilder(
    column: $table.reasonKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get citationKey => $composableBuilder(
    column: $table.citationKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get requiresExpertReview => $composableBuilder(
    column: $table.requiresExpertReview,
    builder: (column) => ColumnFilters(column),
  );

  $$CropsTableFilterComposer get predecessorCropId {
    final $$CropsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.predecessorCropId,
      referencedTable: $db.crops,
      getReferencedColumn: (t) => t.cropId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CropsTableFilterComposer(
            $db: $db,
            $table: $db.crops,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CropsTableFilterComposer get successorCropId {
    final $$CropsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.successorCropId,
      referencedTable: $db.crops,
      getReferencedColumn: (t) => t.cropId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CropsTableFilterComposer(
            $db: $db,
            $table: $db.crops,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CropRotationCompatTableOrderingComposer
    extends Composer<_$DssDatabase, $CropRotationCompatTable> {
  $$CropRotationCompatTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get score => $composableBuilder(
    column: $table.score,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reasonKey => $composableBuilder(
    column: $table.reasonKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get citationKey => $composableBuilder(
    column: $table.citationKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get requiresExpertReview => $composableBuilder(
    column: $table.requiresExpertReview,
    builder: (column) => ColumnOrderings(column),
  );

  $$CropsTableOrderingComposer get predecessorCropId {
    final $$CropsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.predecessorCropId,
      referencedTable: $db.crops,
      getReferencedColumn: (t) => t.cropId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CropsTableOrderingComposer(
            $db: $db,
            $table: $db.crops,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CropsTableOrderingComposer get successorCropId {
    final $$CropsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.successorCropId,
      referencedTable: $db.crops,
      getReferencedColumn: (t) => t.cropId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CropsTableOrderingComposer(
            $db: $db,
            $table: $db.crops,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CropRotationCompatTableAnnotationComposer
    extends Composer<_$DssDatabase, $CropRotationCompatTable> {
  $$CropRotationCompatTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get score =>
      $composableBuilder(column: $table.score, builder: (column) => column);

  GeneratedColumn<String> get reasonKey =>
      $composableBuilder(column: $table.reasonKey, builder: (column) => column);

  GeneratedColumn<String> get citationKey => $composableBuilder(
    column: $table.citationKey,
    builder: (column) => column,
  );

  GeneratedColumn<int> get requiresExpertReview => $composableBuilder(
    column: $table.requiresExpertReview,
    builder: (column) => column,
  );

  $$CropsTableAnnotationComposer get predecessorCropId {
    final $$CropsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.predecessorCropId,
      referencedTable: $db.crops,
      getReferencedColumn: (t) => t.cropId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CropsTableAnnotationComposer(
            $db: $db,
            $table: $db.crops,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CropsTableAnnotationComposer get successorCropId {
    final $$CropsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.successorCropId,
      referencedTable: $db.crops,
      getReferencedColumn: (t) => t.cropId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CropsTableAnnotationComposer(
            $db: $db,
            $table: $db.crops,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CropRotationCompatTableTableManager
    extends
        RootTableManager<
          _$DssDatabase,
          $CropRotationCompatTable,
          CropRotationCompatRow,
          $$CropRotationCompatTableFilterComposer,
          $$CropRotationCompatTableOrderingComposer,
          $$CropRotationCompatTableAnnotationComposer,
          $$CropRotationCompatTableCreateCompanionBuilder,
          $$CropRotationCompatTableUpdateCompanionBuilder,
          (CropRotationCompatRow, $$CropRotationCompatTableReferences),
          CropRotationCompatRow,
          PrefetchHooks Function({bool predecessorCropId, bool successorCropId})
        > {
  $$CropRotationCompatTableTableManager(
    _$DssDatabase db,
    $CropRotationCompatTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CropRotationCompatTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CropRotationCompatTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CropRotationCompatTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> predecessorCropId = const Value.absent(),
                Value<int> successorCropId = const Value.absent(),
                Value<int> score = const Value.absent(),
                Value<String> reasonKey = const Value.absent(),
                Value<String> citationKey = const Value.absent(),
                Value<int> requiresExpertReview = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CropRotationCompatCompanion(
                predecessorCropId: predecessorCropId,
                successorCropId: successorCropId,
                score: score,
                reasonKey: reasonKey,
                citationKey: citationKey,
                requiresExpertReview: requiresExpertReview,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int predecessorCropId,
                required int successorCropId,
                required int score,
                required String reasonKey,
                required String citationKey,
                Value<int> requiresExpertReview = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CropRotationCompatCompanion.insert(
                predecessorCropId: predecessorCropId,
                successorCropId: successorCropId,
                score: score,
                reasonKey: reasonKey,
                citationKey: citationKey,
                requiresExpertReview: requiresExpertReview,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$CropRotationCompatTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({predecessorCropId = false, successorCropId = false}) {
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
                        if (predecessorCropId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.predecessorCropId,
                                    referencedTable:
                                        $$CropRotationCompatTableReferences
                                            ._predecessorCropIdTable(db),
                                    referencedColumn:
                                        $$CropRotationCompatTableReferences
                                            ._predecessorCropIdTable(db)
                                            .cropId,
                                  )
                                  as T;
                        }
                        if (successorCropId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.successorCropId,
                                    referencedTable:
                                        $$CropRotationCompatTableReferences
                                            ._successorCropIdTable(db),
                                    referencedColumn:
                                        $$CropRotationCompatTableReferences
                                            ._successorCropIdTable(db)
                                            .cropId,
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

typedef $$CropRotationCompatTableProcessedTableManager =
    ProcessedTableManager<
      _$DssDatabase,
      $CropRotationCompatTable,
      CropRotationCompatRow,
      $$CropRotationCompatTableFilterComposer,
      $$CropRotationCompatTableOrderingComposer,
      $$CropRotationCompatTableAnnotationComposer,
      $$CropRotationCompatTableCreateCompanionBuilder,
      $$CropRotationCompatTableUpdateCompanionBuilder,
      (CropRotationCompatRow, $$CropRotationCompatTableReferences),
      CropRotationCompatRow,
      PrefetchHooks Function({bool predecessorCropId, bool successorCropId})
    >;

class $DssDatabaseManager {
  final _$DssDatabase _db;
  $DssDatabaseManager(this._db);
  $$SchemaMetaTableTableManager get schemaMeta =>
      $$SchemaMetaTableTableManager(_db, _db.schemaMeta);
  $$CropsTableTableManager get crops =>
      $$CropsTableTableManager(_db, _db.crops);
  $$CropAliasesTableTableManager get cropAliases =>
      $$CropAliasesTableTableManager(_db, _db.cropAliases);
  $$ProvincesTableTableManager get provinces =>
      $$ProvincesTableTableManager(_db, _db.provinces);
  $$AgronomicGuidelinesTableTableManager get agronomicGuidelines =>
      $$AgronomicGuidelinesTableTableManager(_db, _db.agronomicGuidelines);
  $$CropCalendarTableTableManager get cropCalendar =>
      $$CropCalendarTableTableManager(_db, _db.cropCalendar);
  $$ProductionAreaTableTableManager get productionArea =>
      $$ProductionAreaTableTableManager(_db, _db.productionArea);
  $$FertilizerImportsTableTableManager get fertilizerImports =>
      $$FertilizerImportsTableTableManager(_db, _db.fertilizerImports);
  $$SoilTypesSimpleTableTableManager get soilTypesSimple =>
      $$SoilTypesSimpleTableTableManager(_db, _db.soilTypesSimple);
  $$SoilFaoClassesTableTableManager get soilFaoClasses =>
      $$SoilFaoClassesTableTableManager(_db, _db.soilFaoClasses);
  $$SoilSimpleToFaoTableTableManager get soilSimpleToFao =>
      $$SoilSimpleToFaoTableTableManager(_db, _db.soilSimpleToFao);
  $$SoilFertilizerAdjustmentsTableTableManager get soilFertilizerAdjustments =>
      $$SoilFertilizerAdjustmentsTableTableManager(
        _db,
        _db.soilFertilizerAdjustments,
      );
  $$RotationPrinciplesTableTableManager get rotationPrinciples =>
      $$RotationPrinciplesTableTableManager(_db, _db.rotationPrinciples);
  $$CropRotationCompatTableTableManager get cropRotationCompat =>
      $$CropRotationCompatTableTableManager(_db, _db.cropRotationCompat);
}
