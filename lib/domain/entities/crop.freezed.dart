// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'crop.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Crop {

 int get id; String get canonicalDari; bool get verifiedByExpert; String? get canonicalPashto; String? get canonicalEnglish; String? get scientificName; String? get cropFamily; String? get cropCategory; String? get iconAsset; String? get notes;
/// Create a copy of Crop
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CropCopyWith<Crop> get copyWith => _$CropCopyWithImpl<Crop>(this as Crop, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Crop&&(identical(other.id, id) || other.id == id)&&(identical(other.canonicalDari, canonicalDari) || other.canonicalDari == canonicalDari)&&(identical(other.verifiedByExpert, verifiedByExpert) || other.verifiedByExpert == verifiedByExpert)&&(identical(other.canonicalPashto, canonicalPashto) || other.canonicalPashto == canonicalPashto)&&(identical(other.canonicalEnglish, canonicalEnglish) || other.canonicalEnglish == canonicalEnglish)&&(identical(other.scientificName, scientificName) || other.scientificName == scientificName)&&(identical(other.cropFamily, cropFamily) || other.cropFamily == cropFamily)&&(identical(other.cropCategory, cropCategory) || other.cropCategory == cropCategory)&&(identical(other.iconAsset, iconAsset) || other.iconAsset == iconAsset)&&(identical(other.notes, notes) || other.notes == notes));
}


@override
int get hashCode => Object.hash(runtimeType,id,canonicalDari,verifiedByExpert,canonicalPashto,canonicalEnglish,scientificName,cropFamily,cropCategory,iconAsset,notes);

@override
String toString() {
  return 'Crop(id: $id, canonicalDari: $canonicalDari, verifiedByExpert: $verifiedByExpert, canonicalPashto: $canonicalPashto, canonicalEnglish: $canonicalEnglish, scientificName: $scientificName, cropFamily: $cropFamily, cropCategory: $cropCategory, iconAsset: $iconAsset, notes: $notes)';
}


}

/// @nodoc
abstract mixin class $CropCopyWith<$Res>  {
  factory $CropCopyWith(Crop value, $Res Function(Crop) _then) = _$CropCopyWithImpl;
@useResult
$Res call({
 int id, String canonicalDari, bool verifiedByExpert, String? canonicalPashto, String? canonicalEnglish, String? scientificName, String? cropFamily, String? cropCategory, String? iconAsset, String? notes
});




}
/// @nodoc
class _$CropCopyWithImpl<$Res>
    implements $CropCopyWith<$Res> {
  _$CropCopyWithImpl(this._self, this._then);

  final Crop _self;
  final $Res Function(Crop) _then;

/// Create a copy of Crop
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? canonicalDari = null,Object? verifiedByExpert = null,Object? canonicalPashto = freezed,Object? canonicalEnglish = freezed,Object? scientificName = freezed,Object? cropFamily = freezed,Object? cropCategory = freezed,Object? iconAsset = freezed,Object? notes = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,canonicalDari: null == canonicalDari ? _self.canonicalDari : canonicalDari // ignore: cast_nullable_to_non_nullable
as String,verifiedByExpert: null == verifiedByExpert ? _self.verifiedByExpert : verifiedByExpert // ignore: cast_nullable_to_non_nullable
as bool,canonicalPashto: freezed == canonicalPashto ? _self.canonicalPashto : canonicalPashto // ignore: cast_nullable_to_non_nullable
as String?,canonicalEnglish: freezed == canonicalEnglish ? _self.canonicalEnglish : canonicalEnglish // ignore: cast_nullable_to_non_nullable
as String?,scientificName: freezed == scientificName ? _self.scientificName : scientificName // ignore: cast_nullable_to_non_nullable
as String?,cropFamily: freezed == cropFamily ? _self.cropFamily : cropFamily // ignore: cast_nullable_to_non_nullable
as String?,cropCategory: freezed == cropCategory ? _self.cropCategory : cropCategory // ignore: cast_nullable_to_non_nullable
as String?,iconAsset: freezed == iconAsset ? _self.iconAsset : iconAsset // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Crop].
extension CropPatterns on Crop {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Crop value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Crop() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Crop value)  $default,){
final _that = this;
switch (_that) {
case _Crop():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Crop value)?  $default,){
final _that = this;
switch (_that) {
case _Crop() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String canonicalDari,  bool verifiedByExpert,  String? canonicalPashto,  String? canonicalEnglish,  String? scientificName,  String? cropFamily,  String? cropCategory,  String? iconAsset,  String? notes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Crop() when $default != null:
return $default(_that.id,_that.canonicalDari,_that.verifiedByExpert,_that.canonicalPashto,_that.canonicalEnglish,_that.scientificName,_that.cropFamily,_that.cropCategory,_that.iconAsset,_that.notes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String canonicalDari,  bool verifiedByExpert,  String? canonicalPashto,  String? canonicalEnglish,  String? scientificName,  String? cropFamily,  String? cropCategory,  String? iconAsset,  String? notes)  $default,) {final _that = this;
switch (_that) {
case _Crop():
return $default(_that.id,_that.canonicalDari,_that.verifiedByExpert,_that.canonicalPashto,_that.canonicalEnglish,_that.scientificName,_that.cropFamily,_that.cropCategory,_that.iconAsset,_that.notes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String canonicalDari,  bool verifiedByExpert,  String? canonicalPashto,  String? canonicalEnglish,  String? scientificName,  String? cropFamily,  String? cropCategory,  String? iconAsset,  String? notes)?  $default,) {final _that = this;
switch (_that) {
case _Crop() when $default != null:
return $default(_that.id,_that.canonicalDari,_that.verifiedByExpert,_that.canonicalPashto,_that.canonicalEnglish,_that.scientificName,_that.cropFamily,_that.cropCategory,_that.iconAsset,_that.notes);case _:
  return null;

}
}

}

/// @nodoc


class _Crop implements Crop {
  const _Crop({required this.id, required this.canonicalDari, required this.verifiedByExpert, this.canonicalPashto, this.canonicalEnglish, this.scientificName, this.cropFamily, this.cropCategory, this.iconAsset, this.notes});
  

@override final  int id;
@override final  String canonicalDari;
@override final  bool verifiedByExpert;
@override final  String? canonicalPashto;
@override final  String? canonicalEnglish;
@override final  String? scientificName;
@override final  String? cropFamily;
@override final  String? cropCategory;
@override final  String? iconAsset;
@override final  String? notes;

/// Create a copy of Crop
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CropCopyWith<_Crop> get copyWith => __$CropCopyWithImpl<_Crop>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Crop&&(identical(other.id, id) || other.id == id)&&(identical(other.canonicalDari, canonicalDari) || other.canonicalDari == canonicalDari)&&(identical(other.verifiedByExpert, verifiedByExpert) || other.verifiedByExpert == verifiedByExpert)&&(identical(other.canonicalPashto, canonicalPashto) || other.canonicalPashto == canonicalPashto)&&(identical(other.canonicalEnglish, canonicalEnglish) || other.canonicalEnglish == canonicalEnglish)&&(identical(other.scientificName, scientificName) || other.scientificName == scientificName)&&(identical(other.cropFamily, cropFamily) || other.cropFamily == cropFamily)&&(identical(other.cropCategory, cropCategory) || other.cropCategory == cropCategory)&&(identical(other.iconAsset, iconAsset) || other.iconAsset == iconAsset)&&(identical(other.notes, notes) || other.notes == notes));
}


@override
int get hashCode => Object.hash(runtimeType,id,canonicalDari,verifiedByExpert,canonicalPashto,canonicalEnglish,scientificName,cropFamily,cropCategory,iconAsset,notes);

@override
String toString() {
  return 'Crop(id: $id, canonicalDari: $canonicalDari, verifiedByExpert: $verifiedByExpert, canonicalPashto: $canonicalPashto, canonicalEnglish: $canonicalEnglish, scientificName: $scientificName, cropFamily: $cropFamily, cropCategory: $cropCategory, iconAsset: $iconAsset, notes: $notes)';
}


}

/// @nodoc
abstract mixin class _$CropCopyWith<$Res> implements $CropCopyWith<$Res> {
  factory _$CropCopyWith(_Crop value, $Res Function(_Crop) _then) = __$CropCopyWithImpl;
@override @useResult
$Res call({
 int id, String canonicalDari, bool verifiedByExpert, String? canonicalPashto, String? canonicalEnglish, String? scientificName, String? cropFamily, String? cropCategory, String? iconAsset, String? notes
});




}
/// @nodoc
class __$CropCopyWithImpl<$Res>
    implements _$CropCopyWith<$Res> {
  __$CropCopyWithImpl(this._self, this._then);

  final _Crop _self;
  final $Res Function(_Crop) _then;

/// Create a copy of Crop
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? canonicalDari = null,Object? verifiedByExpert = null,Object? canonicalPashto = freezed,Object? canonicalEnglish = freezed,Object? scientificName = freezed,Object? cropFamily = freezed,Object? cropCategory = freezed,Object? iconAsset = freezed,Object? notes = freezed,}) {
  return _then(_Crop(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,canonicalDari: null == canonicalDari ? _self.canonicalDari : canonicalDari // ignore: cast_nullable_to_non_nullable
as String,verifiedByExpert: null == verifiedByExpert ? _self.verifiedByExpert : verifiedByExpert // ignore: cast_nullable_to_non_nullable
as bool,canonicalPashto: freezed == canonicalPashto ? _self.canonicalPashto : canonicalPashto // ignore: cast_nullable_to_non_nullable
as String?,canonicalEnglish: freezed == canonicalEnglish ? _self.canonicalEnglish : canonicalEnglish // ignore: cast_nullable_to_non_nullable
as String?,scientificName: freezed == scientificName ? _self.scientificName : scientificName // ignore: cast_nullable_to_non_nullable
as String?,cropFamily: freezed == cropFamily ? _self.cropFamily : cropFamily // ignore: cast_nullable_to_non_nullable
as String?,cropCategory: freezed == cropCategory ? _self.cropCategory : cropCategory // ignore: cast_nullable_to_non_nullable
as String?,iconAsset: freezed == iconAsset ? _self.iconAsset : iconAsset // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
