// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'recommendation_warning.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RecommendationWarning {

 String get code; String get messageKey; WarningSeverity get severity; List<String> get args;
/// Create a copy of RecommendationWarning
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecommendationWarningCopyWith<RecommendationWarning> get copyWith => _$RecommendationWarningCopyWithImpl<RecommendationWarning>(this as RecommendationWarning, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecommendationWarning&&(identical(other.code, code) || other.code == code)&&(identical(other.messageKey, messageKey) || other.messageKey == messageKey)&&(identical(other.severity, severity) || other.severity == severity)&&const DeepCollectionEquality().equals(other.args, args));
}


@override
int get hashCode => Object.hash(runtimeType,code,messageKey,severity,const DeepCollectionEquality().hash(args));

@override
String toString() {
  return 'RecommendationWarning(code: $code, messageKey: $messageKey, severity: $severity, args: $args)';
}


}

/// @nodoc
abstract mixin class $RecommendationWarningCopyWith<$Res>  {
  factory $RecommendationWarningCopyWith(RecommendationWarning value, $Res Function(RecommendationWarning) _then) = _$RecommendationWarningCopyWithImpl;
@useResult
$Res call({
 String code, String messageKey, WarningSeverity severity, List<String> args
});




}
/// @nodoc
class _$RecommendationWarningCopyWithImpl<$Res>
    implements $RecommendationWarningCopyWith<$Res> {
  _$RecommendationWarningCopyWithImpl(this._self, this._then);

  final RecommendationWarning _self;
  final $Res Function(RecommendationWarning) _then;

/// Create a copy of RecommendationWarning
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = null,Object? messageKey = null,Object? severity = null,Object? args = null,}) {
  return _then(_self.copyWith(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,messageKey: null == messageKey ? _self.messageKey : messageKey // ignore: cast_nullable_to_non_nullable
as String,severity: null == severity ? _self.severity : severity // ignore: cast_nullable_to_non_nullable
as WarningSeverity,args: null == args ? _self.args : args // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [RecommendationWarning].
extension RecommendationWarningPatterns on RecommendationWarning {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecommendationWarning value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecommendationWarning() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecommendationWarning value)  $default,){
final _that = this;
switch (_that) {
case _RecommendationWarning():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecommendationWarning value)?  $default,){
final _that = this;
switch (_that) {
case _RecommendationWarning() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String code,  String messageKey,  WarningSeverity severity,  List<String> args)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecommendationWarning() when $default != null:
return $default(_that.code,_that.messageKey,_that.severity,_that.args);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String code,  String messageKey,  WarningSeverity severity,  List<String> args)  $default,) {final _that = this;
switch (_that) {
case _RecommendationWarning():
return $default(_that.code,_that.messageKey,_that.severity,_that.args);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String code,  String messageKey,  WarningSeverity severity,  List<String> args)?  $default,) {final _that = this;
switch (_that) {
case _RecommendationWarning() when $default != null:
return $default(_that.code,_that.messageKey,_that.severity,_that.args);case _:
  return null;

}
}

}

/// @nodoc


class _RecommendationWarning implements RecommendationWarning {
  const _RecommendationWarning({required this.code, required this.messageKey, required this.severity, final  List<String> args = const <String>[]}): _args = args;
  

@override final  String code;
@override final  String messageKey;
@override final  WarningSeverity severity;
 final  List<String> _args;
@override@JsonKey() List<String> get args {
  if (_args is EqualUnmodifiableListView) return _args;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_args);
}


/// Create a copy of RecommendationWarning
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecommendationWarningCopyWith<_RecommendationWarning> get copyWith => __$RecommendationWarningCopyWithImpl<_RecommendationWarning>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecommendationWarning&&(identical(other.code, code) || other.code == code)&&(identical(other.messageKey, messageKey) || other.messageKey == messageKey)&&(identical(other.severity, severity) || other.severity == severity)&&const DeepCollectionEquality().equals(other._args, _args));
}


@override
int get hashCode => Object.hash(runtimeType,code,messageKey,severity,const DeepCollectionEquality().hash(_args));

@override
String toString() {
  return 'RecommendationWarning(code: $code, messageKey: $messageKey, severity: $severity, args: $args)';
}


}

/// @nodoc
abstract mixin class _$RecommendationWarningCopyWith<$Res> implements $RecommendationWarningCopyWith<$Res> {
  factory _$RecommendationWarningCopyWith(_RecommendationWarning value, $Res Function(_RecommendationWarning) _then) = __$RecommendationWarningCopyWithImpl;
@override @useResult
$Res call({
 String code, String messageKey, WarningSeverity severity, List<String> args
});




}
/// @nodoc
class __$RecommendationWarningCopyWithImpl<$Res>
    implements _$RecommendationWarningCopyWith<$Res> {
  __$RecommendationWarningCopyWithImpl(this._self, this._then);

  final _RecommendationWarning _self;
  final $Res Function(_RecommendationWarning) _then;

/// Create a copy of RecommendationWarning
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = null,Object? messageKey = null,Object? severity = null,Object? args = null,}) {
  return _then(_RecommendationWarning(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,messageKey: null == messageKey ? _self.messageKey : messageKey // ignore: cast_nullable_to_non_nullable
as String,severity: null == severity ? _self.severity : severity // ignore: cast_nullable_to_non_nullable
as WarningSeverity,args: null == args ? _self._args : args // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
