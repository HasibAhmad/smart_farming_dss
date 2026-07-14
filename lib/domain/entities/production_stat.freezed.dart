// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'production_stat.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProductionStat {

 int get id; int get cropId; bool get isNationalTotal; String get citationKey; int? get provinceId; double? get areaHa; double? get yieldTPerHa; double? get productionT;
/// Create a copy of ProductionStat
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductionStatCopyWith<ProductionStat> get copyWith => _$ProductionStatCopyWithImpl<ProductionStat>(this as ProductionStat, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductionStat&&(identical(other.id, id) || other.id == id)&&(identical(other.cropId, cropId) || other.cropId == cropId)&&(identical(other.isNationalTotal, isNationalTotal) || other.isNationalTotal == isNationalTotal)&&(identical(other.citationKey, citationKey) || other.citationKey == citationKey)&&(identical(other.provinceId, provinceId) || other.provinceId == provinceId)&&(identical(other.areaHa, areaHa) || other.areaHa == areaHa)&&(identical(other.yieldTPerHa, yieldTPerHa) || other.yieldTPerHa == yieldTPerHa)&&(identical(other.productionT, productionT) || other.productionT == productionT));
}


@override
int get hashCode => Object.hash(runtimeType,id,cropId,isNationalTotal,citationKey,provinceId,areaHa,yieldTPerHa,productionT);

@override
String toString() {
  return 'ProductionStat(id: $id, cropId: $cropId, isNationalTotal: $isNationalTotal, citationKey: $citationKey, provinceId: $provinceId, areaHa: $areaHa, yieldTPerHa: $yieldTPerHa, productionT: $productionT)';
}


}

/// @nodoc
abstract mixin class $ProductionStatCopyWith<$Res>  {
  factory $ProductionStatCopyWith(ProductionStat value, $Res Function(ProductionStat) _then) = _$ProductionStatCopyWithImpl;
@useResult
$Res call({
 int id, int cropId, bool isNationalTotal, String citationKey, int? provinceId, double? areaHa, double? yieldTPerHa, double? productionT
});




}
/// @nodoc
class _$ProductionStatCopyWithImpl<$Res>
    implements $ProductionStatCopyWith<$Res> {
  _$ProductionStatCopyWithImpl(this._self, this._then);

  final ProductionStat _self;
  final $Res Function(ProductionStat) _then;

/// Create a copy of ProductionStat
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? cropId = null,Object? isNationalTotal = null,Object? citationKey = null,Object? provinceId = freezed,Object? areaHa = freezed,Object? yieldTPerHa = freezed,Object? productionT = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,cropId: null == cropId ? _self.cropId : cropId // ignore: cast_nullable_to_non_nullable
as int,isNationalTotal: null == isNationalTotal ? _self.isNationalTotal : isNationalTotal // ignore: cast_nullable_to_non_nullable
as bool,citationKey: null == citationKey ? _self.citationKey : citationKey // ignore: cast_nullable_to_non_nullable
as String,provinceId: freezed == provinceId ? _self.provinceId : provinceId // ignore: cast_nullable_to_non_nullable
as int?,areaHa: freezed == areaHa ? _self.areaHa : areaHa // ignore: cast_nullable_to_non_nullable
as double?,yieldTPerHa: freezed == yieldTPerHa ? _self.yieldTPerHa : yieldTPerHa // ignore: cast_nullable_to_non_nullable
as double?,productionT: freezed == productionT ? _self.productionT : productionT // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductionStat].
extension ProductionStatPatterns on ProductionStat {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductionStat value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductionStat() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductionStat value)  $default,){
final _that = this;
switch (_that) {
case _ProductionStat():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductionStat value)?  $default,){
final _that = this;
switch (_that) {
case _ProductionStat() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int cropId,  bool isNationalTotal,  String citationKey,  int? provinceId,  double? areaHa,  double? yieldTPerHa,  double? productionT)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductionStat() when $default != null:
return $default(_that.id,_that.cropId,_that.isNationalTotal,_that.citationKey,_that.provinceId,_that.areaHa,_that.yieldTPerHa,_that.productionT);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int cropId,  bool isNationalTotal,  String citationKey,  int? provinceId,  double? areaHa,  double? yieldTPerHa,  double? productionT)  $default,) {final _that = this;
switch (_that) {
case _ProductionStat():
return $default(_that.id,_that.cropId,_that.isNationalTotal,_that.citationKey,_that.provinceId,_that.areaHa,_that.yieldTPerHa,_that.productionT);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int cropId,  bool isNationalTotal,  String citationKey,  int? provinceId,  double? areaHa,  double? yieldTPerHa,  double? productionT)?  $default,) {final _that = this;
switch (_that) {
case _ProductionStat() when $default != null:
return $default(_that.id,_that.cropId,_that.isNationalTotal,_that.citationKey,_that.provinceId,_that.areaHa,_that.yieldTPerHa,_that.productionT);case _:
  return null;

}
}

}

/// @nodoc


class _ProductionStat implements ProductionStat {
  const _ProductionStat({required this.id, required this.cropId, required this.isNationalTotal, required this.citationKey, this.provinceId, this.areaHa, this.yieldTPerHa, this.productionT});
  

@override final  int id;
@override final  int cropId;
@override final  bool isNationalTotal;
@override final  String citationKey;
@override final  int? provinceId;
@override final  double? areaHa;
@override final  double? yieldTPerHa;
@override final  double? productionT;

/// Create a copy of ProductionStat
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductionStatCopyWith<_ProductionStat> get copyWith => __$ProductionStatCopyWithImpl<_ProductionStat>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductionStat&&(identical(other.id, id) || other.id == id)&&(identical(other.cropId, cropId) || other.cropId == cropId)&&(identical(other.isNationalTotal, isNationalTotal) || other.isNationalTotal == isNationalTotal)&&(identical(other.citationKey, citationKey) || other.citationKey == citationKey)&&(identical(other.provinceId, provinceId) || other.provinceId == provinceId)&&(identical(other.areaHa, areaHa) || other.areaHa == areaHa)&&(identical(other.yieldTPerHa, yieldTPerHa) || other.yieldTPerHa == yieldTPerHa)&&(identical(other.productionT, productionT) || other.productionT == productionT));
}


@override
int get hashCode => Object.hash(runtimeType,id,cropId,isNationalTotal,citationKey,provinceId,areaHa,yieldTPerHa,productionT);

@override
String toString() {
  return 'ProductionStat(id: $id, cropId: $cropId, isNationalTotal: $isNationalTotal, citationKey: $citationKey, provinceId: $provinceId, areaHa: $areaHa, yieldTPerHa: $yieldTPerHa, productionT: $productionT)';
}


}

/// @nodoc
abstract mixin class _$ProductionStatCopyWith<$Res> implements $ProductionStatCopyWith<$Res> {
  factory _$ProductionStatCopyWith(_ProductionStat value, $Res Function(_ProductionStat) _then) = __$ProductionStatCopyWithImpl;
@override @useResult
$Res call({
 int id, int cropId, bool isNationalTotal, String citationKey, int? provinceId, double? areaHa, double? yieldTPerHa, double? productionT
});




}
/// @nodoc
class __$ProductionStatCopyWithImpl<$Res>
    implements _$ProductionStatCopyWith<$Res> {
  __$ProductionStatCopyWithImpl(this._self, this._then);

  final _ProductionStat _self;
  final $Res Function(_ProductionStat) _then;

/// Create a copy of ProductionStat
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? cropId = null,Object? isNationalTotal = null,Object? citationKey = null,Object? provinceId = freezed,Object? areaHa = freezed,Object? yieldTPerHa = freezed,Object? productionT = freezed,}) {
  return _then(_ProductionStat(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,cropId: null == cropId ? _self.cropId : cropId // ignore: cast_nullable_to_non_nullable
as int,isNationalTotal: null == isNationalTotal ? _self.isNationalTotal : isNationalTotal // ignore: cast_nullable_to_non_nullable
as bool,citationKey: null == citationKey ? _self.citationKey : citationKey // ignore: cast_nullable_to_non_nullable
as String,provinceId: freezed == provinceId ? _self.provinceId : provinceId // ignore: cast_nullable_to_non_nullable
as int?,areaHa: freezed == areaHa ? _self.areaHa : areaHa // ignore: cast_nullable_to_non_nullable
as double?,yieldTPerHa: freezed == yieldTPerHa ? _self.yieldTPerHa : yieldTPerHa // ignore: cast_nullable_to_non_nullable
as double?,productionT: freezed == productionT ? _self.productionT : productionT // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

// dart format on
