// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'diary_entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DiaryEntry {

 int get id; int get farmId; int get cropId; DateTime get plantedOn; DateTime? get expectedHarvestOn; double? get actualYieldT; String? get notes; String? get photoPath;
/// Create a copy of DiaryEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DiaryEntryCopyWith<DiaryEntry> get copyWith => _$DiaryEntryCopyWithImpl<DiaryEntry>(this as DiaryEntry, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DiaryEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.farmId, farmId) || other.farmId == farmId)&&(identical(other.cropId, cropId) || other.cropId == cropId)&&(identical(other.plantedOn, plantedOn) || other.plantedOn == plantedOn)&&(identical(other.expectedHarvestOn, expectedHarvestOn) || other.expectedHarvestOn == expectedHarvestOn)&&(identical(other.actualYieldT, actualYieldT) || other.actualYieldT == actualYieldT)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.photoPath, photoPath) || other.photoPath == photoPath));
}


@override
int get hashCode => Object.hash(runtimeType,id,farmId,cropId,plantedOn,expectedHarvestOn,actualYieldT,notes,photoPath);

@override
String toString() {
  return 'DiaryEntry(id: $id, farmId: $farmId, cropId: $cropId, plantedOn: $plantedOn, expectedHarvestOn: $expectedHarvestOn, actualYieldT: $actualYieldT, notes: $notes, photoPath: $photoPath)';
}


}

/// @nodoc
abstract mixin class $DiaryEntryCopyWith<$Res>  {
  factory $DiaryEntryCopyWith(DiaryEntry value, $Res Function(DiaryEntry) _then) = _$DiaryEntryCopyWithImpl;
@useResult
$Res call({
 int id, int farmId, int cropId, DateTime plantedOn, DateTime? expectedHarvestOn, double? actualYieldT, String? notes, String? photoPath
});




}
/// @nodoc
class _$DiaryEntryCopyWithImpl<$Res>
    implements $DiaryEntryCopyWith<$Res> {
  _$DiaryEntryCopyWithImpl(this._self, this._then);

  final DiaryEntry _self;
  final $Res Function(DiaryEntry) _then;

/// Create a copy of DiaryEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? farmId = null,Object? cropId = null,Object? plantedOn = null,Object? expectedHarvestOn = freezed,Object? actualYieldT = freezed,Object? notes = freezed,Object? photoPath = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,farmId: null == farmId ? _self.farmId : farmId // ignore: cast_nullable_to_non_nullable
as int,cropId: null == cropId ? _self.cropId : cropId // ignore: cast_nullable_to_non_nullable
as int,plantedOn: null == plantedOn ? _self.plantedOn : plantedOn // ignore: cast_nullable_to_non_nullable
as DateTime,expectedHarvestOn: freezed == expectedHarvestOn ? _self.expectedHarvestOn : expectedHarvestOn // ignore: cast_nullable_to_non_nullable
as DateTime?,actualYieldT: freezed == actualYieldT ? _self.actualYieldT : actualYieldT // ignore: cast_nullable_to_non_nullable
as double?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,photoPath: freezed == photoPath ? _self.photoPath : photoPath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DiaryEntry].
extension DiaryEntryPatterns on DiaryEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DiaryEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DiaryEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DiaryEntry value)  $default,){
final _that = this;
switch (_that) {
case _DiaryEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DiaryEntry value)?  $default,){
final _that = this;
switch (_that) {
case _DiaryEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int farmId,  int cropId,  DateTime plantedOn,  DateTime? expectedHarvestOn,  double? actualYieldT,  String? notes,  String? photoPath)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DiaryEntry() when $default != null:
return $default(_that.id,_that.farmId,_that.cropId,_that.plantedOn,_that.expectedHarvestOn,_that.actualYieldT,_that.notes,_that.photoPath);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int farmId,  int cropId,  DateTime plantedOn,  DateTime? expectedHarvestOn,  double? actualYieldT,  String? notes,  String? photoPath)  $default,) {final _that = this;
switch (_that) {
case _DiaryEntry():
return $default(_that.id,_that.farmId,_that.cropId,_that.plantedOn,_that.expectedHarvestOn,_that.actualYieldT,_that.notes,_that.photoPath);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int farmId,  int cropId,  DateTime plantedOn,  DateTime? expectedHarvestOn,  double? actualYieldT,  String? notes,  String? photoPath)?  $default,) {final _that = this;
switch (_that) {
case _DiaryEntry() when $default != null:
return $default(_that.id,_that.farmId,_that.cropId,_that.plantedOn,_that.expectedHarvestOn,_that.actualYieldT,_that.notes,_that.photoPath);case _:
  return null;

}
}

}

/// @nodoc


class _DiaryEntry implements DiaryEntry {
  const _DiaryEntry({required this.id, required this.farmId, required this.cropId, required this.plantedOn, this.expectedHarvestOn, this.actualYieldT, this.notes, this.photoPath});
  

@override final  int id;
@override final  int farmId;
@override final  int cropId;
@override final  DateTime plantedOn;
@override final  DateTime? expectedHarvestOn;
@override final  double? actualYieldT;
@override final  String? notes;
@override final  String? photoPath;

/// Create a copy of DiaryEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DiaryEntryCopyWith<_DiaryEntry> get copyWith => __$DiaryEntryCopyWithImpl<_DiaryEntry>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DiaryEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.farmId, farmId) || other.farmId == farmId)&&(identical(other.cropId, cropId) || other.cropId == cropId)&&(identical(other.plantedOn, plantedOn) || other.plantedOn == plantedOn)&&(identical(other.expectedHarvestOn, expectedHarvestOn) || other.expectedHarvestOn == expectedHarvestOn)&&(identical(other.actualYieldT, actualYieldT) || other.actualYieldT == actualYieldT)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.photoPath, photoPath) || other.photoPath == photoPath));
}


@override
int get hashCode => Object.hash(runtimeType,id,farmId,cropId,plantedOn,expectedHarvestOn,actualYieldT,notes,photoPath);

@override
String toString() {
  return 'DiaryEntry(id: $id, farmId: $farmId, cropId: $cropId, plantedOn: $plantedOn, expectedHarvestOn: $expectedHarvestOn, actualYieldT: $actualYieldT, notes: $notes, photoPath: $photoPath)';
}


}

/// @nodoc
abstract mixin class _$DiaryEntryCopyWith<$Res> implements $DiaryEntryCopyWith<$Res> {
  factory _$DiaryEntryCopyWith(_DiaryEntry value, $Res Function(_DiaryEntry) _then) = __$DiaryEntryCopyWithImpl;
@override @useResult
$Res call({
 int id, int farmId, int cropId, DateTime plantedOn, DateTime? expectedHarvestOn, double? actualYieldT, String? notes, String? photoPath
});




}
/// @nodoc
class __$DiaryEntryCopyWithImpl<$Res>
    implements _$DiaryEntryCopyWith<$Res> {
  __$DiaryEntryCopyWithImpl(this._self, this._then);

  final _DiaryEntry _self;
  final $Res Function(_DiaryEntry) _then;

/// Create a copy of DiaryEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? farmId = null,Object? cropId = null,Object? plantedOn = null,Object? expectedHarvestOn = freezed,Object? actualYieldT = freezed,Object? notes = freezed,Object? photoPath = freezed,}) {
  return _then(_DiaryEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,farmId: null == farmId ? _self.farmId : farmId // ignore: cast_nullable_to_non_nullable
as int,cropId: null == cropId ? _self.cropId : cropId // ignore: cast_nullable_to_non_nullable
as int,plantedOn: null == plantedOn ? _self.plantedOn : plantedOn // ignore: cast_nullable_to_non_nullable
as DateTime,expectedHarvestOn: freezed == expectedHarvestOn ? _self.expectedHarvestOn : expectedHarvestOn // ignore: cast_nullable_to_non_nullable
as DateTime?,actualYieldT: freezed == actualYieldT ? _self.actualYieldT : actualYieldT // ignore: cast_nullable_to_non_nullable
as double?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,photoPath: freezed == photoPath ? _self.photoPath : photoPath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
