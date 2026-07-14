// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'soil_type.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SoilType {

 int get id; String get nameDari; String? get namePashto; String? get nameEnglish; String? get description; String? get identificationHint; String? get faoClassDefault;
/// Create a copy of SoilType
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SoilTypeCopyWith<SoilType> get copyWith => _$SoilTypeCopyWithImpl<SoilType>(this as SoilType, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SoilType&&(identical(other.id, id) || other.id == id)&&(identical(other.nameDari, nameDari) || other.nameDari == nameDari)&&(identical(other.namePashto, namePashto) || other.namePashto == namePashto)&&(identical(other.nameEnglish, nameEnglish) || other.nameEnglish == nameEnglish)&&(identical(other.description, description) || other.description == description)&&(identical(other.identificationHint, identificationHint) || other.identificationHint == identificationHint)&&(identical(other.faoClassDefault, faoClassDefault) || other.faoClassDefault == faoClassDefault));
}


@override
int get hashCode => Object.hash(runtimeType,id,nameDari,namePashto,nameEnglish,description,identificationHint,faoClassDefault);

@override
String toString() {
  return 'SoilType(id: $id, nameDari: $nameDari, namePashto: $namePashto, nameEnglish: $nameEnglish, description: $description, identificationHint: $identificationHint, faoClassDefault: $faoClassDefault)';
}


}

/// @nodoc
abstract mixin class $SoilTypeCopyWith<$Res>  {
  factory $SoilTypeCopyWith(SoilType value, $Res Function(SoilType) _then) = _$SoilTypeCopyWithImpl;
@useResult
$Res call({
 int id, String nameDari, String? namePashto, String? nameEnglish, String? description, String? identificationHint, String? faoClassDefault
});




}
/// @nodoc
class _$SoilTypeCopyWithImpl<$Res>
    implements $SoilTypeCopyWith<$Res> {
  _$SoilTypeCopyWithImpl(this._self, this._then);

  final SoilType _self;
  final $Res Function(SoilType) _then;

/// Create a copy of SoilType
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nameDari = null,Object? namePashto = freezed,Object? nameEnglish = freezed,Object? description = freezed,Object? identificationHint = freezed,Object? faoClassDefault = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,nameDari: null == nameDari ? _self.nameDari : nameDari // ignore: cast_nullable_to_non_nullable
as String,namePashto: freezed == namePashto ? _self.namePashto : namePashto // ignore: cast_nullable_to_non_nullable
as String?,nameEnglish: freezed == nameEnglish ? _self.nameEnglish : nameEnglish // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,identificationHint: freezed == identificationHint ? _self.identificationHint : identificationHint // ignore: cast_nullable_to_non_nullable
as String?,faoClassDefault: freezed == faoClassDefault ? _self.faoClassDefault : faoClassDefault // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SoilType].
extension SoilTypePatterns on SoilType {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SoilType value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SoilType() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SoilType value)  $default,){
final _that = this;
switch (_that) {
case _SoilType():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SoilType value)?  $default,){
final _that = this;
switch (_that) {
case _SoilType() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String nameDari,  String? namePashto,  String? nameEnglish,  String? description,  String? identificationHint,  String? faoClassDefault)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SoilType() when $default != null:
return $default(_that.id,_that.nameDari,_that.namePashto,_that.nameEnglish,_that.description,_that.identificationHint,_that.faoClassDefault);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String nameDari,  String? namePashto,  String? nameEnglish,  String? description,  String? identificationHint,  String? faoClassDefault)  $default,) {final _that = this;
switch (_that) {
case _SoilType():
return $default(_that.id,_that.nameDari,_that.namePashto,_that.nameEnglish,_that.description,_that.identificationHint,_that.faoClassDefault);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String nameDari,  String? namePashto,  String? nameEnglish,  String? description,  String? identificationHint,  String? faoClassDefault)?  $default,) {final _that = this;
switch (_that) {
case _SoilType() when $default != null:
return $default(_that.id,_that.nameDari,_that.namePashto,_that.nameEnglish,_that.description,_that.identificationHint,_that.faoClassDefault);case _:
  return null;

}
}

}

/// @nodoc


class _SoilType implements SoilType {
  const _SoilType({required this.id, required this.nameDari, this.namePashto, this.nameEnglish, this.description, this.identificationHint, this.faoClassDefault});
  

@override final  int id;
@override final  String nameDari;
@override final  String? namePashto;
@override final  String? nameEnglish;
@override final  String? description;
@override final  String? identificationHint;
@override final  String? faoClassDefault;

/// Create a copy of SoilType
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SoilTypeCopyWith<_SoilType> get copyWith => __$SoilTypeCopyWithImpl<_SoilType>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SoilType&&(identical(other.id, id) || other.id == id)&&(identical(other.nameDari, nameDari) || other.nameDari == nameDari)&&(identical(other.namePashto, namePashto) || other.namePashto == namePashto)&&(identical(other.nameEnglish, nameEnglish) || other.nameEnglish == nameEnglish)&&(identical(other.description, description) || other.description == description)&&(identical(other.identificationHint, identificationHint) || other.identificationHint == identificationHint)&&(identical(other.faoClassDefault, faoClassDefault) || other.faoClassDefault == faoClassDefault));
}


@override
int get hashCode => Object.hash(runtimeType,id,nameDari,namePashto,nameEnglish,description,identificationHint,faoClassDefault);

@override
String toString() {
  return 'SoilType(id: $id, nameDari: $nameDari, namePashto: $namePashto, nameEnglish: $nameEnglish, description: $description, identificationHint: $identificationHint, faoClassDefault: $faoClassDefault)';
}


}

/// @nodoc
abstract mixin class _$SoilTypeCopyWith<$Res> implements $SoilTypeCopyWith<$Res> {
  factory _$SoilTypeCopyWith(_SoilType value, $Res Function(_SoilType) _then) = __$SoilTypeCopyWithImpl;
@override @useResult
$Res call({
 int id, String nameDari, String? namePashto, String? nameEnglish, String? description, String? identificationHint, String? faoClassDefault
});




}
/// @nodoc
class __$SoilTypeCopyWithImpl<$Res>
    implements _$SoilTypeCopyWith<$Res> {
  __$SoilTypeCopyWithImpl(this._self, this._then);

  final _SoilType _self;
  final $Res Function(_SoilType) _then;

/// Create a copy of SoilType
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nameDari = null,Object? namePashto = freezed,Object? nameEnglish = freezed,Object? description = freezed,Object? identificationHint = freezed,Object? faoClassDefault = freezed,}) {
  return _then(_SoilType(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,nameDari: null == nameDari ? _self.nameDari : nameDari // ignore: cast_nullable_to_non_nullable
as String,namePashto: freezed == namePashto ? _self.namePashto : namePashto // ignore: cast_nullable_to_non_nullable
as String?,nameEnglish: freezed == nameEnglish ? _self.nameEnglish : nameEnglish // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,identificationHint: freezed == identificationHint ? _self.identificationHint : identificationHint // ignore: cast_nullable_to_non_nullable
as String?,faoClassDefault: freezed == faoClassDefault ? _self.faoClassDefault : faoClassDefault // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
