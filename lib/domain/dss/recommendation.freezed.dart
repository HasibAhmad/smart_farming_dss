// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'recommendation.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RecommendationInputs {

 int get cropId; double get areaJerib; ClimateZone get climateZone; YieldGoal get yieldGoal; int? get farmId; int? get provinceId; int? get soilSimpleId; int? get previousCropId; SolarHijriDate? get today;
/// Create a copy of RecommendationInputs
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecommendationInputsCopyWith<RecommendationInputs> get copyWith => _$RecommendationInputsCopyWithImpl<RecommendationInputs>(this as RecommendationInputs, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecommendationInputs&&(identical(other.cropId, cropId) || other.cropId == cropId)&&(identical(other.areaJerib, areaJerib) || other.areaJerib == areaJerib)&&(identical(other.climateZone, climateZone) || other.climateZone == climateZone)&&(identical(other.yieldGoal, yieldGoal) || other.yieldGoal == yieldGoal)&&(identical(other.farmId, farmId) || other.farmId == farmId)&&(identical(other.provinceId, provinceId) || other.provinceId == provinceId)&&(identical(other.soilSimpleId, soilSimpleId) || other.soilSimpleId == soilSimpleId)&&(identical(other.previousCropId, previousCropId) || other.previousCropId == previousCropId)&&(identical(other.today, today) || other.today == today));
}


@override
int get hashCode => Object.hash(runtimeType,cropId,areaJerib,climateZone,yieldGoal,farmId,provinceId,soilSimpleId,previousCropId,today);

@override
String toString() {
  return 'RecommendationInputs(cropId: $cropId, areaJerib: $areaJerib, climateZone: $climateZone, yieldGoal: $yieldGoal, farmId: $farmId, provinceId: $provinceId, soilSimpleId: $soilSimpleId, previousCropId: $previousCropId, today: $today)';
}


}

/// @nodoc
abstract mixin class $RecommendationInputsCopyWith<$Res>  {
  factory $RecommendationInputsCopyWith(RecommendationInputs value, $Res Function(RecommendationInputs) _then) = _$RecommendationInputsCopyWithImpl;
@useResult
$Res call({
 int cropId, double areaJerib, ClimateZone climateZone, YieldGoal yieldGoal, int? farmId, int? provinceId, int? soilSimpleId, int? previousCropId, SolarHijriDate? today
});




}
/// @nodoc
class _$RecommendationInputsCopyWithImpl<$Res>
    implements $RecommendationInputsCopyWith<$Res> {
  _$RecommendationInputsCopyWithImpl(this._self, this._then);

  final RecommendationInputs _self;
  final $Res Function(RecommendationInputs) _then;

/// Create a copy of RecommendationInputs
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? cropId = null,Object? areaJerib = null,Object? climateZone = null,Object? yieldGoal = null,Object? farmId = freezed,Object? provinceId = freezed,Object? soilSimpleId = freezed,Object? previousCropId = freezed,Object? today = freezed,}) {
  return _then(_self.copyWith(
cropId: null == cropId ? _self.cropId : cropId // ignore: cast_nullable_to_non_nullable
as int,areaJerib: null == areaJerib ? _self.areaJerib : areaJerib // ignore: cast_nullable_to_non_nullable
as double,climateZone: null == climateZone ? _self.climateZone : climateZone // ignore: cast_nullable_to_non_nullable
as ClimateZone,yieldGoal: null == yieldGoal ? _self.yieldGoal : yieldGoal // ignore: cast_nullable_to_non_nullable
as YieldGoal,farmId: freezed == farmId ? _self.farmId : farmId // ignore: cast_nullable_to_non_nullable
as int?,provinceId: freezed == provinceId ? _self.provinceId : provinceId // ignore: cast_nullable_to_non_nullable
as int?,soilSimpleId: freezed == soilSimpleId ? _self.soilSimpleId : soilSimpleId // ignore: cast_nullable_to_non_nullable
as int?,previousCropId: freezed == previousCropId ? _self.previousCropId : previousCropId // ignore: cast_nullable_to_non_nullable
as int?,today: freezed == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as SolarHijriDate?,
  ));
}

}


/// Adds pattern-matching-related methods to [RecommendationInputs].
extension RecommendationInputsPatterns on RecommendationInputs {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecommendationInputs value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecommendationInputs() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecommendationInputs value)  $default,){
final _that = this;
switch (_that) {
case _RecommendationInputs():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecommendationInputs value)?  $default,){
final _that = this;
switch (_that) {
case _RecommendationInputs() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int cropId,  double areaJerib,  ClimateZone climateZone,  YieldGoal yieldGoal,  int? farmId,  int? provinceId,  int? soilSimpleId,  int? previousCropId,  SolarHijriDate? today)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecommendationInputs() when $default != null:
return $default(_that.cropId,_that.areaJerib,_that.climateZone,_that.yieldGoal,_that.farmId,_that.provinceId,_that.soilSimpleId,_that.previousCropId,_that.today);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int cropId,  double areaJerib,  ClimateZone climateZone,  YieldGoal yieldGoal,  int? farmId,  int? provinceId,  int? soilSimpleId,  int? previousCropId,  SolarHijriDate? today)  $default,) {final _that = this;
switch (_that) {
case _RecommendationInputs():
return $default(_that.cropId,_that.areaJerib,_that.climateZone,_that.yieldGoal,_that.farmId,_that.provinceId,_that.soilSimpleId,_that.previousCropId,_that.today);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int cropId,  double areaJerib,  ClimateZone climateZone,  YieldGoal yieldGoal,  int? farmId,  int? provinceId,  int? soilSimpleId,  int? previousCropId,  SolarHijriDate? today)?  $default,) {final _that = this;
switch (_that) {
case _RecommendationInputs() when $default != null:
return $default(_that.cropId,_that.areaJerib,_that.climateZone,_that.yieldGoal,_that.farmId,_that.provinceId,_that.soilSimpleId,_that.previousCropId,_that.today);case _:
  return null;

}
}

}

/// @nodoc


class _RecommendationInputs implements RecommendationInputs {
  const _RecommendationInputs({required this.cropId, required this.areaJerib, required this.climateZone, required this.yieldGoal, this.farmId, this.provinceId, this.soilSimpleId, this.previousCropId, this.today});
  

@override final  int cropId;
@override final  double areaJerib;
@override final  ClimateZone climateZone;
@override final  YieldGoal yieldGoal;
@override final  int? farmId;
@override final  int? provinceId;
@override final  int? soilSimpleId;
@override final  int? previousCropId;
@override final  SolarHijriDate? today;

/// Create a copy of RecommendationInputs
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecommendationInputsCopyWith<_RecommendationInputs> get copyWith => __$RecommendationInputsCopyWithImpl<_RecommendationInputs>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecommendationInputs&&(identical(other.cropId, cropId) || other.cropId == cropId)&&(identical(other.areaJerib, areaJerib) || other.areaJerib == areaJerib)&&(identical(other.climateZone, climateZone) || other.climateZone == climateZone)&&(identical(other.yieldGoal, yieldGoal) || other.yieldGoal == yieldGoal)&&(identical(other.farmId, farmId) || other.farmId == farmId)&&(identical(other.provinceId, provinceId) || other.provinceId == provinceId)&&(identical(other.soilSimpleId, soilSimpleId) || other.soilSimpleId == soilSimpleId)&&(identical(other.previousCropId, previousCropId) || other.previousCropId == previousCropId)&&(identical(other.today, today) || other.today == today));
}


@override
int get hashCode => Object.hash(runtimeType,cropId,areaJerib,climateZone,yieldGoal,farmId,provinceId,soilSimpleId,previousCropId,today);

@override
String toString() {
  return 'RecommendationInputs(cropId: $cropId, areaJerib: $areaJerib, climateZone: $climateZone, yieldGoal: $yieldGoal, farmId: $farmId, provinceId: $provinceId, soilSimpleId: $soilSimpleId, previousCropId: $previousCropId, today: $today)';
}


}

/// @nodoc
abstract mixin class _$RecommendationInputsCopyWith<$Res> implements $RecommendationInputsCopyWith<$Res> {
  factory _$RecommendationInputsCopyWith(_RecommendationInputs value, $Res Function(_RecommendationInputs) _then) = __$RecommendationInputsCopyWithImpl;
@override @useResult
$Res call({
 int cropId, double areaJerib, ClimateZone climateZone, YieldGoal yieldGoal, int? farmId, int? provinceId, int? soilSimpleId, int? previousCropId, SolarHijriDate? today
});




}
/// @nodoc
class __$RecommendationInputsCopyWithImpl<$Res>
    implements _$RecommendationInputsCopyWith<$Res> {
  __$RecommendationInputsCopyWithImpl(this._self, this._then);

  final _RecommendationInputs _self;
  final $Res Function(_RecommendationInputs) _then;

/// Create a copy of RecommendationInputs
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? cropId = null,Object? areaJerib = null,Object? climateZone = null,Object? yieldGoal = null,Object? farmId = freezed,Object? provinceId = freezed,Object? soilSimpleId = freezed,Object? previousCropId = freezed,Object? today = freezed,}) {
  return _then(_RecommendationInputs(
cropId: null == cropId ? _self.cropId : cropId // ignore: cast_nullable_to_non_nullable
as int,areaJerib: null == areaJerib ? _self.areaJerib : areaJerib // ignore: cast_nullable_to_non_nullable
as double,climateZone: null == climateZone ? _self.climateZone : climateZone // ignore: cast_nullable_to_non_nullable
as ClimateZone,yieldGoal: null == yieldGoal ? _self.yieldGoal : yieldGoal // ignore: cast_nullable_to_non_nullable
as YieldGoal,farmId: freezed == farmId ? _self.farmId : farmId // ignore: cast_nullable_to_non_nullable
as int?,provinceId: freezed == provinceId ? _self.provinceId : provinceId // ignore: cast_nullable_to_non_nullable
as int?,soilSimpleId: freezed == soilSimpleId ? _self.soilSimpleId : soilSimpleId // ignore: cast_nullable_to_non_nullable
as int?,previousCropId: freezed == previousCropId ? _self.previousCropId : previousCropId // ignore: cast_nullable_to_non_nullable
as int?,today: freezed == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as SolarHijriDate?,
  ));
}


}

/// @nodoc
mixin _$FertilizerBlock {

 double get areaJerib; double? get ureaKgPerJerib; double? get dapKgPerJerib; double? get organicTonsPerJerib; double? get ureaKgTotal; double? get dapKgTotal; double? get organicTonsTotal;
/// Create a copy of FertilizerBlock
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FertilizerBlockCopyWith<FertilizerBlock> get copyWith => _$FertilizerBlockCopyWithImpl<FertilizerBlock>(this as FertilizerBlock, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FertilizerBlock&&(identical(other.areaJerib, areaJerib) || other.areaJerib == areaJerib)&&(identical(other.ureaKgPerJerib, ureaKgPerJerib) || other.ureaKgPerJerib == ureaKgPerJerib)&&(identical(other.dapKgPerJerib, dapKgPerJerib) || other.dapKgPerJerib == dapKgPerJerib)&&(identical(other.organicTonsPerJerib, organicTonsPerJerib) || other.organicTonsPerJerib == organicTonsPerJerib)&&(identical(other.ureaKgTotal, ureaKgTotal) || other.ureaKgTotal == ureaKgTotal)&&(identical(other.dapKgTotal, dapKgTotal) || other.dapKgTotal == dapKgTotal)&&(identical(other.organicTonsTotal, organicTonsTotal) || other.organicTonsTotal == organicTonsTotal));
}


@override
int get hashCode => Object.hash(runtimeType,areaJerib,ureaKgPerJerib,dapKgPerJerib,organicTonsPerJerib,ureaKgTotal,dapKgTotal,organicTonsTotal);

@override
String toString() {
  return 'FertilizerBlock(areaJerib: $areaJerib, ureaKgPerJerib: $ureaKgPerJerib, dapKgPerJerib: $dapKgPerJerib, organicTonsPerJerib: $organicTonsPerJerib, ureaKgTotal: $ureaKgTotal, dapKgTotal: $dapKgTotal, organicTonsTotal: $organicTonsTotal)';
}


}

/// @nodoc
abstract mixin class $FertilizerBlockCopyWith<$Res>  {
  factory $FertilizerBlockCopyWith(FertilizerBlock value, $Res Function(FertilizerBlock) _then) = _$FertilizerBlockCopyWithImpl;
@useResult
$Res call({
 double areaJerib, double? ureaKgPerJerib, double? dapKgPerJerib, double? organicTonsPerJerib, double? ureaKgTotal, double? dapKgTotal, double? organicTonsTotal
});




}
/// @nodoc
class _$FertilizerBlockCopyWithImpl<$Res>
    implements $FertilizerBlockCopyWith<$Res> {
  _$FertilizerBlockCopyWithImpl(this._self, this._then);

  final FertilizerBlock _self;
  final $Res Function(FertilizerBlock) _then;

/// Create a copy of FertilizerBlock
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? areaJerib = null,Object? ureaKgPerJerib = freezed,Object? dapKgPerJerib = freezed,Object? organicTonsPerJerib = freezed,Object? ureaKgTotal = freezed,Object? dapKgTotal = freezed,Object? organicTonsTotal = freezed,}) {
  return _then(_self.copyWith(
areaJerib: null == areaJerib ? _self.areaJerib : areaJerib // ignore: cast_nullable_to_non_nullable
as double,ureaKgPerJerib: freezed == ureaKgPerJerib ? _self.ureaKgPerJerib : ureaKgPerJerib // ignore: cast_nullable_to_non_nullable
as double?,dapKgPerJerib: freezed == dapKgPerJerib ? _self.dapKgPerJerib : dapKgPerJerib // ignore: cast_nullable_to_non_nullable
as double?,organicTonsPerJerib: freezed == organicTonsPerJerib ? _self.organicTonsPerJerib : organicTonsPerJerib // ignore: cast_nullable_to_non_nullable
as double?,ureaKgTotal: freezed == ureaKgTotal ? _self.ureaKgTotal : ureaKgTotal // ignore: cast_nullable_to_non_nullable
as double?,dapKgTotal: freezed == dapKgTotal ? _self.dapKgTotal : dapKgTotal // ignore: cast_nullable_to_non_nullable
as double?,organicTonsTotal: freezed == organicTonsTotal ? _self.organicTonsTotal : organicTonsTotal // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [FertilizerBlock].
extension FertilizerBlockPatterns on FertilizerBlock {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FertilizerBlock value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FertilizerBlock() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FertilizerBlock value)  $default,){
final _that = this;
switch (_that) {
case _FertilizerBlock():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FertilizerBlock value)?  $default,){
final _that = this;
switch (_that) {
case _FertilizerBlock() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double areaJerib,  double? ureaKgPerJerib,  double? dapKgPerJerib,  double? organicTonsPerJerib,  double? ureaKgTotal,  double? dapKgTotal,  double? organicTonsTotal)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FertilizerBlock() when $default != null:
return $default(_that.areaJerib,_that.ureaKgPerJerib,_that.dapKgPerJerib,_that.organicTonsPerJerib,_that.ureaKgTotal,_that.dapKgTotal,_that.organicTonsTotal);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double areaJerib,  double? ureaKgPerJerib,  double? dapKgPerJerib,  double? organicTonsPerJerib,  double? ureaKgTotal,  double? dapKgTotal,  double? organicTonsTotal)  $default,) {final _that = this;
switch (_that) {
case _FertilizerBlock():
return $default(_that.areaJerib,_that.ureaKgPerJerib,_that.dapKgPerJerib,_that.organicTonsPerJerib,_that.ureaKgTotal,_that.dapKgTotal,_that.organicTonsTotal);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double areaJerib,  double? ureaKgPerJerib,  double? dapKgPerJerib,  double? organicTonsPerJerib,  double? ureaKgTotal,  double? dapKgTotal,  double? organicTonsTotal)?  $default,) {final _that = this;
switch (_that) {
case _FertilizerBlock() when $default != null:
return $default(_that.areaJerib,_that.ureaKgPerJerib,_that.dapKgPerJerib,_that.organicTonsPerJerib,_that.ureaKgTotal,_that.dapKgTotal,_that.organicTonsTotal);case _:
  return null;

}
}

}

/// @nodoc


class _FertilizerBlock implements FertilizerBlock {
  const _FertilizerBlock({required this.areaJerib, this.ureaKgPerJerib, this.dapKgPerJerib, this.organicTonsPerJerib, this.ureaKgTotal, this.dapKgTotal, this.organicTonsTotal});
  

@override final  double areaJerib;
@override final  double? ureaKgPerJerib;
@override final  double? dapKgPerJerib;
@override final  double? organicTonsPerJerib;
@override final  double? ureaKgTotal;
@override final  double? dapKgTotal;
@override final  double? organicTonsTotal;

/// Create a copy of FertilizerBlock
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FertilizerBlockCopyWith<_FertilizerBlock> get copyWith => __$FertilizerBlockCopyWithImpl<_FertilizerBlock>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FertilizerBlock&&(identical(other.areaJerib, areaJerib) || other.areaJerib == areaJerib)&&(identical(other.ureaKgPerJerib, ureaKgPerJerib) || other.ureaKgPerJerib == ureaKgPerJerib)&&(identical(other.dapKgPerJerib, dapKgPerJerib) || other.dapKgPerJerib == dapKgPerJerib)&&(identical(other.organicTonsPerJerib, organicTonsPerJerib) || other.organicTonsPerJerib == organicTonsPerJerib)&&(identical(other.ureaKgTotal, ureaKgTotal) || other.ureaKgTotal == ureaKgTotal)&&(identical(other.dapKgTotal, dapKgTotal) || other.dapKgTotal == dapKgTotal)&&(identical(other.organicTonsTotal, organicTonsTotal) || other.organicTonsTotal == organicTonsTotal));
}


@override
int get hashCode => Object.hash(runtimeType,areaJerib,ureaKgPerJerib,dapKgPerJerib,organicTonsPerJerib,ureaKgTotal,dapKgTotal,organicTonsTotal);

@override
String toString() {
  return 'FertilizerBlock(areaJerib: $areaJerib, ureaKgPerJerib: $ureaKgPerJerib, dapKgPerJerib: $dapKgPerJerib, organicTonsPerJerib: $organicTonsPerJerib, ureaKgTotal: $ureaKgTotal, dapKgTotal: $dapKgTotal, organicTonsTotal: $organicTonsTotal)';
}


}

/// @nodoc
abstract mixin class _$FertilizerBlockCopyWith<$Res> implements $FertilizerBlockCopyWith<$Res> {
  factory _$FertilizerBlockCopyWith(_FertilizerBlock value, $Res Function(_FertilizerBlock) _then) = __$FertilizerBlockCopyWithImpl;
@override @useResult
$Res call({
 double areaJerib, double? ureaKgPerJerib, double? dapKgPerJerib, double? organicTonsPerJerib, double? ureaKgTotal, double? dapKgTotal, double? organicTonsTotal
});




}
/// @nodoc
class __$FertilizerBlockCopyWithImpl<$Res>
    implements _$FertilizerBlockCopyWith<$Res> {
  __$FertilizerBlockCopyWithImpl(this._self, this._then);

  final _FertilizerBlock _self;
  final $Res Function(_FertilizerBlock) _then;

/// Create a copy of FertilizerBlock
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? areaJerib = null,Object? ureaKgPerJerib = freezed,Object? dapKgPerJerib = freezed,Object? organicTonsPerJerib = freezed,Object? ureaKgTotal = freezed,Object? dapKgTotal = freezed,Object? organicTonsTotal = freezed,}) {
  return _then(_FertilizerBlock(
areaJerib: null == areaJerib ? _self.areaJerib : areaJerib // ignore: cast_nullable_to_non_nullable
as double,ureaKgPerJerib: freezed == ureaKgPerJerib ? _self.ureaKgPerJerib : ureaKgPerJerib // ignore: cast_nullable_to_non_nullable
as double?,dapKgPerJerib: freezed == dapKgPerJerib ? _self.dapKgPerJerib : dapKgPerJerib // ignore: cast_nullable_to_non_nullable
as double?,organicTonsPerJerib: freezed == organicTonsPerJerib ? _self.organicTonsPerJerib : organicTonsPerJerib // ignore: cast_nullable_to_non_nullable
as double?,ureaKgTotal: freezed == ureaKgTotal ? _self.ureaKgTotal : ureaKgTotal // ignore: cast_nullable_to_non_nullable
as double?,dapKgTotal: freezed == dapKgTotal ? _self.dapKgTotal : dapKgTotal // ignore: cast_nullable_to_non_nullable
as double?,organicTonsTotal: freezed == organicTonsTotal ? _self.organicTonsTotal : organicTonsTotal // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

/// @nodoc
mixin _$SeedBlock {

 double get areaJerib; double? get drillKgPerJeribMin; double? get drillKgPerJeribMax; double? get broadcastKgPerJeribMin; double? get broadcastKgPerJeribMax; double? get drillKgTotalMin; double? get drillKgTotalMax; double? get broadcastKgTotalMin; double? get broadcastKgTotalMax;
/// Create a copy of SeedBlock
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SeedBlockCopyWith<SeedBlock> get copyWith => _$SeedBlockCopyWithImpl<SeedBlock>(this as SeedBlock, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SeedBlock&&(identical(other.areaJerib, areaJerib) || other.areaJerib == areaJerib)&&(identical(other.drillKgPerJeribMin, drillKgPerJeribMin) || other.drillKgPerJeribMin == drillKgPerJeribMin)&&(identical(other.drillKgPerJeribMax, drillKgPerJeribMax) || other.drillKgPerJeribMax == drillKgPerJeribMax)&&(identical(other.broadcastKgPerJeribMin, broadcastKgPerJeribMin) || other.broadcastKgPerJeribMin == broadcastKgPerJeribMin)&&(identical(other.broadcastKgPerJeribMax, broadcastKgPerJeribMax) || other.broadcastKgPerJeribMax == broadcastKgPerJeribMax)&&(identical(other.drillKgTotalMin, drillKgTotalMin) || other.drillKgTotalMin == drillKgTotalMin)&&(identical(other.drillKgTotalMax, drillKgTotalMax) || other.drillKgTotalMax == drillKgTotalMax)&&(identical(other.broadcastKgTotalMin, broadcastKgTotalMin) || other.broadcastKgTotalMin == broadcastKgTotalMin)&&(identical(other.broadcastKgTotalMax, broadcastKgTotalMax) || other.broadcastKgTotalMax == broadcastKgTotalMax));
}


@override
int get hashCode => Object.hash(runtimeType,areaJerib,drillKgPerJeribMin,drillKgPerJeribMax,broadcastKgPerJeribMin,broadcastKgPerJeribMax,drillKgTotalMin,drillKgTotalMax,broadcastKgTotalMin,broadcastKgTotalMax);

@override
String toString() {
  return 'SeedBlock(areaJerib: $areaJerib, drillKgPerJeribMin: $drillKgPerJeribMin, drillKgPerJeribMax: $drillKgPerJeribMax, broadcastKgPerJeribMin: $broadcastKgPerJeribMin, broadcastKgPerJeribMax: $broadcastKgPerJeribMax, drillKgTotalMin: $drillKgTotalMin, drillKgTotalMax: $drillKgTotalMax, broadcastKgTotalMin: $broadcastKgTotalMin, broadcastKgTotalMax: $broadcastKgTotalMax)';
}


}

/// @nodoc
abstract mixin class $SeedBlockCopyWith<$Res>  {
  factory $SeedBlockCopyWith(SeedBlock value, $Res Function(SeedBlock) _then) = _$SeedBlockCopyWithImpl;
@useResult
$Res call({
 double areaJerib, double? drillKgPerJeribMin, double? drillKgPerJeribMax, double? broadcastKgPerJeribMin, double? broadcastKgPerJeribMax, double? drillKgTotalMin, double? drillKgTotalMax, double? broadcastKgTotalMin, double? broadcastKgTotalMax
});




}
/// @nodoc
class _$SeedBlockCopyWithImpl<$Res>
    implements $SeedBlockCopyWith<$Res> {
  _$SeedBlockCopyWithImpl(this._self, this._then);

  final SeedBlock _self;
  final $Res Function(SeedBlock) _then;

/// Create a copy of SeedBlock
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? areaJerib = null,Object? drillKgPerJeribMin = freezed,Object? drillKgPerJeribMax = freezed,Object? broadcastKgPerJeribMin = freezed,Object? broadcastKgPerJeribMax = freezed,Object? drillKgTotalMin = freezed,Object? drillKgTotalMax = freezed,Object? broadcastKgTotalMin = freezed,Object? broadcastKgTotalMax = freezed,}) {
  return _then(_self.copyWith(
areaJerib: null == areaJerib ? _self.areaJerib : areaJerib // ignore: cast_nullable_to_non_nullable
as double,drillKgPerJeribMin: freezed == drillKgPerJeribMin ? _self.drillKgPerJeribMin : drillKgPerJeribMin // ignore: cast_nullable_to_non_nullable
as double?,drillKgPerJeribMax: freezed == drillKgPerJeribMax ? _self.drillKgPerJeribMax : drillKgPerJeribMax // ignore: cast_nullable_to_non_nullable
as double?,broadcastKgPerJeribMin: freezed == broadcastKgPerJeribMin ? _self.broadcastKgPerJeribMin : broadcastKgPerJeribMin // ignore: cast_nullable_to_non_nullable
as double?,broadcastKgPerJeribMax: freezed == broadcastKgPerJeribMax ? _self.broadcastKgPerJeribMax : broadcastKgPerJeribMax // ignore: cast_nullable_to_non_nullable
as double?,drillKgTotalMin: freezed == drillKgTotalMin ? _self.drillKgTotalMin : drillKgTotalMin // ignore: cast_nullable_to_non_nullable
as double?,drillKgTotalMax: freezed == drillKgTotalMax ? _self.drillKgTotalMax : drillKgTotalMax // ignore: cast_nullable_to_non_nullable
as double?,broadcastKgTotalMin: freezed == broadcastKgTotalMin ? _self.broadcastKgTotalMin : broadcastKgTotalMin // ignore: cast_nullable_to_non_nullable
as double?,broadcastKgTotalMax: freezed == broadcastKgTotalMax ? _self.broadcastKgTotalMax : broadcastKgTotalMax // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [SeedBlock].
extension SeedBlockPatterns on SeedBlock {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SeedBlock value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SeedBlock() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SeedBlock value)  $default,){
final _that = this;
switch (_that) {
case _SeedBlock():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SeedBlock value)?  $default,){
final _that = this;
switch (_that) {
case _SeedBlock() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double areaJerib,  double? drillKgPerJeribMin,  double? drillKgPerJeribMax,  double? broadcastKgPerJeribMin,  double? broadcastKgPerJeribMax,  double? drillKgTotalMin,  double? drillKgTotalMax,  double? broadcastKgTotalMin,  double? broadcastKgTotalMax)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SeedBlock() when $default != null:
return $default(_that.areaJerib,_that.drillKgPerJeribMin,_that.drillKgPerJeribMax,_that.broadcastKgPerJeribMin,_that.broadcastKgPerJeribMax,_that.drillKgTotalMin,_that.drillKgTotalMax,_that.broadcastKgTotalMin,_that.broadcastKgTotalMax);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double areaJerib,  double? drillKgPerJeribMin,  double? drillKgPerJeribMax,  double? broadcastKgPerJeribMin,  double? broadcastKgPerJeribMax,  double? drillKgTotalMin,  double? drillKgTotalMax,  double? broadcastKgTotalMin,  double? broadcastKgTotalMax)  $default,) {final _that = this;
switch (_that) {
case _SeedBlock():
return $default(_that.areaJerib,_that.drillKgPerJeribMin,_that.drillKgPerJeribMax,_that.broadcastKgPerJeribMin,_that.broadcastKgPerJeribMax,_that.drillKgTotalMin,_that.drillKgTotalMax,_that.broadcastKgTotalMin,_that.broadcastKgTotalMax);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double areaJerib,  double? drillKgPerJeribMin,  double? drillKgPerJeribMax,  double? broadcastKgPerJeribMin,  double? broadcastKgPerJeribMax,  double? drillKgTotalMin,  double? drillKgTotalMax,  double? broadcastKgTotalMin,  double? broadcastKgTotalMax)?  $default,) {final _that = this;
switch (_that) {
case _SeedBlock() when $default != null:
return $default(_that.areaJerib,_that.drillKgPerJeribMin,_that.drillKgPerJeribMax,_that.broadcastKgPerJeribMin,_that.broadcastKgPerJeribMax,_that.drillKgTotalMin,_that.drillKgTotalMax,_that.broadcastKgTotalMin,_that.broadcastKgTotalMax);case _:
  return null;

}
}

}

/// @nodoc


class _SeedBlock implements SeedBlock {
  const _SeedBlock({required this.areaJerib, this.drillKgPerJeribMin, this.drillKgPerJeribMax, this.broadcastKgPerJeribMin, this.broadcastKgPerJeribMax, this.drillKgTotalMin, this.drillKgTotalMax, this.broadcastKgTotalMin, this.broadcastKgTotalMax});
  

@override final  double areaJerib;
@override final  double? drillKgPerJeribMin;
@override final  double? drillKgPerJeribMax;
@override final  double? broadcastKgPerJeribMin;
@override final  double? broadcastKgPerJeribMax;
@override final  double? drillKgTotalMin;
@override final  double? drillKgTotalMax;
@override final  double? broadcastKgTotalMin;
@override final  double? broadcastKgTotalMax;

/// Create a copy of SeedBlock
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SeedBlockCopyWith<_SeedBlock> get copyWith => __$SeedBlockCopyWithImpl<_SeedBlock>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SeedBlock&&(identical(other.areaJerib, areaJerib) || other.areaJerib == areaJerib)&&(identical(other.drillKgPerJeribMin, drillKgPerJeribMin) || other.drillKgPerJeribMin == drillKgPerJeribMin)&&(identical(other.drillKgPerJeribMax, drillKgPerJeribMax) || other.drillKgPerJeribMax == drillKgPerJeribMax)&&(identical(other.broadcastKgPerJeribMin, broadcastKgPerJeribMin) || other.broadcastKgPerJeribMin == broadcastKgPerJeribMin)&&(identical(other.broadcastKgPerJeribMax, broadcastKgPerJeribMax) || other.broadcastKgPerJeribMax == broadcastKgPerJeribMax)&&(identical(other.drillKgTotalMin, drillKgTotalMin) || other.drillKgTotalMin == drillKgTotalMin)&&(identical(other.drillKgTotalMax, drillKgTotalMax) || other.drillKgTotalMax == drillKgTotalMax)&&(identical(other.broadcastKgTotalMin, broadcastKgTotalMin) || other.broadcastKgTotalMin == broadcastKgTotalMin)&&(identical(other.broadcastKgTotalMax, broadcastKgTotalMax) || other.broadcastKgTotalMax == broadcastKgTotalMax));
}


@override
int get hashCode => Object.hash(runtimeType,areaJerib,drillKgPerJeribMin,drillKgPerJeribMax,broadcastKgPerJeribMin,broadcastKgPerJeribMax,drillKgTotalMin,drillKgTotalMax,broadcastKgTotalMin,broadcastKgTotalMax);

@override
String toString() {
  return 'SeedBlock(areaJerib: $areaJerib, drillKgPerJeribMin: $drillKgPerJeribMin, drillKgPerJeribMax: $drillKgPerJeribMax, broadcastKgPerJeribMin: $broadcastKgPerJeribMin, broadcastKgPerJeribMax: $broadcastKgPerJeribMax, drillKgTotalMin: $drillKgTotalMin, drillKgTotalMax: $drillKgTotalMax, broadcastKgTotalMin: $broadcastKgTotalMin, broadcastKgTotalMax: $broadcastKgTotalMax)';
}


}

/// @nodoc
abstract mixin class _$SeedBlockCopyWith<$Res> implements $SeedBlockCopyWith<$Res> {
  factory _$SeedBlockCopyWith(_SeedBlock value, $Res Function(_SeedBlock) _then) = __$SeedBlockCopyWithImpl;
@override @useResult
$Res call({
 double areaJerib, double? drillKgPerJeribMin, double? drillKgPerJeribMax, double? broadcastKgPerJeribMin, double? broadcastKgPerJeribMax, double? drillKgTotalMin, double? drillKgTotalMax, double? broadcastKgTotalMin, double? broadcastKgTotalMax
});




}
/// @nodoc
class __$SeedBlockCopyWithImpl<$Res>
    implements _$SeedBlockCopyWith<$Res> {
  __$SeedBlockCopyWithImpl(this._self, this._then);

  final _SeedBlock _self;
  final $Res Function(_SeedBlock) _then;

/// Create a copy of SeedBlock
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? areaJerib = null,Object? drillKgPerJeribMin = freezed,Object? drillKgPerJeribMax = freezed,Object? broadcastKgPerJeribMin = freezed,Object? broadcastKgPerJeribMax = freezed,Object? drillKgTotalMin = freezed,Object? drillKgTotalMax = freezed,Object? broadcastKgTotalMin = freezed,Object? broadcastKgTotalMax = freezed,}) {
  return _then(_SeedBlock(
areaJerib: null == areaJerib ? _self.areaJerib : areaJerib // ignore: cast_nullable_to_non_nullable
as double,drillKgPerJeribMin: freezed == drillKgPerJeribMin ? _self.drillKgPerJeribMin : drillKgPerJeribMin // ignore: cast_nullable_to_non_nullable
as double?,drillKgPerJeribMax: freezed == drillKgPerJeribMax ? _self.drillKgPerJeribMax : drillKgPerJeribMax // ignore: cast_nullable_to_non_nullable
as double?,broadcastKgPerJeribMin: freezed == broadcastKgPerJeribMin ? _self.broadcastKgPerJeribMin : broadcastKgPerJeribMin // ignore: cast_nullable_to_non_nullable
as double?,broadcastKgPerJeribMax: freezed == broadcastKgPerJeribMax ? _self.broadcastKgPerJeribMax : broadcastKgPerJeribMax // ignore: cast_nullable_to_non_nullable
as double?,drillKgTotalMin: freezed == drillKgTotalMin ? _self.drillKgTotalMin : drillKgTotalMin // ignore: cast_nullable_to_non_nullable
as double?,drillKgTotalMax: freezed == drillKgTotalMax ? _self.drillKgTotalMax : drillKgTotalMax // ignore: cast_nullable_to_non_nullable
as double?,broadcastKgTotalMin: freezed == broadcastKgTotalMin ? _self.broadcastKgTotalMin : broadcastKgTotalMin // ignore: cast_nullable_to_non_nullable
as double?,broadcastKgTotalMax: freezed == broadcastKgTotalMax ? _self.broadcastKgTotalMax : broadcastKgTotalMax // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

/// @nodoc
mixin _$CalendarBlock {

 CalendarStatus get status; CalendarWindow? get source; int? get daysUntilSowOpens; int? get daysUntilSowCloses; int? get daysUntilHarvestStart;
/// Create a copy of CalendarBlock
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CalendarBlockCopyWith<CalendarBlock> get copyWith => _$CalendarBlockCopyWithImpl<CalendarBlock>(this as CalendarBlock, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CalendarBlock&&(identical(other.status, status) || other.status == status)&&(identical(other.source, source) || other.source == source)&&(identical(other.daysUntilSowOpens, daysUntilSowOpens) || other.daysUntilSowOpens == daysUntilSowOpens)&&(identical(other.daysUntilSowCloses, daysUntilSowCloses) || other.daysUntilSowCloses == daysUntilSowCloses)&&(identical(other.daysUntilHarvestStart, daysUntilHarvestStart) || other.daysUntilHarvestStart == daysUntilHarvestStart));
}


@override
int get hashCode => Object.hash(runtimeType,status,source,daysUntilSowOpens,daysUntilSowCloses,daysUntilHarvestStart);

@override
String toString() {
  return 'CalendarBlock(status: $status, source: $source, daysUntilSowOpens: $daysUntilSowOpens, daysUntilSowCloses: $daysUntilSowCloses, daysUntilHarvestStart: $daysUntilHarvestStart)';
}


}

/// @nodoc
abstract mixin class $CalendarBlockCopyWith<$Res>  {
  factory $CalendarBlockCopyWith(CalendarBlock value, $Res Function(CalendarBlock) _then) = _$CalendarBlockCopyWithImpl;
@useResult
$Res call({
 CalendarStatus status, CalendarWindow? source, int? daysUntilSowOpens, int? daysUntilSowCloses, int? daysUntilHarvestStart
});


$CalendarWindowCopyWith<$Res>? get source;

}
/// @nodoc
class _$CalendarBlockCopyWithImpl<$Res>
    implements $CalendarBlockCopyWith<$Res> {
  _$CalendarBlockCopyWithImpl(this._self, this._then);

  final CalendarBlock _self;
  final $Res Function(CalendarBlock) _then;

/// Create a copy of CalendarBlock
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? source = freezed,Object? daysUntilSowOpens = freezed,Object? daysUntilSowCloses = freezed,Object? daysUntilHarvestStart = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CalendarStatus,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as CalendarWindow?,daysUntilSowOpens: freezed == daysUntilSowOpens ? _self.daysUntilSowOpens : daysUntilSowOpens // ignore: cast_nullable_to_non_nullable
as int?,daysUntilSowCloses: freezed == daysUntilSowCloses ? _self.daysUntilSowCloses : daysUntilSowCloses // ignore: cast_nullable_to_non_nullable
as int?,daysUntilHarvestStart: freezed == daysUntilHarvestStart ? _self.daysUntilHarvestStart : daysUntilHarvestStart // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of CalendarBlock
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CalendarWindowCopyWith<$Res>? get source {
    if (_self.source == null) {
    return null;
  }

  return $CalendarWindowCopyWith<$Res>(_self.source!, (value) {
    return _then(_self.copyWith(source: value));
  });
}
}


/// Adds pattern-matching-related methods to [CalendarBlock].
extension CalendarBlockPatterns on CalendarBlock {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CalendarBlock value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CalendarBlock() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CalendarBlock value)  $default,){
final _that = this;
switch (_that) {
case _CalendarBlock():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CalendarBlock value)?  $default,){
final _that = this;
switch (_that) {
case _CalendarBlock() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CalendarStatus status,  CalendarWindow? source,  int? daysUntilSowOpens,  int? daysUntilSowCloses,  int? daysUntilHarvestStart)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CalendarBlock() when $default != null:
return $default(_that.status,_that.source,_that.daysUntilSowOpens,_that.daysUntilSowCloses,_that.daysUntilHarvestStart);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CalendarStatus status,  CalendarWindow? source,  int? daysUntilSowOpens,  int? daysUntilSowCloses,  int? daysUntilHarvestStart)  $default,) {final _that = this;
switch (_that) {
case _CalendarBlock():
return $default(_that.status,_that.source,_that.daysUntilSowOpens,_that.daysUntilSowCloses,_that.daysUntilHarvestStart);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CalendarStatus status,  CalendarWindow? source,  int? daysUntilSowOpens,  int? daysUntilSowCloses,  int? daysUntilHarvestStart)?  $default,) {final _that = this;
switch (_that) {
case _CalendarBlock() when $default != null:
return $default(_that.status,_that.source,_that.daysUntilSowOpens,_that.daysUntilSowCloses,_that.daysUntilHarvestStart);case _:
  return null;

}
}

}

/// @nodoc


class _CalendarBlock implements CalendarBlock {
  const _CalendarBlock({required this.status, this.source, this.daysUntilSowOpens, this.daysUntilSowCloses, this.daysUntilHarvestStart});
  

@override final  CalendarStatus status;
@override final  CalendarWindow? source;
@override final  int? daysUntilSowOpens;
@override final  int? daysUntilSowCloses;
@override final  int? daysUntilHarvestStart;

/// Create a copy of CalendarBlock
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CalendarBlockCopyWith<_CalendarBlock> get copyWith => __$CalendarBlockCopyWithImpl<_CalendarBlock>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CalendarBlock&&(identical(other.status, status) || other.status == status)&&(identical(other.source, source) || other.source == source)&&(identical(other.daysUntilSowOpens, daysUntilSowOpens) || other.daysUntilSowOpens == daysUntilSowOpens)&&(identical(other.daysUntilSowCloses, daysUntilSowCloses) || other.daysUntilSowCloses == daysUntilSowCloses)&&(identical(other.daysUntilHarvestStart, daysUntilHarvestStart) || other.daysUntilHarvestStart == daysUntilHarvestStart));
}


@override
int get hashCode => Object.hash(runtimeType,status,source,daysUntilSowOpens,daysUntilSowCloses,daysUntilHarvestStart);

@override
String toString() {
  return 'CalendarBlock(status: $status, source: $source, daysUntilSowOpens: $daysUntilSowOpens, daysUntilSowCloses: $daysUntilSowCloses, daysUntilHarvestStart: $daysUntilHarvestStart)';
}


}

/// @nodoc
abstract mixin class _$CalendarBlockCopyWith<$Res> implements $CalendarBlockCopyWith<$Res> {
  factory _$CalendarBlockCopyWith(_CalendarBlock value, $Res Function(_CalendarBlock) _then) = __$CalendarBlockCopyWithImpl;
@override @useResult
$Res call({
 CalendarStatus status, CalendarWindow? source, int? daysUntilSowOpens, int? daysUntilSowCloses, int? daysUntilHarvestStart
});


@override $CalendarWindowCopyWith<$Res>? get source;

}
/// @nodoc
class __$CalendarBlockCopyWithImpl<$Res>
    implements _$CalendarBlockCopyWith<$Res> {
  __$CalendarBlockCopyWithImpl(this._self, this._then);

  final _CalendarBlock _self;
  final $Res Function(_CalendarBlock) _then;

/// Create a copy of CalendarBlock
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? source = freezed,Object? daysUntilSowOpens = freezed,Object? daysUntilSowCloses = freezed,Object? daysUntilHarvestStart = freezed,}) {
  return _then(_CalendarBlock(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CalendarStatus,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as CalendarWindow?,daysUntilSowOpens: freezed == daysUntilSowOpens ? _self.daysUntilSowOpens : daysUntilSowOpens // ignore: cast_nullable_to_non_nullable
as int?,daysUntilSowCloses: freezed == daysUntilSowCloses ? _self.daysUntilSowCloses : daysUntilSowCloses // ignore: cast_nullable_to_non_nullable
as int?,daysUntilHarvestStart: freezed == daysUntilHarvestStart ? _self.daysUntilHarvestStart : daysUntilHarvestStart // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of CalendarBlock
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CalendarWindowCopyWith<$Res>? get source {
    if (_self.source == null) {
    return null;
  }

  return $CalendarWindowCopyWith<$Res>(_self.source!, (value) {
    return _then(_self.copyWith(source: value));
  });
}
}

/// @nodoc
mixin _$YieldBenchmark {

 double? get provincialAverageTPerHa; double? get nationalAverageTPerHa; double? get provincialP90TPerHa; double? get targetYieldTPerHa;
/// Create a copy of YieldBenchmark
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$YieldBenchmarkCopyWith<YieldBenchmark> get copyWith => _$YieldBenchmarkCopyWithImpl<YieldBenchmark>(this as YieldBenchmark, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is YieldBenchmark&&(identical(other.provincialAverageTPerHa, provincialAverageTPerHa) || other.provincialAverageTPerHa == provincialAverageTPerHa)&&(identical(other.nationalAverageTPerHa, nationalAverageTPerHa) || other.nationalAverageTPerHa == nationalAverageTPerHa)&&(identical(other.provincialP90TPerHa, provincialP90TPerHa) || other.provincialP90TPerHa == provincialP90TPerHa)&&(identical(other.targetYieldTPerHa, targetYieldTPerHa) || other.targetYieldTPerHa == targetYieldTPerHa));
}


@override
int get hashCode => Object.hash(runtimeType,provincialAverageTPerHa,nationalAverageTPerHa,provincialP90TPerHa,targetYieldTPerHa);

@override
String toString() {
  return 'YieldBenchmark(provincialAverageTPerHa: $provincialAverageTPerHa, nationalAverageTPerHa: $nationalAverageTPerHa, provincialP90TPerHa: $provincialP90TPerHa, targetYieldTPerHa: $targetYieldTPerHa)';
}


}

/// @nodoc
abstract mixin class $YieldBenchmarkCopyWith<$Res>  {
  factory $YieldBenchmarkCopyWith(YieldBenchmark value, $Res Function(YieldBenchmark) _then) = _$YieldBenchmarkCopyWithImpl;
@useResult
$Res call({
 double? provincialAverageTPerHa, double? nationalAverageTPerHa, double? provincialP90TPerHa, double? targetYieldTPerHa
});




}
/// @nodoc
class _$YieldBenchmarkCopyWithImpl<$Res>
    implements $YieldBenchmarkCopyWith<$Res> {
  _$YieldBenchmarkCopyWithImpl(this._self, this._then);

  final YieldBenchmark _self;
  final $Res Function(YieldBenchmark) _then;

/// Create a copy of YieldBenchmark
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? provincialAverageTPerHa = freezed,Object? nationalAverageTPerHa = freezed,Object? provincialP90TPerHa = freezed,Object? targetYieldTPerHa = freezed,}) {
  return _then(_self.copyWith(
provincialAverageTPerHa: freezed == provincialAverageTPerHa ? _self.provincialAverageTPerHa : provincialAverageTPerHa // ignore: cast_nullable_to_non_nullable
as double?,nationalAverageTPerHa: freezed == nationalAverageTPerHa ? _self.nationalAverageTPerHa : nationalAverageTPerHa // ignore: cast_nullable_to_non_nullable
as double?,provincialP90TPerHa: freezed == provincialP90TPerHa ? _self.provincialP90TPerHa : provincialP90TPerHa // ignore: cast_nullable_to_non_nullable
as double?,targetYieldTPerHa: freezed == targetYieldTPerHa ? _self.targetYieldTPerHa : targetYieldTPerHa // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [YieldBenchmark].
extension YieldBenchmarkPatterns on YieldBenchmark {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _YieldBenchmark value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _YieldBenchmark() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _YieldBenchmark value)  $default,){
final _that = this;
switch (_that) {
case _YieldBenchmark():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _YieldBenchmark value)?  $default,){
final _that = this;
switch (_that) {
case _YieldBenchmark() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double? provincialAverageTPerHa,  double? nationalAverageTPerHa,  double? provincialP90TPerHa,  double? targetYieldTPerHa)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _YieldBenchmark() when $default != null:
return $default(_that.provincialAverageTPerHa,_that.nationalAverageTPerHa,_that.provincialP90TPerHa,_that.targetYieldTPerHa);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double? provincialAverageTPerHa,  double? nationalAverageTPerHa,  double? provincialP90TPerHa,  double? targetYieldTPerHa)  $default,) {final _that = this;
switch (_that) {
case _YieldBenchmark():
return $default(_that.provincialAverageTPerHa,_that.nationalAverageTPerHa,_that.provincialP90TPerHa,_that.targetYieldTPerHa);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double? provincialAverageTPerHa,  double? nationalAverageTPerHa,  double? provincialP90TPerHa,  double? targetYieldTPerHa)?  $default,) {final _that = this;
switch (_that) {
case _YieldBenchmark() when $default != null:
return $default(_that.provincialAverageTPerHa,_that.nationalAverageTPerHa,_that.provincialP90TPerHa,_that.targetYieldTPerHa);case _:
  return null;

}
}

}

/// @nodoc


class _YieldBenchmark implements YieldBenchmark {
  const _YieldBenchmark({this.provincialAverageTPerHa, this.nationalAverageTPerHa, this.provincialP90TPerHa, this.targetYieldTPerHa});
  

@override final  double? provincialAverageTPerHa;
@override final  double? nationalAverageTPerHa;
@override final  double? provincialP90TPerHa;
@override final  double? targetYieldTPerHa;

/// Create a copy of YieldBenchmark
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$YieldBenchmarkCopyWith<_YieldBenchmark> get copyWith => __$YieldBenchmarkCopyWithImpl<_YieldBenchmark>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _YieldBenchmark&&(identical(other.provincialAverageTPerHa, provincialAverageTPerHa) || other.provincialAverageTPerHa == provincialAverageTPerHa)&&(identical(other.nationalAverageTPerHa, nationalAverageTPerHa) || other.nationalAverageTPerHa == nationalAverageTPerHa)&&(identical(other.provincialP90TPerHa, provincialP90TPerHa) || other.provincialP90TPerHa == provincialP90TPerHa)&&(identical(other.targetYieldTPerHa, targetYieldTPerHa) || other.targetYieldTPerHa == targetYieldTPerHa));
}


@override
int get hashCode => Object.hash(runtimeType,provincialAverageTPerHa,nationalAverageTPerHa,provincialP90TPerHa,targetYieldTPerHa);

@override
String toString() {
  return 'YieldBenchmark(provincialAverageTPerHa: $provincialAverageTPerHa, nationalAverageTPerHa: $nationalAverageTPerHa, provincialP90TPerHa: $provincialP90TPerHa, targetYieldTPerHa: $targetYieldTPerHa)';
}


}

/// @nodoc
abstract mixin class _$YieldBenchmarkCopyWith<$Res> implements $YieldBenchmarkCopyWith<$Res> {
  factory _$YieldBenchmarkCopyWith(_YieldBenchmark value, $Res Function(_YieldBenchmark) _then) = __$YieldBenchmarkCopyWithImpl;
@override @useResult
$Res call({
 double? provincialAverageTPerHa, double? nationalAverageTPerHa, double? provincialP90TPerHa, double? targetYieldTPerHa
});




}
/// @nodoc
class __$YieldBenchmarkCopyWithImpl<$Res>
    implements _$YieldBenchmarkCopyWith<$Res> {
  __$YieldBenchmarkCopyWithImpl(this._self, this._then);

  final _YieldBenchmark _self;
  final $Res Function(_YieldBenchmark) _then;

/// Create a copy of YieldBenchmark
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? provincialAverageTPerHa = freezed,Object? nationalAverageTPerHa = freezed,Object? provincialP90TPerHa = freezed,Object? targetYieldTPerHa = freezed,}) {
  return _then(_YieldBenchmark(
provincialAverageTPerHa: freezed == provincialAverageTPerHa ? _self.provincialAverageTPerHa : provincialAverageTPerHa // ignore: cast_nullable_to_non_nullable
as double?,nationalAverageTPerHa: freezed == nationalAverageTPerHa ? _self.nationalAverageTPerHa : nationalAverageTPerHa // ignore: cast_nullable_to_non_nullable
as double?,provincialP90TPerHa: freezed == provincialP90TPerHa ? _self.provincialP90TPerHa : provincialP90TPerHa // ignore: cast_nullable_to_non_nullable
as double?,targetYieldTPerHa: freezed == targetYieldTPerHa ? _self.targetYieldTPerHa : targetYieldTPerHa // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

/// @nodoc
mixin _$RotationFeedback {

 int get previousCropId; int get candidateCropId; int get score; String get reasonKey; bool get fromHeuristic;
/// Create a copy of RotationFeedback
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RotationFeedbackCopyWith<RotationFeedback> get copyWith => _$RotationFeedbackCopyWithImpl<RotationFeedback>(this as RotationFeedback, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RotationFeedback&&(identical(other.previousCropId, previousCropId) || other.previousCropId == previousCropId)&&(identical(other.candidateCropId, candidateCropId) || other.candidateCropId == candidateCropId)&&(identical(other.score, score) || other.score == score)&&(identical(other.reasonKey, reasonKey) || other.reasonKey == reasonKey)&&(identical(other.fromHeuristic, fromHeuristic) || other.fromHeuristic == fromHeuristic));
}


@override
int get hashCode => Object.hash(runtimeType,previousCropId,candidateCropId,score,reasonKey,fromHeuristic);

@override
String toString() {
  return 'RotationFeedback(previousCropId: $previousCropId, candidateCropId: $candidateCropId, score: $score, reasonKey: $reasonKey, fromHeuristic: $fromHeuristic)';
}


}

/// @nodoc
abstract mixin class $RotationFeedbackCopyWith<$Res>  {
  factory $RotationFeedbackCopyWith(RotationFeedback value, $Res Function(RotationFeedback) _then) = _$RotationFeedbackCopyWithImpl;
@useResult
$Res call({
 int previousCropId, int candidateCropId, int score, String reasonKey, bool fromHeuristic
});




}
/// @nodoc
class _$RotationFeedbackCopyWithImpl<$Res>
    implements $RotationFeedbackCopyWith<$Res> {
  _$RotationFeedbackCopyWithImpl(this._self, this._then);

  final RotationFeedback _self;
  final $Res Function(RotationFeedback) _then;

/// Create a copy of RotationFeedback
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? previousCropId = null,Object? candidateCropId = null,Object? score = null,Object? reasonKey = null,Object? fromHeuristic = null,}) {
  return _then(_self.copyWith(
previousCropId: null == previousCropId ? _self.previousCropId : previousCropId // ignore: cast_nullable_to_non_nullable
as int,candidateCropId: null == candidateCropId ? _self.candidateCropId : candidateCropId // ignore: cast_nullable_to_non_nullable
as int,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as int,reasonKey: null == reasonKey ? _self.reasonKey : reasonKey // ignore: cast_nullable_to_non_nullable
as String,fromHeuristic: null == fromHeuristic ? _self.fromHeuristic : fromHeuristic // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [RotationFeedback].
extension RotationFeedbackPatterns on RotationFeedback {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RotationFeedback value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RotationFeedback() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RotationFeedback value)  $default,){
final _that = this;
switch (_that) {
case _RotationFeedback():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RotationFeedback value)?  $default,){
final _that = this;
switch (_that) {
case _RotationFeedback() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int previousCropId,  int candidateCropId,  int score,  String reasonKey,  bool fromHeuristic)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RotationFeedback() when $default != null:
return $default(_that.previousCropId,_that.candidateCropId,_that.score,_that.reasonKey,_that.fromHeuristic);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int previousCropId,  int candidateCropId,  int score,  String reasonKey,  bool fromHeuristic)  $default,) {final _that = this;
switch (_that) {
case _RotationFeedback():
return $default(_that.previousCropId,_that.candidateCropId,_that.score,_that.reasonKey,_that.fromHeuristic);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int previousCropId,  int candidateCropId,  int score,  String reasonKey,  bool fromHeuristic)?  $default,) {final _that = this;
switch (_that) {
case _RotationFeedback() when $default != null:
return $default(_that.previousCropId,_that.candidateCropId,_that.score,_that.reasonKey,_that.fromHeuristic);case _:
  return null;

}
}

}

/// @nodoc


class _RotationFeedback implements RotationFeedback {
  const _RotationFeedback({required this.previousCropId, required this.candidateCropId, required this.score, required this.reasonKey, required this.fromHeuristic});
  

@override final  int previousCropId;
@override final  int candidateCropId;
@override final  int score;
@override final  String reasonKey;
@override final  bool fromHeuristic;

/// Create a copy of RotationFeedback
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RotationFeedbackCopyWith<_RotationFeedback> get copyWith => __$RotationFeedbackCopyWithImpl<_RotationFeedback>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RotationFeedback&&(identical(other.previousCropId, previousCropId) || other.previousCropId == previousCropId)&&(identical(other.candidateCropId, candidateCropId) || other.candidateCropId == candidateCropId)&&(identical(other.score, score) || other.score == score)&&(identical(other.reasonKey, reasonKey) || other.reasonKey == reasonKey)&&(identical(other.fromHeuristic, fromHeuristic) || other.fromHeuristic == fromHeuristic));
}


@override
int get hashCode => Object.hash(runtimeType,previousCropId,candidateCropId,score,reasonKey,fromHeuristic);

@override
String toString() {
  return 'RotationFeedback(previousCropId: $previousCropId, candidateCropId: $candidateCropId, score: $score, reasonKey: $reasonKey, fromHeuristic: $fromHeuristic)';
}


}

/// @nodoc
abstract mixin class _$RotationFeedbackCopyWith<$Res> implements $RotationFeedbackCopyWith<$Res> {
  factory _$RotationFeedbackCopyWith(_RotationFeedback value, $Res Function(_RotationFeedback) _then) = __$RotationFeedbackCopyWithImpl;
@override @useResult
$Res call({
 int previousCropId, int candidateCropId, int score, String reasonKey, bool fromHeuristic
});




}
/// @nodoc
class __$RotationFeedbackCopyWithImpl<$Res>
    implements _$RotationFeedbackCopyWith<$Res> {
  __$RotationFeedbackCopyWithImpl(this._self, this._then);

  final _RotationFeedback _self;
  final $Res Function(_RotationFeedback) _then;

/// Create a copy of RotationFeedback
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? previousCropId = null,Object? candidateCropId = null,Object? score = null,Object? reasonKey = null,Object? fromHeuristic = null,}) {
  return _then(_RotationFeedback(
previousCropId: null == previousCropId ? _self.previousCropId : previousCropId // ignore: cast_nullable_to_non_nullable
as int,candidateCropId: null == candidateCropId ? _self.candidateCropId : candidateCropId // ignore: cast_nullable_to_non_nullable
as int,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as int,reasonKey: null == reasonKey ? _self.reasonKey : reasonKey // ignore: cast_nullable_to_non_nullable
as String,fromHeuristic: null == fromHeuristic ? _self.fromHeuristic : fromHeuristic // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$SuitabilityRanking {

 int get cropId; SuitabilityTier get tier; double get provincialShare; double? get provincialYieldTPerHa; double? get nationalYieldTPerHa;
/// Create a copy of SuitabilityRanking
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SuitabilityRankingCopyWith<SuitabilityRanking> get copyWith => _$SuitabilityRankingCopyWithImpl<SuitabilityRanking>(this as SuitabilityRanking, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SuitabilityRanking&&(identical(other.cropId, cropId) || other.cropId == cropId)&&(identical(other.tier, tier) || other.tier == tier)&&(identical(other.provincialShare, provincialShare) || other.provincialShare == provincialShare)&&(identical(other.provincialYieldTPerHa, provincialYieldTPerHa) || other.provincialYieldTPerHa == provincialYieldTPerHa)&&(identical(other.nationalYieldTPerHa, nationalYieldTPerHa) || other.nationalYieldTPerHa == nationalYieldTPerHa));
}


@override
int get hashCode => Object.hash(runtimeType,cropId,tier,provincialShare,provincialYieldTPerHa,nationalYieldTPerHa);

@override
String toString() {
  return 'SuitabilityRanking(cropId: $cropId, tier: $tier, provincialShare: $provincialShare, provincialYieldTPerHa: $provincialYieldTPerHa, nationalYieldTPerHa: $nationalYieldTPerHa)';
}


}

/// @nodoc
abstract mixin class $SuitabilityRankingCopyWith<$Res>  {
  factory $SuitabilityRankingCopyWith(SuitabilityRanking value, $Res Function(SuitabilityRanking) _then) = _$SuitabilityRankingCopyWithImpl;
@useResult
$Res call({
 int cropId, SuitabilityTier tier, double provincialShare, double? provincialYieldTPerHa, double? nationalYieldTPerHa
});




}
/// @nodoc
class _$SuitabilityRankingCopyWithImpl<$Res>
    implements $SuitabilityRankingCopyWith<$Res> {
  _$SuitabilityRankingCopyWithImpl(this._self, this._then);

  final SuitabilityRanking _self;
  final $Res Function(SuitabilityRanking) _then;

/// Create a copy of SuitabilityRanking
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? cropId = null,Object? tier = null,Object? provincialShare = null,Object? provincialYieldTPerHa = freezed,Object? nationalYieldTPerHa = freezed,}) {
  return _then(_self.copyWith(
cropId: null == cropId ? _self.cropId : cropId // ignore: cast_nullable_to_non_nullable
as int,tier: null == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as SuitabilityTier,provincialShare: null == provincialShare ? _self.provincialShare : provincialShare // ignore: cast_nullable_to_non_nullable
as double,provincialYieldTPerHa: freezed == provincialYieldTPerHa ? _self.provincialYieldTPerHa : provincialYieldTPerHa // ignore: cast_nullable_to_non_nullable
as double?,nationalYieldTPerHa: freezed == nationalYieldTPerHa ? _self.nationalYieldTPerHa : nationalYieldTPerHa // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [SuitabilityRanking].
extension SuitabilityRankingPatterns on SuitabilityRanking {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SuitabilityRanking value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SuitabilityRanking() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SuitabilityRanking value)  $default,){
final _that = this;
switch (_that) {
case _SuitabilityRanking():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SuitabilityRanking value)?  $default,){
final _that = this;
switch (_that) {
case _SuitabilityRanking() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int cropId,  SuitabilityTier tier,  double provincialShare,  double? provincialYieldTPerHa,  double? nationalYieldTPerHa)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SuitabilityRanking() when $default != null:
return $default(_that.cropId,_that.tier,_that.provincialShare,_that.provincialYieldTPerHa,_that.nationalYieldTPerHa);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int cropId,  SuitabilityTier tier,  double provincialShare,  double? provincialYieldTPerHa,  double? nationalYieldTPerHa)  $default,) {final _that = this;
switch (_that) {
case _SuitabilityRanking():
return $default(_that.cropId,_that.tier,_that.provincialShare,_that.provincialYieldTPerHa,_that.nationalYieldTPerHa);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int cropId,  SuitabilityTier tier,  double provincialShare,  double? provincialYieldTPerHa,  double? nationalYieldTPerHa)?  $default,) {final _that = this;
switch (_that) {
case _SuitabilityRanking() when $default != null:
return $default(_that.cropId,_that.tier,_that.provincialShare,_that.provincialYieldTPerHa,_that.nationalYieldTPerHa);case _:
  return null;

}
}

}

/// @nodoc


class _SuitabilityRanking implements SuitabilityRanking {
  const _SuitabilityRanking({required this.cropId, required this.tier, required this.provincialShare, this.provincialYieldTPerHa, this.nationalYieldTPerHa});
  

@override final  int cropId;
@override final  SuitabilityTier tier;
@override final  double provincialShare;
@override final  double? provincialYieldTPerHa;
@override final  double? nationalYieldTPerHa;

/// Create a copy of SuitabilityRanking
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SuitabilityRankingCopyWith<_SuitabilityRanking> get copyWith => __$SuitabilityRankingCopyWithImpl<_SuitabilityRanking>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SuitabilityRanking&&(identical(other.cropId, cropId) || other.cropId == cropId)&&(identical(other.tier, tier) || other.tier == tier)&&(identical(other.provincialShare, provincialShare) || other.provincialShare == provincialShare)&&(identical(other.provincialYieldTPerHa, provincialYieldTPerHa) || other.provincialYieldTPerHa == provincialYieldTPerHa)&&(identical(other.nationalYieldTPerHa, nationalYieldTPerHa) || other.nationalYieldTPerHa == nationalYieldTPerHa));
}


@override
int get hashCode => Object.hash(runtimeType,cropId,tier,provincialShare,provincialYieldTPerHa,nationalYieldTPerHa);

@override
String toString() {
  return 'SuitabilityRanking(cropId: $cropId, tier: $tier, provincialShare: $provincialShare, provincialYieldTPerHa: $provincialYieldTPerHa, nationalYieldTPerHa: $nationalYieldTPerHa)';
}


}

/// @nodoc
abstract mixin class _$SuitabilityRankingCopyWith<$Res> implements $SuitabilityRankingCopyWith<$Res> {
  factory _$SuitabilityRankingCopyWith(_SuitabilityRanking value, $Res Function(_SuitabilityRanking) _then) = __$SuitabilityRankingCopyWithImpl;
@override @useResult
$Res call({
 int cropId, SuitabilityTier tier, double provincialShare, double? provincialYieldTPerHa, double? nationalYieldTPerHa
});




}
/// @nodoc
class __$SuitabilityRankingCopyWithImpl<$Res>
    implements _$SuitabilityRankingCopyWith<$Res> {
  __$SuitabilityRankingCopyWithImpl(this._self, this._then);

  final _SuitabilityRanking _self;
  final $Res Function(_SuitabilityRanking) _then;

/// Create a copy of SuitabilityRanking
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? cropId = null,Object? tier = null,Object? provincialShare = null,Object? provincialYieldTPerHa = freezed,Object? nationalYieldTPerHa = freezed,}) {
  return _then(_SuitabilityRanking(
cropId: null == cropId ? _self.cropId : cropId // ignore: cast_nullable_to_non_nullable
as int,tier: null == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as SuitabilityTier,provincialShare: null == provincialShare ? _self.provincialShare : provincialShare // ignore: cast_nullable_to_non_nullable
as double,provincialYieldTPerHa: freezed == provincialYieldTPerHa ? _self.provincialYieldTPerHa : provincialYieldTPerHa // ignore: cast_nullable_to_non_nullable
as double?,nationalYieldTPerHa: freezed == nationalYieldTPerHa ? _self.nationalYieldTPerHa : nationalYieldTPerHa // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

/// @nodoc
mixin _$FertilizerMarket {

 bool get ureaAvailable; bool get dapAvailable; String get sourceYearSolarHijri;
/// Create a copy of FertilizerMarket
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FertilizerMarketCopyWith<FertilizerMarket> get copyWith => _$FertilizerMarketCopyWithImpl<FertilizerMarket>(this as FertilizerMarket, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FertilizerMarket&&(identical(other.ureaAvailable, ureaAvailable) || other.ureaAvailable == ureaAvailable)&&(identical(other.dapAvailable, dapAvailable) || other.dapAvailable == dapAvailable)&&(identical(other.sourceYearSolarHijri, sourceYearSolarHijri) || other.sourceYearSolarHijri == sourceYearSolarHijri));
}


@override
int get hashCode => Object.hash(runtimeType,ureaAvailable,dapAvailable,sourceYearSolarHijri);

@override
String toString() {
  return 'FertilizerMarket(ureaAvailable: $ureaAvailable, dapAvailable: $dapAvailable, sourceYearSolarHijri: $sourceYearSolarHijri)';
}


}

/// @nodoc
abstract mixin class $FertilizerMarketCopyWith<$Res>  {
  factory $FertilizerMarketCopyWith(FertilizerMarket value, $Res Function(FertilizerMarket) _then) = _$FertilizerMarketCopyWithImpl;
@useResult
$Res call({
 bool ureaAvailable, bool dapAvailable, String sourceYearSolarHijri
});




}
/// @nodoc
class _$FertilizerMarketCopyWithImpl<$Res>
    implements $FertilizerMarketCopyWith<$Res> {
  _$FertilizerMarketCopyWithImpl(this._self, this._then);

  final FertilizerMarket _self;
  final $Res Function(FertilizerMarket) _then;

/// Create a copy of FertilizerMarket
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ureaAvailable = null,Object? dapAvailable = null,Object? sourceYearSolarHijri = null,}) {
  return _then(_self.copyWith(
ureaAvailable: null == ureaAvailable ? _self.ureaAvailable : ureaAvailable // ignore: cast_nullable_to_non_nullable
as bool,dapAvailable: null == dapAvailable ? _self.dapAvailable : dapAvailable // ignore: cast_nullable_to_non_nullable
as bool,sourceYearSolarHijri: null == sourceYearSolarHijri ? _self.sourceYearSolarHijri : sourceYearSolarHijri // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [FertilizerMarket].
extension FertilizerMarketPatterns on FertilizerMarket {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FertilizerMarket value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FertilizerMarket() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FertilizerMarket value)  $default,){
final _that = this;
switch (_that) {
case _FertilizerMarket():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FertilizerMarket value)?  $default,){
final _that = this;
switch (_that) {
case _FertilizerMarket() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool ureaAvailable,  bool dapAvailable,  String sourceYearSolarHijri)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FertilizerMarket() when $default != null:
return $default(_that.ureaAvailable,_that.dapAvailable,_that.sourceYearSolarHijri);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool ureaAvailable,  bool dapAvailable,  String sourceYearSolarHijri)  $default,) {final _that = this;
switch (_that) {
case _FertilizerMarket():
return $default(_that.ureaAvailable,_that.dapAvailable,_that.sourceYearSolarHijri);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool ureaAvailable,  bool dapAvailable,  String sourceYearSolarHijri)?  $default,) {final _that = this;
switch (_that) {
case _FertilizerMarket() when $default != null:
return $default(_that.ureaAvailable,_that.dapAvailable,_that.sourceYearSolarHijri);case _:
  return null;

}
}

}

/// @nodoc


class _FertilizerMarket implements FertilizerMarket {
  const _FertilizerMarket({required this.ureaAvailable, required this.dapAvailable, required this.sourceYearSolarHijri});
  

@override final  bool ureaAvailable;
@override final  bool dapAvailable;
@override final  String sourceYearSolarHijri;

/// Create a copy of FertilizerMarket
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FertilizerMarketCopyWith<_FertilizerMarket> get copyWith => __$FertilizerMarketCopyWithImpl<_FertilizerMarket>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FertilizerMarket&&(identical(other.ureaAvailable, ureaAvailable) || other.ureaAvailable == ureaAvailable)&&(identical(other.dapAvailable, dapAvailable) || other.dapAvailable == dapAvailable)&&(identical(other.sourceYearSolarHijri, sourceYearSolarHijri) || other.sourceYearSolarHijri == sourceYearSolarHijri));
}


@override
int get hashCode => Object.hash(runtimeType,ureaAvailable,dapAvailable,sourceYearSolarHijri);

@override
String toString() {
  return 'FertilizerMarket(ureaAvailable: $ureaAvailable, dapAvailable: $dapAvailable, sourceYearSolarHijri: $sourceYearSolarHijri)';
}


}

/// @nodoc
abstract mixin class _$FertilizerMarketCopyWith<$Res> implements $FertilizerMarketCopyWith<$Res> {
  factory _$FertilizerMarketCopyWith(_FertilizerMarket value, $Res Function(_FertilizerMarket) _then) = __$FertilizerMarketCopyWithImpl;
@override @useResult
$Res call({
 bool ureaAvailable, bool dapAvailable, String sourceYearSolarHijri
});




}
/// @nodoc
class __$FertilizerMarketCopyWithImpl<$Res>
    implements _$FertilizerMarketCopyWith<$Res> {
  __$FertilizerMarketCopyWithImpl(this._self, this._then);

  final _FertilizerMarket _self;
  final $Res Function(_FertilizerMarket) _then;

/// Create a copy of FertilizerMarket
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ureaAvailable = null,Object? dapAvailable = null,Object? sourceYearSolarHijri = null,}) {
  return _then(_FertilizerMarket(
ureaAvailable: null == ureaAvailable ? _self.ureaAvailable : ureaAvailable // ignore: cast_nullable_to_non_nullable
as bool,dapAvailable: null == dapAvailable ? _self.dapAvailable : dapAvailable // ignore: cast_nullable_to_non_nullable
as bool,sourceYearSolarHijri: null == sourceYearSolarHijri ? _self.sourceYearSolarHijri : sourceYearSolarHijri // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$Recommendation {

 String get id; DateTime get generatedAt; RecommendationInputs get inputs; int get planVersion; FertilizerBlock? get fertilizer; SeedBlock? get seed; CalendarBlock? get calendar; YieldBenchmark? get benchmark; RotationFeedback? get rotation; FertilizerMarket? get market; List<RecommendationWarning> get warnings; List<Citation> get citations;
/// Create a copy of Recommendation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecommendationCopyWith<Recommendation> get copyWith => _$RecommendationCopyWithImpl<Recommendation>(this as Recommendation, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Recommendation&&(identical(other.id, id) || other.id == id)&&(identical(other.generatedAt, generatedAt) || other.generatedAt == generatedAt)&&(identical(other.inputs, inputs) || other.inputs == inputs)&&(identical(other.planVersion, planVersion) || other.planVersion == planVersion)&&(identical(other.fertilizer, fertilizer) || other.fertilizer == fertilizer)&&(identical(other.seed, seed) || other.seed == seed)&&(identical(other.calendar, calendar) || other.calendar == calendar)&&(identical(other.benchmark, benchmark) || other.benchmark == benchmark)&&(identical(other.rotation, rotation) || other.rotation == rotation)&&(identical(other.market, market) || other.market == market)&&const DeepCollectionEquality().equals(other.warnings, warnings)&&const DeepCollectionEquality().equals(other.citations, citations));
}


@override
int get hashCode => Object.hash(runtimeType,id,generatedAt,inputs,planVersion,fertilizer,seed,calendar,benchmark,rotation,market,const DeepCollectionEquality().hash(warnings),const DeepCollectionEquality().hash(citations));

@override
String toString() {
  return 'Recommendation(id: $id, generatedAt: $generatedAt, inputs: $inputs, planVersion: $planVersion, fertilizer: $fertilizer, seed: $seed, calendar: $calendar, benchmark: $benchmark, rotation: $rotation, market: $market, warnings: $warnings, citations: $citations)';
}


}

/// @nodoc
abstract mixin class $RecommendationCopyWith<$Res>  {
  factory $RecommendationCopyWith(Recommendation value, $Res Function(Recommendation) _then) = _$RecommendationCopyWithImpl;
@useResult
$Res call({
 String id, DateTime generatedAt, RecommendationInputs inputs, int planVersion, FertilizerBlock? fertilizer, SeedBlock? seed, CalendarBlock? calendar, YieldBenchmark? benchmark, RotationFeedback? rotation, FertilizerMarket? market, List<RecommendationWarning> warnings, List<Citation> citations
});


$RecommendationInputsCopyWith<$Res> get inputs;$FertilizerBlockCopyWith<$Res>? get fertilizer;$SeedBlockCopyWith<$Res>? get seed;$CalendarBlockCopyWith<$Res>? get calendar;$YieldBenchmarkCopyWith<$Res>? get benchmark;$RotationFeedbackCopyWith<$Res>? get rotation;$FertilizerMarketCopyWith<$Res>? get market;

}
/// @nodoc
class _$RecommendationCopyWithImpl<$Res>
    implements $RecommendationCopyWith<$Res> {
  _$RecommendationCopyWithImpl(this._self, this._then);

  final Recommendation _self;
  final $Res Function(Recommendation) _then;

/// Create a copy of Recommendation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? generatedAt = null,Object? inputs = null,Object? planVersion = null,Object? fertilizer = freezed,Object? seed = freezed,Object? calendar = freezed,Object? benchmark = freezed,Object? rotation = freezed,Object? market = freezed,Object? warnings = null,Object? citations = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,generatedAt: null == generatedAt ? _self.generatedAt : generatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,inputs: null == inputs ? _self.inputs : inputs // ignore: cast_nullable_to_non_nullable
as RecommendationInputs,planVersion: null == planVersion ? _self.planVersion : planVersion // ignore: cast_nullable_to_non_nullable
as int,fertilizer: freezed == fertilizer ? _self.fertilizer : fertilizer // ignore: cast_nullable_to_non_nullable
as FertilizerBlock?,seed: freezed == seed ? _self.seed : seed // ignore: cast_nullable_to_non_nullable
as SeedBlock?,calendar: freezed == calendar ? _self.calendar : calendar // ignore: cast_nullable_to_non_nullable
as CalendarBlock?,benchmark: freezed == benchmark ? _self.benchmark : benchmark // ignore: cast_nullable_to_non_nullable
as YieldBenchmark?,rotation: freezed == rotation ? _self.rotation : rotation // ignore: cast_nullable_to_non_nullable
as RotationFeedback?,market: freezed == market ? _self.market : market // ignore: cast_nullable_to_non_nullable
as FertilizerMarket?,warnings: null == warnings ? _self.warnings : warnings // ignore: cast_nullable_to_non_nullable
as List<RecommendationWarning>,citations: null == citations ? _self.citations : citations // ignore: cast_nullable_to_non_nullable
as List<Citation>,
  ));
}
/// Create a copy of Recommendation
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RecommendationInputsCopyWith<$Res> get inputs {
  
  return $RecommendationInputsCopyWith<$Res>(_self.inputs, (value) {
    return _then(_self.copyWith(inputs: value));
  });
}/// Create a copy of Recommendation
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FertilizerBlockCopyWith<$Res>? get fertilizer {
    if (_self.fertilizer == null) {
    return null;
  }

  return $FertilizerBlockCopyWith<$Res>(_self.fertilizer!, (value) {
    return _then(_self.copyWith(fertilizer: value));
  });
}/// Create a copy of Recommendation
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SeedBlockCopyWith<$Res>? get seed {
    if (_self.seed == null) {
    return null;
  }

  return $SeedBlockCopyWith<$Res>(_self.seed!, (value) {
    return _then(_self.copyWith(seed: value));
  });
}/// Create a copy of Recommendation
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CalendarBlockCopyWith<$Res>? get calendar {
    if (_self.calendar == null) {
    return null;
  }

  return $CalendarBlockCopyWith<$Res>(_self.calendar!, (value) {
    return _then(_self.copyWith(calendar: value));
  });
}/// Create a copy of Recommendation
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$YieldBenchmarkCopyWith<$Res>? get benchmark {
    if (_self.benchmark == null) {
    return null;
  }

  return $YieldBenchmarkCopyWith<$Res>(_self.benchmark!, (value) {
    return _then(_self.copyWith(benchmark: value));
  });
}/// Create a copy of Recommendation
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RotationFeedbackCopyWith<$Res>? get rotation {
    if (_self.rotation == null) {
    return null;
  }

  return $RotationFeedbackCopyWith<$Res>(_self.rotation!, (value) {
    return _then(_self.copyWith(rotation: value));
  });
}/// Create a copy of Recommendation
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FertilizerMarketCopyWith<$Res>? get market {
    if (_self.market == null) {
    return null;
  }

  return $FertilizerMarketCopyWith<$Res>(_self.market!, (value) {
    return _then(_self.copyWith(market: value));
  });
}
}


/// Adds pattern-matching-related methods to [Recommendation].
extension RecommendationPatterns on Recommendation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Recommendation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Recommendation() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Recommendation value)  $default,){
final _that = this;
switch (_that) {
case _Recommendation():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Recommendation value)?  $default,){
final _that = this;
switch (_that) {
case _Recommendation() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  DateTime generatedAt,  RecommendationInputs inputs,  int planVersion,  FertilizerBlock? fertilizer,  SeedBlock? seed,  CalendarBlock? calendar,  YieldBenchmark? benchmark,  RotationFeedback? rotation,  FertilizerMarket? market,  List<RecommendationWarning> warnings,  List<Citation> citations)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Recommendation() when $default != null:
return $default(_that.id,_that.generatedAt,_that.inputs,_that.planVersion,_that.fertilizer,_that.seed,_that.calendar,_that.benchmark,_that.rotation,_that.market,_that.warnings,_that.citations);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  DateTime generatedAt,  RecommendationInputs inputs,  int planVersion,  FertilizerBlock? fertilizer,  SeedBlock? seed,  CalendarBlock? calendar,  YieldBenchmark? benchmark,  RotationFeedback? rotation,  FertilizerMarket? market,  List<RecommendationWarning> warnings,  List<Citation> citations)  $default,) {final _that = this;
switch (_that) {
case _Recommendation():
return $default(_that.id,_that.generatedAt,_that.inputs,_that.planVersion,_that.fertilizer,_that.seed,_that.calendar,_that.benchmark,_that.rotation,_that.market,_that.warnings,_that.citations);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  DateTime generatedAt,  RecommendationInputs inputs,  int planVersion,  FertilizerBlock? fertilizer,  SeedBlock? seed,  CalendarBlock? calendar,  YieldBenchmark? benchmark,  RotationFeedback? rotation,  FertilizerMarket? market,  List<RecommendationWarning> warnings,  List<Citation> citations)?  $default,) {final _that = this;
switch (_that) {
case _Recommendation() when $default != null:
return $default(_that.id,_that.generatedAt,_that.inputs,_that.planVersion,_that.fertilizer,_that.seed,_that.calendar,_that.benchmark,_that.rotation,_that.market,_that.warnings,_that.citations);case _:
  return null;

}
}

}

/// @nodoc


class _Recommendation implements Recommendation {
  const _Recommendation({required this.id, required this.generatedAt, required this.inputs, required this.planVersion, this.fertilizer, this.seed, this.calendar, this.benchmark, this.rotation, this.market, final  List<RecommendationWarning> warnings = const <RecommendationWarning>[], final  List<Citation> citations = const <Citation>[]}): _warnings = warnings,_citations = citations;
  

@override final  String id;
@override final  DateTime generatedAt;
@override final  RecommendationInputs inputs;
@override final  int planVersion;
@override final  FertilizerBlock? fertilizer;
@override final  SeedBlock? seed;
@override final  CalendarBlock? calendar;
@override final  YieldBenchmark? benchmark;
@override final  RotationFeedback? rotation;
@override final  FertilizerMarket? market;
 final  List<RecommendationWarning> _warnings;
@override@JsonKey() List<RecommendationWarning> get warnings {
  if (_warnings is EqualUnmodifiableListView) return _warnings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_warnings);
}

 final  List<Citation> _citations;
@override@JsonKey() List<Citation> get citations {
  if (_citations is EqualUnmodifiableListView) return _citations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_citations);
}


/// Create a copy of Recommendation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecommendationCopyWith<_Recommendation> get copyWith => __$RecommendationCopyWithImpl<_Recommendation>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Recommendation&&(identical(other.id, id) || other.id == id)&&(identical(other.generatedAt, generatedAt) || other.generatedAt == generatedAt)&&(identical(other.inputs, inputs) || other.inputs == inputs)&&(identical(other.planVersion, planVersion) || other.planVersion == planVersion)&&(identical(other.fertilizer, fertilizer) || other.fertilizer == fertilizer)&&(identical(other.seed, seed) || other.seed == seed)&&(identical(other.calendar, calendar) || other.calendar == calendar)&&(identical(other.benchmark, benchmark) || other.benchmark == benchmark)&&(identical(other.rotation, rotation) || other.rotation == rotation)&&(identical(other.market, market) || other.market == market)&&const DeepCollectionEquality().equals(other._warnings, _warnings)&&const DeepCollectionEquality().equals(other._citations, _citations));
}


@override
int get hashCode => Object.hash(runtimeType,id,generatedAt,inputs,planVersion,fertilizer,seed,calendar,benchmark,rotation,market,const DeepCollectionEquality().hash(_warnings),const DeepCollectionEquality().hash(_citations));

@override
String toString() {
  return 'Recommendation(id: $id, generatedAt: $generatedAt, inputs: $inputs, planVersion: $planVersion, fertilizer: $fertilizer, seed: $seed, calendar: $calendar, benchmark: $benchmark, rotation: $rotation, market: $market, warnings: $warnings, citations: $citations)';
}


}

/// @nodoc
abstract mixin class _$RecommendationCopyWith<$Res> implements $RecommendationCopyWith<$Res> {
  factory _$RecommendationCopyWith(_Recommendation value, $Res Function(_Recommendation) _then) = __$RecommendationCopyWithImpl;
@override @useResult
$Res call({
 String id, DateTime generatedAt, RecommendationInputs inputs, int planVersion, FertilizerBlock? fertilizer, SeedBlock? seed, CalendarBlock? calendar, YieldBenchmark? benchmark, RotationFeedback? rotation, FertilizerMarket? market, List<RecommendationWarning> warnings, List<Citation> citations
});


@override $RecommendationInputsCopyWith<$Res> get inputs;@override $FertilizerBlockCopyWith<$Res>? get fertilizer;@override $SeedBlockCopyWith<$Res>? get seed;@override $CalendarBlockCopyWith<$Res>? get calendar;@override $YieldBenchmarkCopyWith<$Res>? get benchmark;@override $RotationFeedbackCopyWith<$Res>? get rotation;@override $FertilizerMarketCopyWith<$Res>? get market;

}
/// @nodoc
class __$RecommendationCopyWithImpl<$Res>
    implements _$RecommendationCopyWith<$Res> {
  __$RecommendationCopyWithImpl(this._self, this._then);

  final _Recommendation _self;
  final $Res Function(_Recommendation) _then;

/// Create a copy of Recommendation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? generatedAt = null,Object? inputs = null,Object? planVersion = null,Object? fertilizer = freezed,Object? seed = freezed,Object? calendar = freezed,Object? benchmark = freezed,Object? rotation = freezed,Object? market = freezed,Object? warnings = null,Object? citations = null,}) {
  return _then(_Recommendation(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,generatedAt: null == generatedAt ? _self.generatedAt : generatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,inputs: null == inputs ? _self.inputs : inputs // ignore: cast_nullable_to_non_nullable
as RecommendationInputs,planVersion: null == planVersion ? _self.planVersion : planVersion // ignore: cast_nullable_to_non_nullable
as int,fertilizer: freezed == fertilizer ? _self.fertilizer : fertilizer // ignore: cast_nullable_to_non_nullable
as FertilizerBlock?,seed: freezed == seed ? _self.seed : seed // ignore: cast_nullable_to_non_nullable
as SeedBlock?,calendar: freezed == calendar ? _self.calendar : calendar // ignore: cast_nullable_to_non_nullable
as CalendarBlock?,benchmark: freezed == benchmark ? _self.benchmark : benchmark // ignore: cast_nullable_to_non_nullable
as YieldBenchmark?,rotation: freezed == rotation ? _self.rotation : rotation // ignore: cast_nullable_to_non_nullable
as RotationFeedback?,market: freezed == market ? _self.market : market // ignore: cast_nullable_to_non_nullable
as FertilizerMarket?,warnings: null == warnings ? _self._warnings : warnings // ignore: cast_nullable_to_non_nullable
as List<RecommendationWarning>,citations: null == citations ? _self._citations : citations // ignore: cast_nullable_to_non_nullable
as List<Citation>,
  ));
}

/// Create a copy of Recommendation
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RecommendationInputsCopyWith<$Res> get inputs {
  
  return $RecommendationInputsCopyWith<$Res>(_self.inputs, (value) {
    return _then(_self.copyWith(inputs: value));
  });
}/// Create a copy of Recommendation
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FertilizerBlockCopyWith<$Res>? get fertilizer {
    if (_self.fertilizer == null) {
    return null;
  }

  return $FertilizerBlockCopyWith<$Res>(_self.fertilizer!, (value) {
    return _then(_self.copyWith(fertilizer: value));
  });
}/// Create a copy of Recommendation
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SeedBlockCopyWith<$Res>? get seed {
    if (_self.seed == null) {
    return null;
  }

  return $SeedBlockCopyWith<$Res>(_self.seed!, (value) {
    return _then(_self.copyWith(seed: value));
  });
}/// Create a copy of Recommendation
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CalendarBlockCopyWith<$Res>? get calendar {
    if (_self.calendar == null) {
    return null;
  }

  return $CalendarBlockCopyWith<$Res>(_self.calendar!, (value) {
    return _then(_self.copyWith(calendar: value));
  });
}/// Create a copy of Recommendation
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$YieldBenchmarkCopyWith<$Res>? get benchmark {
    if (_self.benchmark == null) {
    return null;
  }

  return $YieldBenchmarkCopyWith<$Res>(_self.benchmark!, (value) {
    return _then(_self.copyWith(benchmark: value));
  });
}/// Create a copy of Recommendation
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RotationFeedbackCopyWith<$Res>? get rotation {
    if (_self.rotation == null) {
    return null;
  }

  return $RotationFeedbackCopyWith<$Res>(_self.rotation!, (value) {
    return _then(_self.copyWith(rotation: value));
  });
}/// Create a copy of Recommendation
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FertilizerMarketCopyWith<$Res>? get market {
    if (_self.market == null) {
    return null;
  }

  return $FertilizerMarketCopyWith<$Res>(_self.market!, (value) {
    return _then(_self.copyWith(market: value));
  });
}
}

// dart format on
