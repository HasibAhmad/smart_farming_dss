// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'farm.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Farm {

 int get id; String get name; int get provinceId; double get areaJerib; int get soilTypeId; DateTime get createdAt; ClimateZone? get climateOverride; String? get notes;
/// Create a copy of Farm
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FarmCopyWith<Farm> get copyWith => _$FarmCopyWithImpl<Farm>(this as Farm, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Farm&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.provinceId, provinceId) || other.provinceId == provinceId)&&(identical(other.areaJerib, areaJerib) || other.areaJerib == areaJerib)&&(identical(other.soilTypeId, soilTypeId) || other.soilTypeId == soilTypeId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.climateOverride, climateOverride) || other.climateOverride == climateOverride)&&(identical(other.notes, notes) || other.notes == notes));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,provinceId,areaJerib,soilTypeId,createdAt,climateOverride,notes);

@override
String toString() {
  return 'Farm(id: $id, name: $name, provinceId: $provinceId, areaJerib: $areaJerib, soilTypeId: $soilTypeId, createdAt: $createdAt, climateOverride: $climateOverride, notes: $notes)';
}


}

/// @nodoc
abstract mixin class $FarmCopyWith<$Res>  {
  factory $FarmCopyWith(Farm value, $Res Function(Farm) _then) = _$FarmCopyWithImpl;
@useResult
$Res call({
 int id, String name, int provinceId, double areaJerib, int soilTypeId, DateTime createdAt, ClimateZone? climateOverride, String? notes
});




}
/// @nodoc
class _$FarmCopyWithImpl<$Res>
    implements $FarmCopyWith<$Res> {
  _$FarmCopyWithImpl(this._self, this._then);

  final Farm _self;
  final $Res Function(Farm) _then;

/// Create a copy of Farm
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? provinceId = null,Object? areaJerib = null,Object? soilTypeId = null,Object? createdAt = null,Object? climateOverride = freezed,Object? notes = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,provinceId: null == provinceId ? _self.provinceId : provinceId // ignore: cast_nullable_to_non_nullable
as int,areaJerib: null == areaJerib ? _self.areaJerib : areaJerib // ignore: cast_nullable_to_non_nullable
as double,soilTypeId: null == soilTypeId ? _self.soilTypeId : soilTypeId // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,climateOverride: freezed == climateOverride ? _self.climateOverride : climateOverride // ignore: cast_nullable_to_non_nullable
as ClimateZone?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Farm].
extension FarmPatterns on Farm {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Farm value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Farm() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Farm value)  $default,){
final _that = this;
switch (_that) {
case _Farm():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Farm value)?  $default,){
final _that = this;
switch (_that) {
case _Farm() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  int provinceId,  double areaJerib,  int soilTypeId,  DateTime createdAt,  ClimateZone? climateOverride,  String? notes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Farm() when $default != null:
return $default(_that.id,_that.name,_that.provinceId,_that.areaJerib,_that.soilTypeId,_that.createdAt,_that.climateOverride,_that.notes);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  int provinceId,  double areaJerib,  int soilTypeId,  DateTime createdAt,  ClimateZone? climateOverride,  String? notes)  $default,) {final _that = this;
switch (_that) {
case _Farm():
return $default(_that.id,_that.name,_that.provinceId,_that.areaJerib,_that.soilTypeId,_that.createdAt,_that.climateOverride,_that.notes);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  int provinceId,  double areaJerib,  int soilTypeId,  DateTime createdAt,  ClimateZone? climateOverride,  String? notes)?  $default,) {final _that = this;
switch (_that) {
case _Farm() when $default != null:
return $default(_that.id,_that.name,_that.provinceId,_that.areaJerib,_that.soilTypeId,_that.createdAt,_that.climateOverride,_that.notes);case _:
  return null;

}
}

}

/// @nodoc


class _Farm implements Farm {
  const _Farm({required this.id, required this.name, required this.provinceId, required this.areaJerib, required this.soilTypeId, required this.createdAt, this.climateOverride, this.notes});
  

@override final  int id;
@override final  String name;
@override final  int provinceId;
@override final  double areaJerib;
@override final  int soilTypeId;
@override final  DateTime createdAt;
@override final  ClimateZone? climateOverride;
@override final  String? notes;

/// Create a copy of Farm
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FarmCopyWith<_Farm> get copyWith => __$FarmCopyWithImpl<_Farm>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Farm&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.provinceId, provinceId) || other.provinceId == provinceId)&&(identical(other.areaJerib, areaJerib) || other.areaJerib == areaJerib)&&(identical(other.soilTypeId, soilTypeId) || other.soilTypeId == soilTypeId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.climateOverride, climateOverride) || other.climateOverride == climateOverride)&&(identical(other.notes, notes) || other.notes == notes));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,provinceId,areaJerib,soilTypeId,createdAt,climateOverride,notes);

@override
String toString() {
  return 'Farm(id: $id, name: $name, provinceId: $provinceId, areaJerib: $areaJerib, soilTypeId: $soilTypeId, createdAt: $createdAt, climateOverride: $climateOverride, notes: $notes)';
}


}

/// @nodoc
abstract mixin class _$FarmCopyWith<$Res> implements $FarmCopyWith<$Res> {
  factory _$FarmCopyWith(_Farm value, $Res Function(_Farm) _then) = __$FarmCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, int provinceId, double areaJerib, int soilTypeId, DateTime createdAt, ClimateZone? climateOverride, String? notes
});




}
/// @nodoc
class __$FarmCopyWithImpl<$Res>
    implements _$FarmCopyWith<$Res> {
  __$FarmCopyWithImpl(this._self, this._then);

  final _Farm _self;
  final $Res Function(_Farm) _then;

/// Create a copy of Farm
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? provinceId = null,Object? areaJerib = null,Object? soilTypeId = null,Object? createdAt = null,Object? climateOverride = freezed,Object? notes = freezed,}) {
  return _then(_Farm(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,provinceId: null == provinceId ? _self.provinceId : provinceId // ignore: cast_nullable_to_non_nullable
as int,areaJerib: null == areaJerib ? _self.areaJerib : areaJerib // ignore: cast_nullable_to_non_nullable
as double,soilTypeId: null == soilTypeId ? _self.soilTypeId : soilTypeId // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,climateOverride: freezed == climateOverride ? _self.climateOverride : climateOverride // ignore: cast_nullable_to_non_nullable
as ClimateZone?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
