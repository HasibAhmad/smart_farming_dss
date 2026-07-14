// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'calendar_window.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CalendarPoint {

 int get week; int get month;
/// Create a copy of CalendarPoint
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CalendarPointCopyWith<CalendarPoint> get copyWith => _$CalendarPointCopyWithImpl<CalendarPoint>(this as CalendarPoint, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CalendarPoint&&(identical(other.week, week) || other.week == week)&&(identical(other.month, month) || other.month == month));
}


@override
int get hashCode => Object.hash(runtimeType,week,month);

@override
String toString() {
  return 'CalendarPoint(week: $week, month: $month)';
}


}

/// @nodoc
abstract mixin class $CalendarPointCopyWith<$Res>  {
  factory $CalendarPointCopyWith(CalendarPoint value, $Res Function(CalendarPoint) _then) = _$CalendarPointCopyWithImpl;
@useResult
$Res call({
 int week, int month
});




}
/// @nodoc
class _$CalendarPointCopyWithImpl<$Res>
    implements $CalendarPointCopyWith<$Res> {
  _$CalendarPointCopyWithImpl(this._self, this._then);

  final CalendarPoint _self;
  final $Res Function(CalendarPoint) _then;

/// Create a copy of CalendarPoint
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? week = null,Object? month = null,}) {
  return _then(_self.copyWith(
week: null == week ? _self.week : week // ignore: cast_nullable_to_non_nullable
as int,month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CalendarPoint].
extension CalendarPointPatterns on CalendarPoint {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CalendarPoint value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CalendarPoint() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CalendarPoint value)  $default,){
final _that = this;
switch (_that) {
case _CalendarPoint():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CalendarPoint value)?  $default,){
final _that = this;
switch (_that) {
case _CalendarPoint() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int week,  int month)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CalendarPoint() when $default != null:
return $default(_that.week,_that.month);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int week,  int month)  $default,) {final _that = this;
switch (_that) {
case _CalendarPoint():
return $default(_that.week,_that.month);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int week,  int month)?  $default,) {final _that = this;
switch (_that) {
case _CalendarPoint() when $default != null:
return $default(_that.week,_that.month);case _:
  return null;

}
}

}

/// @nodoc


class _CalendarPoint implements CalendarPoint {
  const _CalendarPoint({required this.week, required this.month});
  

@override final  int week;
@override final  int month;

/// Create a copy of CalendarPoint
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CalendarPointCopyWith<_CalendarPoint> get copyWith => __$CalendarPointCopyWithImpl<_CalendarPoint>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CalendarPoint&&(identical(other.week, week) || other.week == week)&&(identical(other.month, month) || other.month == month));
}


@override
int get hashCode => Object.hash(runtimeType,week,month);

@override
String toString() {
  return 'CalendarPoint(week: $week, month: $month)';
}


}

/// @nodoc
abstract mixin class _$CalendarPointCopyWith<$Res> implements $CalendarPointCopyWith<$Res> {
  factory _$CalendarPointCopyWith(_CalendarPoint value, $Res Function(_CalendarPoint) _then) = __$CalendarPointCopyWithImpl;
@override @useResult
$Res call({
 int week, int month
});




}
/// @nodoc
class __$CalendarPointCopyWithImpl<$Res>
    implements _$CalendarPointCopyWith<$Res> {
  __$CalendarPointCopyWithImpl(this._self, this._then);

  final _CalendarPoint _self;
  final $Res Function(_CalendarPoint) _then;

/// Create a copy of CalendarPoint
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? week = null,Object? month = null,}) {
  return _then(_CalendarPoint(
week: null == week ? _self.week : week // ignore: cast_nullable_to_non_nullable
as int,month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$CalendarWindow {

 int get id; int get cropId; bool get hasCompleteData; String get citationKey; CalendarPoint? get sowStart; CalendarPoint? get sowEnd; CalendarPoint? get harvestStart; CalendarPoint? get harvestEnd;
/// Create a copy of CalendarWindow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CalendarWindowCopyWith<CalendarWindow> get copyWith => _$CalendarWindowCopyWithImpl<CalendarWindow>(this as CalendarWindow, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CalendarWindow&&(identical(other.id, id) || other.id == id)&&(identical(other.cropId, cropId) || other.cropId == cropId)&&(identical(other.hasCompleteData, hasCompleteData) || other.hasCompleteData == hasCompleteData)&&(identical(other.citationKey, citationKey) || other.citationKey == citationKey)&&(identical(other.sowStart, sowStart) || other.sowStart == sowStart)&&(identical(other.sowEnd, sowEnd) || other.sowEnd == sowEnd)&&(identical(other.harvestStart, harvestStart) || other.harvestStart == harvestStart)&&(identical(other.harvestEnd, harvestEnd) || other.harvestEnd == harvestEnd));
}


@override
int get hashCode => Object.hash(runtimeType,id,cropId,hasCompleteData,citationKey,sowStart,sowEnd,harvestStart,harvestEnd);

@override
String toString() {
  return 'CalendarWindow(id: $id, cropId: $cropId, hasCompleteData: $hasCompleteData, citationKey: $citationKey, sowStart: $sowStart, sowEnd: $sowEnd, harvestStart: $harvestStart, harvestEnd: $harvestEnd)';
}


}

/// @nodoc
abstract mixin class $CalendarWindowCopyWith<$Res>  {
  factory $CalendarWindowCopyWith(CalendarWindow value, $Res Function(CalendarWindow) _then) = _$CalendarWindowCopyWithImpl;
@useResult
$Res call({
 int id, int cropId, bool hasCompleteData, String citationKey, CalendarPoint? sowStart, CalendarPoint? sowEnd, CalendarPoint? harvestStart, CalendarPoint? harvestEnd
});


$CalendarPointCopyWith<$Res>? get sowStart;$CalendarPointCopyWith<$Res>? get sowEnd;$CalendarPointCopyWith<$Res>? get harvestStart;$CalendarPointCopyWith<$Res>? get harvestEnd;

}
/// @nodoc
class _$CalendarWindowCopyWithImpl<$Res>
    implements $CalendarWindowCopyWith<$Res> {
  _$CalendarWindowCopyWithImpl(this._self, this._then);

  final CalendarWindow _self;
  final $Res Function(CalendarWindow) _then;

/// Create a copy of CalendarWindow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? cropId = null,Object? hasCompleteData = null,Object? citationKey = null,Object? sowStart = freezed,Object? sowEnd = freezed,Object? harvestStart = freezed,Object? harvestEnd = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,cropId: null == cropId ? _self.cropId : cropId // ignore: cast_nullable_to_non_nullable
as int,hasCompleteData: null == hasCompleteData ? _self.hasCompleteData : hasCompleteData // ignore: cast_nullable_to_non_nullable
as bool,citationKey: null == citationKey ? _self.citationKey : citationKey // ignore: cast_nullable_to_non_nullable
as String,sowStart: freezed == sowStart ? _self.sowStart : sowStart // ignore: cast_nullable_to_non_nullable
as CalendarPoint?,sowEnd: freezed == sowEnd ? _self.sowEnd : sowEnd // ignore: cast_nullable_to_non_nullable
as CalendarPoint?,harvestStart: freezed == harvestStart ? _self.harvestStart : harvestStart // ignore: cast_nullable_to_non_nullable
as CalendarPoint?,harvestEnd: freezed == harvestEnd ? _self.harvestEnd : harvestEnd // ignore: cast_nullable_to_non_nullable
as CalendarPoint?,
  ));
}
/// Create a copy of CalendarWindow
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CalendarPointCopyWith<$Res>? get sowStart {
    if (_self.sowStart == null) {
    return null;
  }

  return $CalendarPointCopyWith<$Res>(_self.sowStart!, (value) {
    return _then(_self.copyWith(sowStart: value));
  });
}/// Create a copy of CalendarWindow
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CalendarPointCopyWith<$Res>? get sowEnd {
    if (_self.sowEnd == null) {
    return null;
  }

  return $CalendarPointCopyWith<$Res>(_self.sowEnd!, (value) {
    return _then(_self.copyWith(sowEnd: value));
  });
}/// Create a copy of CalendarWindow
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CalendarPointCopyWith<$Res>? get harvestStart {
    if (_self.harvestStart == null) {
    return null;
  }

  return $CalendarPointCopyWith<$Res>(_self.harvestStart!, (value) {
    return _then(_self.copyWith(harvestStart: value));
  });
}/// Create a copy of CalendarWindow
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CalendarPointCopyWith<$Res>? get harvestEnd {
    if (_self.harvestEnd == null) {
    return null;
  }

  return $CalendarPointCopyWith<$Res>(_self.harvestEnd!, (value) {
    return _then(_self.copyWith(harvestEnd: value));
  });
}
}


/// Adds pattern-matching-related methods to [CalendarWindow].
extension CalendarWindowPatterns on CalendarWindow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CalendarWindow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CalendarWindow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CalendarWindow value)  $default,){
final _that = this;
switch (_that) {
case _CalendarWindow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CalendarWindow value)?  $default,){
final _that = this;
switch (_that) {
case _CalendarWindow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int cropId,  bool hasCompleteData,  String citationKey,  CalendarPoint? sowStart,  CalendarPoint? sowEnd,  CalendarPoint? harvestStart,  CalendarPoint? harvestEnd)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CalendarWindow() when $default != null:
return $default(_that.id,_that.cropId,_that.hasCompleteData,_that.citationKey,_that.sowStart,_that.sowEnd,_that.harvestStart,_that.harvestEnd);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int cropId,  bool hasCompleteData,  String citationKey,  CalendarPoint? sowStart,  CalendarPoint? sowEnd,  CalendarPoint? harvestStart,  CalendarPoint? harvestEnd)  $default,) {final _that = this;
switch (_that) {
case _CalendarWindow():
return $default(_that.id,_that.cropId,_that.hasCompleteData,_that.citationKey,_that.sowStart,_that.sowEnd,_that.harvestStart,_that.harvestEnd);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int cropId,  bool hasCompleteData,  String citationKey,  CalendarPoint? sowStart,  CalendarPoint? sowEnd,  CalendarPoint? harvestStart,  CalendarPoint? harvestEnd)?  $default,) {final _that = this;
switch (_that) {
case _CalendarWindow() when $default != null:
return $default(_that.id,_that.cropId,_that.hasCompleteData,_that.citationKey,_that.sowStart,_that.sowEnd,_that.harvestStart,_that.harvestEnd);case _:
  return null;

}
}

}

/// @nodoc


class _CalendarWindow implements CalendarWindow {
  const _CalendarWindow({required this.id, required this.cropId, required this.hasCompleteData, required this.citationKey, this.sowStart, this.sowEnd, this.harvestStart, this.harvestEnd});
  

@override final  int id;
@override final  int cropId;
@override final  bool hasCompleteData;
@override final  String citationKey;
@override final  CalendarPoint? sowStart;
@override final  CalendarPoint? sowEnd;
@override final  CalendarPoint? harvestStart;
@override final  CalendarPoint? harvestEnd;

/// Create a copy of CalendarWindow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CalendarWindowCopyWith<_CalendarWindow> get copyWith => __$CalendarWindowCopyWithImpl<_CalendarWindow>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CalendarWindow&&(identical(other.id, id) || other.id == id)&&(identical(other.cropId, cropId) || other.cropId == cropId)&&(identical(other.hasCompleteData, hasCompleteData) || other.hasCompleteData == hasCompleteData)&&(identical(other.citationKey, citationKey) || other.citationKey == citationKey)&&(identical(other.sowStart, sowStart) || other.sowStart == sowStart)&&(identical(other.sowEnd, sowEnd) || other.sowEnd == sowEnd)&&(identical(other.harvestStart, harvestStart) || other.harvestStart == harvestStart)&&(identical(other.harvestEnd, harvestEnd) || other.harvestEnd == harvestEnd));
}


@override
int get hashCode => Object.hash(runtimeType,id,cropId,hasCompleteData,citationKey,sowStart,sowEnd,harvestStart,harvestEnd);

@override
String toString() {
  return 'CalendarWindow(id: $id, cropId: $cropId, hasCompleteData: $hasCompleteData, citationKey: $citationKey, sowStart: $sowStart, sowEnd: $sowEnd, harvestStart: $harvestStart, harvestEnd: $harvestEnd)';
}


}

/// @nodoc
abstract mixin class _$CalendarWindowCopyWith<$Res> implements $CalendarWindowCopyWith<$Res> {
  factory _$CalendarWindowCopyWith(_CalendarWindow value, $Res Function(_CalendarWindow) _then) = __$CalendarWindowCopyWithImpl;
@override @useResult
$Res call({
 int id, int cropId, bool hasCompleteData, String citationKey, CalendarPoint? sowStart, CalendarPoint? sowEnd, CalendarPoint? harvestStart, CalendarPoint? harvestEnd
});


@override $CalendarPointCopyWith<$Res>? get sowStart;@override $CalendarPointCopyWith<$Res>? get sowEnd;@override $CalendarPointCopyWith<$Res>? get harvestStart;@override $CalendarPointCopyWith<$Res>? get harvestEnd;

}
/// @nodoc
class __$CalendarWindowCopyWithImpl<$Res>
    implements _$CalendarWindowCopyWith<$Res> {
  __$CalendarWindowCopyWithImpl(this._self, this._then);

  final _CalendarWindow _self;
  final $Res Function(_CalendarWindow) _then;

/// Create a copy of CalendarWindow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? cropId = null,Object? hasCompleteData = null,Object? citationKey = null,Object? sowStart = freezed,Object? sowEnd = freezed,Object? harvestStart = freezed,Object? harvestEnd = freezed,}) {
  return _then(_CalendarWindow(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,cropId: null == cropId ? _self.cropId : cropId // ignore: cast_nullable_to_non_nullable
as int,hasCompleteData: null == hasCompleteData ? _self.hasCompleteData : hasCompleteData // ignore: cast_nullable_to_non_nullable
as bool,citationKey: null == citationKey ? _self.citationKey : citationKey // ignore: cast_nullable_to_non_nullable
as String,sowStart: freezed == sowStart ? _self.sowStart : sowStart // ignore: cast_nullable_to_non_nullable
as CalendarPoint?,sowEnd: freezed == sowEnd ? _self.sowEnd : sowEnd // ignore: cast_nullable_to_non_nullable
as CalendarPoint?,harvestStart: freezed == harvestStart ? _self.harvestStart : harvestStart // ignore: cast_nullable_to_non_nullable
as CalendarPoint?,harvestEnd: freezed == harvestEnd ? _self.harvestEnd : harvestEnd // ignore: cast_nullable_to_non_nullable
as CalendarPoint?,
  ));
}

/// Create a copy of CalendarWindow
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CalendarPointCopyWith<$Res>? get sowStart {
    if (_self.sowStart == null) {
    return null;
  }

  return $CalendarPointCopyWith<$Res>(_self.sowStart!, (value) {
    return _then(_self.copyWith(sowStart: value));
  });
}/// Create a copy of CalendarWindow
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CalendarPointCopyWith<$Res>? get sowEnd {
    if (_self.sowEnd == null) {
    return null;
  }

  return $CalendarPointCopyWith<$Res>(_self.sowEnd!, (value) {
    return _then(_self.copyWith(sowEnd: value));
  });
}/// Create a copy of CalendarWindow
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CalendarPointCopyWith<$Res>? get harvestStart {
    if (_self.harvestStart == null) {
    return null;
  }

  return $CalendarPointCopyWith<$Res>(_self.harvestStart!, (value) {
    return _then(_self.copyWith(harvestStart: value));
  });
}/// Create a copy of CalendarWindow
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CalendarPointCopyWith<$Res>? get harvestEnd {
    if (_self.harvestEnd == null) {
    return null;
  }

  return $CalendarPointCopyWith<$Res>(_self.harvestEnd!, (value) {
    return _then(_self.copyWith(harvestEnd: value));
  });
}
}

// dart format on
