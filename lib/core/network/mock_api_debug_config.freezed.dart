// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mock_api_debug_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MockApiDebugSettings {

 bool get failNextLoadOnce; bool get failNextSaveOnce; bool get emptyNextLoadOnce; bool get useFiveSecondLoadDelay;
/// Create a copy of MockApiDebugSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MockApiDebugSettingsCopyWith<MockApiDebugSettings> get copyWith => _$MockApiDebugSettingsCopyWithImpl<MockApiDebugSettings>(this as MockApiDebugSettings, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MockApiDebugSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MockApiDebugSettings&&(identical(other.failNextLoadOnce, _this.failNextLoadOnce) || other.failNextLoadOnce == _this.failNextLoadOnce)&&(identical(other.failNextSaveOnce, _this.failNextSaveOnce) || other.failNextSaveOnce == _this.failNextSaveOnce)&&(identical(other.emptyNextLoadOnce, _this.emptyNextLoadOnce) || other.emptyNextLoadOnce == _this.emptyNextLoadOnce)&&(identical(other.useFiveSecondLoadDelay, _this.useFiveSecondLoadDelay) || other.useFiveSecondLoadDelay == _this.useFiveSecondLoadDelay));
}


@override
int get hashCode {
  final _this = this as MockApiDebugSettings;
  return Object.hash(runtimeType,_this.failNextLoadOnce,_this.failNextSaveOnce,_this.emptyNextLoadOnce,_this.useFiveSecondLoadDelay);
}

@override
String toString() {
  final _this = this as MockApiDebugSettings;
  return 'MockApiDebugSettings(failNextLoadOnce: ${_this.failNextLoadOnce}, failNextSaveOnce: ${_this.failNextSaveOnce}, emptyNextLoadOnce: ${_this.emptyNextLoadOnce}, useFiveSecondLoadDelay: ${_this.useFiveSecondLoadDelay})';
}


}

/// @nodoc
abstract mixin class $MockApiDebugSettingsCopyWith<$Res>  {
  factory $MockApiDebugSettingsCopyWith(MockApiDebugSettings value, $Res Function(MockApiDebugSettings) _then) = _$MockApiDebugSettingsCopyWithImpl;
@useResult
$Res call({
 bool failNextLoadOnce, bool failNextSaveOnce, bool emptyNextLoadOnce, bool useFiveSecondLoadDelay
});




}
/// @nodoc
class _$MockApiDebugSettingsCopyWithImpl<$Res>
    implements $MockApiDebugSettingsCopyWith<$Res> {
  _$MockApiDebugSettingsCopyWithImpl(this._self, this._then);

  final MockApiDebugSettings _self;
  final $Res Function(MockApiDebugSettings) _then;

/// Create a copy of MockApiDebugSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? failNextLoadOnce = null,Object? failNextSaveOnce = null,Object? emptyNextLoadOnce = null,Object? useFiveSecondLoadDelay = null,}) {
  return _then(MockApiDebugSettings(
failNextLoadOnce: null == failNextLoadOnce ? _self.failNextLoadOnce : failNextLoadOnce // ignore: cast_nullable_to_non_nullable
as bool,failNextSaveOnce: null == failNextSaveOnce ? _self.failNextSaveOnce : failNextSaveOnce // ignore: cast_nullable_to_non_nullable
as bool,emptyNextLoadOnce: null == emptyNextLoadOnce ? _self.emptyNextLoadOnce : emptyNextLoadOnce // ignore: cast_nullable_to_non_nullable
as bool,useFiveSecondLoadDelay: null == useFiveSecondLoadDelay ? _self.useFiveSecondLoadDelay : useFiveSecondLoadDelay // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [MockApiDebugSettings].
extension MockApiDebugSettingsPatterns on MockApiDebugSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MockApiDebugSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MockApiDebugSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MockApiDebugSettings value)  $default,){
final _that = this;
switch (_that) {
case _MockApiDebugSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MockApiDebugSettings value)?  $default,){
final _that = this;
switch (_that) {
case _MockApiDebugSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool failNextLoadOnce,  bool failNextSaveOnce,  bool emptyNextLoadOnce,  bool useFiveSecondLoadDelay)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MockApiDebugSettings() when $default != null:
return $default(_that.failNextLoadOnce,_that.failNextSaveOnce,_that.emptyNextLoadOnce,_that.useFiveSecondLoadDelay);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool failNextLoadOnce,  bool failNextSaveOnce,  bool emptyNextLoadOnce,  bool useFiveSecondLoadDelay)  $default,) {final _that = this;
switch (_that) {
case _MockApiDebugSettings():
return $default(_that.failNextLoadOnce,_that.failNextSaveOnce,_that.emptyNextLoadOnce,_that.useFiveSecondLoadDelay);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool failNextLoadOnce,  bool failNextSaveOnce,  bool emptyNextLoadOnce,  bool useFiveSecondLoadDelay)?  $default,) {final _that = this;
switch (_that) {
case _MockApiDebugSettings() when $default != null:
return $default(_that.failNextLoadOnce,_that.failNextSaveOnce,_that.emptyNextLoadOnce,_that.useFiveSecondLoadDelay);case _:
  return null;

}
}

}

/// @nodoc


class _MockApiDebugSettings extends MockApiDebugSettings {
  const _MockApiDebugSettings({this.failNextLoadOnce = false, this.failNextSaveOnce = false, this.emptyNextLoadOnce = false, this.useFiveSecondLoadDelay = true}): super._();
  

@override@JsonKey() final  bool failNextLoadOnce;
@override@JsonKey() final  bool failNextSaveOnce;
@override@JsonKey() final  bool emptyNextLoadOnce;
@override@JsonKey() final  bool useFiveSecondLoadDelay;

/// Create a copy of MockApiDebugSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MockApiDebugSettingsCopyWith<_MockApiDebugSettings> get copyWith => __$MockApiDebugSettingsCopyWithImpl<_MockApiDebugSettings>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MockApiDebugSettings&&(identical(other.failNextLoadOnce, failNextLoadOnce) || other.failNextLoadOnce == failNextLoadOnce)&&(identical(other.failNextSaveOnce, failNextSaveOnce) || other.failNextSaveOnce == failNextSaveOnce)&&(identical(other.emptyNextLoadOnce, emptyNextLoadOnce) || other.emptyNextLoadOnce == emptyNextLoadOnce)&&(identical(other.useFiveSecondLoadDelay, useFiveSecondLoadDelay) || other.useFiveSecondLoadDelay == useFiveSecondLoadDelay));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failNextLoadOnce,failNextSaveOnce,emptyNextLoadOnce,useFiveSecondLoadDelay);
}

@override
String toString() {
    return 'MockApiDebugSettings(failNextLoadOnce: $failNextLoadOnce, failNextSaveOnce: $failNextSaveOnce, emptyNextLoadOnce: $emptyNextLoadOnce, useFiveSecondLoadDelay: $useFiveSecondLoadDelay)';
}


}

/// @nodoc
abstract mixin class _$MockApiDebugSettingsCopyWith<$Res> implements $MockApiDebugSettingsCopyWith<$Res> {
  factory _$MockApiDebugSettingsCopyWith(_MockApiDebugSettings value, $Res Function(_MockApiDebugSettings) _then) = __$MockApiDebugSettingsCopyWithImpl;
@override @useResult
$Res call({
 bool failNextLoadOnce, bool failNextSaveOnce, bool emptyNextLoadOnce, bool useFiveSecondLoadDelay
});




}
/// @nodoc
class __$MockApiDebugSettingsCopyWithImpl<$Res>
    implements _$MockApiDebugSettingsCopyWith<$Res> {
  __$MockApiDebugSettingsCopyWithImpl(this._self, this._then);

  final _MockApiDebugSettings _self;
  final $Res Function(_MockApiDebugSettings) _then;

/// Create a copy of MockApiDebugSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? failNextLoadOnce = null,Object? failNextSaveOnce = null,Object? emptyNextLoadOnce = null,Object? useFiveSecondLoadDelay = null,}) {
  return _then(_MockApiDebugSettings(
failNextLoadOnce: null == failNextLoadOnce ? _self.failNextLoadOnce : failNextLoadOnce // ignore: cast_nullable_to_non_nullable
as bool,failNextSaveOnce: null == failNextSaveOnce ? _self.failNextSaveOnce : failNextSaveOnce // ignore: cast_nullable_to_non_nullable
as bool,emptyNextLoadOnce: null == emptyNextLoadOnce ? _self.emptyNextLoadOnce : emptyNextLoadOnce // ignore: cast_nullable_to_non_nullable
as bool,useFiveSecondLoadDelay: null == useFiveSecondLoadDelay ? _self.useFiveSecondLoadDelay : useFiveSecondLoadDelay // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
