// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'rotation_rule.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RotationRule {

 int get predecessorCropId; int get successorCropId; int get score; String get reasonKey; String get citationKey; bool get requiresExpertReview;
/// Create a copy of RotationRule
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RotationRuleCopyWith<RotationRule> get copyWith => _$RotationRuleCopyWithImpl<RotationRule>(this as RotationRule, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RotationRule&&(identical(other.predecessorCropId, predecessorCropId) || other.predecessorCropId == predecessorCropId)&&(identical(other.successorCropId, successorCropId) || other.successorCropId == successorCropId)&&(identical(other.score, score) || other.score == score)&&(identical(other.reasonKey, reasonKey) || other.reasonKey == reasonKey)&&(identical(other.citationKey, citationKey) || other.citationKey == citationKey)&&(identical(other.requiresExpertReview, requiresExpertReview) || other.requiresExpertReview == requiresExpertReview));
}


@override
int get hashCode => Object.hash(runtimeType,predecessorCropId,successorCropId,score,reasonKey,citationKey,requiresExpertReview);

@override
String toString() {
  return 'RotationRule(predecessorCropId: $predecessorCropId, successorCropId: $successorCropId, score: $score, reasonKey: $reasonKey, citationKey: $citationKey, requiresExpertReview: $requiresExpertReview)';
}


}

/// @nodoc
abstract mixin class $RotationRuleCopyWith<$Res>  {
  factory $RotationRuleCopyWith(RotationRule value, $Res Function(RotationRule) _then) = _$RotationRuleCopyWithImpl;
@useResult
$Res call({
 int predecessorCropId, int successorCropId, int score, String reasonKey, String citationKey, bool requiresExpertReview
});




}
/// @nodoc
class _$RotationRuleCopyWithImpl<$Res>
    implements $RotationRuleCopyWith<$Res> {
  _$RotationRuleCopyWithImpl(this._self, this._then);

  final RotationRule _self;
  final $Res Function(RotationRule) _then;

/// Create a copy of RotationRule
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? predecessorCropId = null,Object? successorCropId = null,Object? score = null,Object? reasonKey = null,Object? citationKey = null,Object? requiresExpertReview = null,}) {
  return _then(_self.copyWith(
predecessorCropId: null == predecessorCropId ? _self.predecessorCropId : predecessorCropId // ignore: cast_nullable_to_non_nullable
as int,successorCropId: null == successorCropId ? _self.successorCropId : successorCropId // ignore: cast_nullable_to_non_nullable
as int,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as int,reasonKey: null == reasonKey ? _self.reasonKey : reasonKey // ignore: cast_nullable_to_non_nullable
as String,citationKey: null == citationKey ? _self.citationKey : citationKey // ignore: cast_nullable_to_non_nullable
as String,requiresExpertReview: null == requiresExpertReview ? _self.requiresExpertReview : requiresExpertReview // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [RotationRule].
extension RotationRulePatterns on RotationRule {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RotationRule value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RotationRule() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RotationRule value)  $default,){
final _that = this;
switch (_that) {
case _RotationRule():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RotationRule value)?  $default,){
final _that = this;
switch (_that) {
case _RotationRule() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int predecessorCropId,  int successorCropId,  int score,  String reasonKey,  String citationKey,  bool requiresExpertReview)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RotationRule() when $default != null:
return $default(_that.predecessorCropId,_that.successorCropId,_that.score,_that.reasonKey,_that.citationKey,_that.requiresExpertReview);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int predecessorCropId,  int successorCropId,  int score,  String reasonKey,  String citationKey,  bool requiresExpertReview)  $default,) {final _that = this;
switch (_that) {
case _RotationRule():
return $default(_that.predecessorCropId,_that.successorCropId,_that.score,_that.reasonKey,_that.citationKey,_that.requiresExpertReview);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int predecessorCropId,  int successorCropId,  int score,  String reasonKey,  String citationKey,  bool requiresExpertReview)?  $default,) {final _that = this;
switch (_that) {
case _RotationRule() when $default != null:
return $default(_that.predecessorCropId,_that.successorCropId,_that.score,_that.reasonKey,_that.citationKey,_that.requiresExpertReview);case _:
  return null;

}
}

}

/// @nodoc


class _RotationRule implements RotationRule {
  const _RotationRule({required this.predecessorCropId, required this.successorCropId, required this.score, required this.reasonKey, required this.citationKey, required this.requiresExpertReview});
  

@override final  int predecessorCropId;
@override final  int successorCropId;
@override final  int score;
@override final  String reasonKey;
@override final  String citationKey;
@override final  bool requiresExpertReview;

/// Create a copy of RotationRule
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RotationRuleCopyWith<_RotationRule> get copyWith => __$RotationRuleCopyWithImpl<_RotationRule>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RotationRule&&(identical(other.predecessorCropId, predecessorCropId) || other.predecessorCropId == predecessorCropId)&&(identical(other.successorCropId, successorCropId) || other.successorCropId == successorCropId)&&(identical(other.score, score) || other.score == score)&&(identical(other.reasonKey, reasonKey) || other.reasonKey == reasonKey)&&(identical(other.citationKey, citationKey) || other.citationKey == citationKey)&&(identical(other.requiresExpertReview, requiresExpertReview) || other.requiresExpertReview == requiresExpertReview));
}


@override
int get hashCode => Object.hash(runtimeType,predecessorCropId,successorCropId,score,reasonKey,citationKey,requiresExpertReview);

@override
String toString() {
  return 'RotationRule(predecessorCropId: $predecessorCropId, successorCropId: $successorCropId, score: $score, reasonKey: $reasonKey, citationKey: $citationKey, requiresExpertReview: $requiresExpertReview)';
}


}

/// @nodoc
abstract mixin class _$RotationRuleCopyWith<$Res> implements $RotationRuleCopyWith<$Res> {
  factory _$RotationRuleCopyWith(_RotationRule value, $Res Function(_RotationRule) _then) = __$RotationRuleCopyWithImpl;
@override @useResult
$Res call({
 int predecessorCropId, int successorCropId, int score, String reasonKey, String citationKey, bool requiresExpertReview
});




}
/// @nodoc
class __$RotationRuleCopyWithImpl<$Res>
    implements _$RotationRuleCopyWith<$Res> {
  __$RotationRuleCopyWithImpl(this._self, this._then);

  final _RotationRule _self;
  final $Res Function(_RotationRule) _then;

/// Create a copy of RotationRule
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? predecessorCropId = null,Object? successorCropId = null,Object? score = null,Object? reasonKey = null,Object? citationKey = null,Object? requiresExpertReview = null,}) {
  return _then(_RotationRule(
predecessorCropId: null == predecessorCropId ? _self.predecessorCropId : predecessorCropId // ignore: cast_nullable_to_non_nullable
as int,successorCropId: null == successorCropId ? _self.successorCropId : successorCropId // ignore: cast_nullable_to_non_nullable
as int,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as int,reasonKey: null == reasonKey ? _self.reasonKey : reasonKey // ignore: cast_nullable_to_non_nullable
as String,citationKey: null == citationKey ? _self.citationKey : citationKey // ignore: cast_nullable_to_non_nullable
as String,requiresExpertReview: null == requiresExpertReview ? _self.requiresExpertReview : requiresExpertReview // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
