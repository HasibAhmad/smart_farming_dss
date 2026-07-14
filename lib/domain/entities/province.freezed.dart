// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'province.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Province {

 int get id; String get nameDari; ClimateZone get defaultClimateZone; bool get requiresExpertReview; String? get namePashto; String? get nameEnglish; String? get faoNaezZone; String? get soilAtlasZone; String? get elevationBand; String? get citationKey;
/// Create a copy of Province
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProvinceCopyWith<Province> get copyWith => _$ProvinceCopyWithImpl<Province>(this as Province, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Province&&(identical(other.id, id) || other.id == id)&&(identical(other.nameDari, nameDari) || other.nameDari == nameDari)&&(identical(other.defaultClimateZone, defaultClimateZone) || other.defaultClimateZone == defaultClimateZone)&&(identical(other.requiresExpertReview, requiresExpertReview) || other.requiresExpertReview == requiresExpertReview)&&(identical(other.namePashto, namePashto) || other.namePashto == namePashto)&&(identical(other.nameEnglish, nameEnglish) || other.nameEnglish == nameEnglish)&&(identical(other.faoNaezZone, faoNaezZone) || other.faoNaezZone == faoNaezZone)&&(identical(other.soilAtlasZone, soilAtlasZone) || other.soilAtlasZone == soilAtlasZone)&&(identical(other.elevationBand, elevationBand) || other.elevationBand == elevationBand)&&(identical(other.citationKey, citationKey) || other.citationKey == citationKey));
}


@override
int get hashCode => Object.hash(runtimeType,id,nameDari,defaultClimateZone,requiresExpertReview,namePashto,nameEnglish,faoNaezZone,soilAtlasZone,elevationBand,citationKey);

@override
String toString() {
  return 'Province(id: $id, nameDari: $nameDari, defaultClimateZone: $defaultClimateZone, requiresExpertReview: $requiresExpertReview, namePashto: $namePashto, nameEnglish: $nameEnglish, faoNaezZone: $faoNaezZone, soilAtlasZone: $soilAtlasZone, elevationBand: $elevationBand, citationKey: $citationKey)';
}


}

/// @nodoc
abstract mixin class $ProvinceCopyWith<$Res>  {
  factory $ProvinceCopyWith(Province value, $Res Function(Province) _then) = _$ProvinceCopyWithImpl;
@useResult
$Res call({
 int id, String nameDari, ClimateZone defaultClimateZone, bool requiresExpertReview, String? namePashto, String? nameEnglish, String? faoNaezZone, String? soilAtlasZone, String? elevationBand, String? citationKey
});




}
/// @nodoc
class _$ProvinceCopyWithImpl<$Res>
    implements $ProvinceCopyWith<$Res> {
  _$ProvinceCopyWithImpl(this._self, this._then);

  final Province _self;
  final $Res Function(Province) _then;

/// Create a copy of Province
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nameDari = null,Object? defaultClimateZone = null,Object? requiresExpertReview = null,Object? namePashto = freezed,Object? nameEnglish = freezed,Object? faoNaezZone = freezed,Object? soilAtlasZone = freezed,Object? elevationBand = freezed,Object? citationKey = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,nameDari: null == nameDari ? _self.nameDari : nameDari // ignore: cast_nullable_to_non_nullable
as String,defaultClimateZone: null == defaultClimateZone ? _self.defaultClimateZone : defaultClimateZone // ignore: cast_nullable_to_non_nullable
as ClimateZone,requiresExpertReview: null == requiresExpertReview ? _self.requiresExpertReview : requiresExpertReview // ignore: cast_nullable_to_non_nullable
as bool,namePashto: freezed == namePashto ? _self.namePashto : namePashto // ignore: cast_nullable_to_non_nullable
as String?,nameEnglish: freezed == nameEnglish ? _self.nameEnglish : nameEnglish // ignore: cast_nullable_to_non_nullable
as String?,faoNaezZone: freezed == faoNaezZone ? _self.faoNaezZone : faoNaezZone // ignore: cast_nullable_to_non_nullable
as String?,soilAtlasZone: freezed == soilAtlasZone ? _self.soilAtlasZone : soilAtlasZone // ignore: cast_nullable_to_non_nullable
as String?,elevationBand: freezed == elevationBand ? _self.elevationBand : elevationBand // ignore: cast_nullable_to_non_nullable
as String?,citationKey: freezed == citationKey ? _self.citationKey : citationKey // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Province].
extension ProvincePatterns on Province {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Province value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Province() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Province value)  $default,){
final _that = this;
switch (_that) {
case _Province():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Province value)?  $default,){
final _that = this;
switch (_that) {
case _Province() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String nameDari,  ClimateZone defaultClimateZone,  bool requiresExpertReview,  String? namePashto,  String? nameEnglish,  String? faoNaezZone,  String? soilAtlasZone,  String? elevationBand,  String? citationKey)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Province() when $default != null:
return $default(_that.id,_that.nameDari,_that.defaultClimateZone,_that.requiresExpertReview,_that.namePashto,_that.nameEnglish,_that.faoNaezZone,_that.soilAtlasZone,_that.elevationBand,_that.citationKey);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String nameDari,  ClimateZone defaultClimateZone,  bool requiresExpertReview,  String? namePashto,  String? nameEnglish,  String? faoNaezZone,  String? soilAtlasZone,  String? elevationBand,  String? citationKey)  $default,) {final _that = this;
switch (_that) {
case _Province():
return $default(_that.id,_that.nameDari,_that.defaultClimateZone,_that.requiresExpertReview,_that.namePashto,_that.nameEnglish,_that.faoNaezZone,_that.soilAtlasZone,_that.elevationBand,_that.citationKey);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String nameDari,  ClimateZone defaultClimateZone,  bool requiresExpertReview,  String? namePashto,  String? nameEnglish,  String? faoNaezZone,  String? soilAtlasZone,  String? elevationBand,  String? citationKey)?  $default,) {final _that = this;
switch (_that) {
case _Province() when $default != null:
return $default(_that.id,_that.nameDari,_that.defaultClimateZone,_that.requiresExpertReview,_that.namePashto,_that.nameEnglish,_that.faoNaezZone,_that.soilAtlasZone,_that.elevationBand,_that.citationKey);case _:
  return null;

}
}

}

/// @nodoc


class _Province implements Province {
  const _Province({required this.id, required this.nameDari, required this.defaultClimateZone, required this.requiresExpertReview, this.namePashto, this.nameEnglish, this.faoNaezZone, this.soilAtlasZone, this.elevationBand, this.citationKey});
  

@override final  int id;
@override final  String nameDari;
@override final  ClimateZone defaultClimateZone;
@override final  bool requiresExpertReview;
@override final  String? namePashto;
@override final  String? nameEnglish;
@override final  String? faoNaezZone;
@override final  String? soilAtlasZone;
@override final  String? elevationBand;
@override final  String? citationKey;

/// Create a copy of Province
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProvinceCopyWith<_Province> get copyWith => __$ProvinceCopyWithImpl<_Province>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Province&&(identical(other.id, id) || other.id == id)&&(identical(other.nameDari, nameDari) || other.nameDari == nameDari)&&(identical(other.defaultClimateZone, defaultClimateZone) || other.defaultClimateZone == defaultClimateZone)&&(identical(other.requiresExpertReview, requiresExpertReview) || other.requiresExpertReview == requiresExpertReview)&&(identical(other.namePashto, namePashto) || other.namePashto == namePashto)&&(identical(other.nameEnglish, nameEnglish) || other.nameEnglish == nameEnglish)&&(identical(other.faoNaezZone, faoNaezZone) || other.faoNaezZone == faoNaezZone)&&(identical(other.soilAtlasZone, soilAtlasZone) || other.soilAtlasZone == soilAtlasZone)&&(identical(other.elevationBand, elevationBand) || other.elevationBand == elevationBand)&&(identical(other.citationKey, citationKey) || other.citationKey == citationKey));
}


@override
int get hashCode => Object.hash(runtimeType,id,nameDari,defaultClimateZone,requiresExpertReview,namePashto,nameEnglish,faoNaezZone,soilAtlasZone,elevationBand,citationKey);

@override
String toString() {
  return 'Province(id: $id, nameDari: $nameDari, defaultClimateZone: $defaultClimateZone, requiresExpertReview: $requiresExpertReview, namePashto: $namePashto, nameEnglish: $nameEnglish, faoNaezZone: $faoNaezZone, soilAtlasZone: $soilAtlasZone, elevationBand: $elevationBand, citationKey: $citationKey)';
}


}

/// @nodoc
abstract mixin class _$ProvinceCopyWith<$Res> implements $ProvinceCopyWith<$Res> {
  factory _$ProvinceCopyWith(_Province value, $Res Function(_Province) _then) = __$ProvinceCopyWithImpl;
@override @useResult
$Res call({
 int id, String nameDari, ClimateZone defaultClimateZone, bool requiresExpertReview, String? namePashto, String? nameEnglish, String? faoNaezZone, String? soilAtlasZone, String? elevationBand, String? citationKey
});




}
/// @nodoc
class __$ProvinceCopyWithImpl<$Res>
    implements _$ProvinceCopyWith<$Res> {
  __$ProvinceCopyWithImpl(this._self, this._then);

  final _Province _self;
  final $Res Function(_Province) _then;

/// Create a copy of Province
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nameDari = null,Object? defaultClimateZone = null,Object? requiresExpertReview = null,Object? namePashto = freezed,Object? nameEnglish = freezed,Object? faoNaezZone = freezed,Object? soilAtlasZone = freezed,Object? elevationBand = freezed,Object? citationKey = freezed,}) {
  return _then(_Province(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,nameDari: null == nameDari ? _self.nameDari : nameDari // ignore: cast_nullable_to_non_nullable
as String,defaultClimateZone: null == defaultClimateZone ? _self.defaultClimateZone : defaultClimateZone // ignore: cast_nullable_to_non_nullable
as ClimateZone,requiresExpertReview: null == requiresExpertReview ? _self.requiresExpertReview : requiresExpertReview // ignore: cast_nullable_to_non_nullable
as bool,namePashto: freezed == namePashto ? _self.namePashto : namePashto // ignore: cast_nullable_to_non_nullable
as String?,nameEnglish: freezed == nameEnglish ? _self.nameEnglish : nameEnglish // ignore: cast_nullable_to_non_nullable
as String?,faoNaezZone: freezed == faoNaezZone ? _self.faoNaezZone : faoNaezZone // ignore: cast_nullable_to_non_nullable
as String?,soilAtlasZone: freezed == soilAtlasZone ? _self.soilAtlasZone : soilAtlasZone // ignore: cast_nullable_to_non_nullable
as String?,elevationBand: freezed == elevationBand ? _self.elevationBand : elevationBand // ignore: cast_nullable_to_non_nullable
as String?,citationKey: freezed == citationKey ? _self.citationKey : citationKey // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
