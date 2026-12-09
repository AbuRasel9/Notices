// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notice_provider.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoticeFeedbackEvent {

 int get id; NoticeFeedbackType get type; String? get noticeId;
/// Create a copy of NoticeFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeFeedbackEventCopyWith<NoticeFeedbackEvent> get copyWith => _$NoticeFeedbackEventCopyWithImpl<NoticeFeedbackEvent>(this as NoticeFeedbackEvent, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NoticeFeedbackEvent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeFeedbackEvent&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.noticeId, _this.noticeId) || other.noticeId == _this.noticeId));
}


@override
int get hashCode {
  final _this = this as NoticeFeedbackEvent;
  return Object.hash(runtimeType,_this.id,_this.type,_this.noticeId);
}

@override
String toString() {
  final _this = this as NoticeFeedbackEvent;
  return 'NoticeFeedbackEvent(id: ${_this.id}, type: ${_this.type}, noticeId: ${_this.noticeId})';
}


}

/// @nodoc
abstract mixin class $NoticeFeedbackEventCopyWith<$Res>  {
  factory $NoticeFeedbackEventCopyWith(NoticeFeedbackEvent value, $Res Function(NoticeFeedbackEvent) _then) = _$NoticeFeedbackEventCopyWithImpl;
@useResult
$Res call({
 int id, NoticeFeedbackType type, String? noticeId
});




}
/// @nodoc
class _$NoticeFeedbackEventCopyWithImpl<$Res>
    implements $NoticeFeedbackEventCopyWith<$Res> {
  _$NoticeFeedbackEventCopyWithImpl(this._self, this._then);

  final NoticeFeedbackEvent _self;
  final $Res Function(NoticeFeedbackEvent) _then;

/// Create a copy of NoticeFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? noticeId = freezed,}) {
  return _then(NoticeFeedbackEvent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as NoticeFeedbackType,noticeId: freezed == noticeId ? _self.noticeId : noticeId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [NoticeFeedbackEvent].
extension NoticeFeedbackEventPatterns on NoticeFeedbackEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticeFeedbackEvent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticeFeedbackEvent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticeFeedbackEvent value)  $default,){
final _that = this;
switch (_that) {
case _NoticeFeedbackEvent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticeFeedbackEvent value)?  $default,){
final _that = this;
switch (_that) {
case _NoticeFeedbackEvent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  NoticeFeedbackType type,  String? noticeId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticeFeedbackEvent() when $default != null:
return $default(_that.id,_that.type,_that.noticeId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  NoticeFeedbackType type,  String? noticeId)  $default,) {final _that = this;
switch (_that) {
case _NoticeFeedbackEvent():
return $default(_that.id,_that.type,_that.noticeId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  NoticeFeedbackType type,  String? noticeId)?  $default,) {final _that = this;
switch (_that) {
case _NoticeFeedbackEvent() when $default != null:
return $default(_that.id,_that.type,_that.noticeId);case _:
  return null;

}
}

}

/// @nodoc


class _NoticeFeedbackEvent implements NoticeFeedbackEvent {
  const _NoticeFeedbackEvent({required this.id, required this.type, this.noticeId});
  

@override final  int id;
@override final  NoticeFeedbackType type;
@override final  String? noticeId;

/// Create a copy of NoticeFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticeFeedbackEventCopyWith<_NoticeFeedbackEvent> get copyWith => __$NoticeFeedbackEventCopyWithImpl<_NoticeFeedbackEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticeFeedbackEvent&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.noticeId, noticeId) || other.noticeId == noticeId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,type,noticeId);
}

@override
String toString() {
    return 'NoticeFeedbackEvent(id: $id, type: $type, noticeId: $noticeId)';
}


}

/// @nodoc
abstract mixin class _$NoticeFeedbackEventCopyWith<$Res> implements $NoticeFeedbackEventCopyWith<$Res> {
  factory _$NoticeFeedbackEventCopyWith(_NoticeFeedbackEvent value, $Res Function(_NoticeFeedbackEvent) _then) = __$NoticeFeedbackEventCopyWithImpl;
@override @useResult
$Res call({
 int id, NoticeFeedbackType type, String? noticeId
});




}
/// @nodoc
class __$NoticeFeedbackEventCopyWithImpl<$Res>
    implements _$NoticeFeedbackEventCopyWith<$Res> {
  __$NoticeFeedbackEventCopyWithImpl(this._self, this._then);

  final _NoticeFeedbackEvent _self;
  final $Res Function(_NoticeFeedbackEvent) _then;

/// Create a copy of NoticeFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? noticeId = freezed,}) {
  return _then(_NoticeFeedbackEvent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as NoticeFeedbackType,noticeId: freezed == noticeId ? _self.noticeId : noticeId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$NoticeBoardState {

 List<Notice> get notices; NoticeReadFilter get readFilter; NoticeCategory? get selectedCategory; String? get expandedNoticeId; Set<String> get pendingNoticeIds; bool get isMarkingAllRead; bool get isRefreshing; NoticeFeedbackEvent? get feedbackEvent;
/// Create a copy of NoticeBoardState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeBoardStateCopyWith<NoticeBoardState> get copyWith => _$NoticeBoardStateCopyWithImpl<NoticeBoardState>(this as NoticeBoardState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NoticeBoardState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeBoardState&&const DeepCollectionEquality().equals(other.notices, _this.notices)&&(identical(other.readFilter, _this.readFilter) || other.readFilter == _this.readFilter)&&(identical(other.selectedCategory, _this.selectedCategory) || other.selectedCategory == _this.selectedCategory)&&(identical(other.expandedNoticeId, _this.expandedNoticeId) || other.expandedNoticeId == _this.expandedNoticeId)&&const DeepCollectionEquality().equals(other.pendingNoticeIds, _this.pendingNoticeIds)&&(identical(other.isMarkingAllRead, _this.isMarkingAllRead) || other.isMarkingAllRead == _this.isMarkingAllRead)&&(identical(other.isRefreshing, _this.isRefreshing) || other.isRefreshing == _this.isRefreshing)&&(identical(other.feedbackEvent, _this.feedbackEvent) || other.feedbackEvent == _this.feedbackEvent));
}


@override
int get hashCode {
  final _this = this as NoticeBoardState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.notices),_this.readFilter,_this.selectedCategory,_this.expandedNoticeId,const DeepCollectionEquality().hash(_this.pendingNoticeIds),_this.isMarkingAllRead,_this.isRefreshing,_this.feedbackEvent);
}

@override
String toString() {
  final _this = this as NoticeBoardState;
  return 'NoticeBoardState(notices: ${_this.notices}, readFilter: ${_this.readFilter}, selectedCategory: ${_this.selectedCategory}, expandedNoticeId: ${_this.expandedNoticeId}, pendingNoticeIds: ${_this.pendingNoticeIds}, isMarkingAllRead: ${_this.isMarkingAllRead}, isRefreshing: ${_this.isRefreshing}, feedbackEvent: ${_this.feedbackEvent})';
}


}

/// @nodoc
abstract mixin class $NoticeBoardStateCopyWith<$Res>  {
  factory $NoticeBoardStateCopyWith(NoticeBoardState value, $Res Function(NoticeBoardState) _then) = _$NoticeBoardStateCopyWithImpl;
@useResult
$Res call({
 List<Notice> notices, NoticeReadFilter readFilter, NoticeCategory? selectedCategory, String? expandedNoticeId, Set<String> pendingNoticeIds, bool isMarkingAllRead, bool isRefreshing, NoticeFeedbackEvent? feedbackEvent
});


$NoticeFeedbackEventCopyWith<$Res>? get feedbackEvent;

}
/// @nodoc
class _$NoticeBoardStateCopyWithImpl<$Res>
    implements $NoticeBoardStateCopyWith<$Res> {
  _$NoticeBoardStateCopyWithImpl(this._self, this._then);

  final NoticeBoardState _self;
  final $Res Function(NoticeBoardState) _then;

/// Create a copy of NoticeBoardState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? notices = null,Object? readFilter = null,Object? selectedCategory = freezed,Object? expandedNoticeId = freezed,Object? pendingNoticeIds = null,Object? isMarkingAllRead = null,Object? isRefreshing = null,Object? feedbackEvent = freezed,}) {
  return _then(NoticeBoardState(
notices: null == notices ? _self.notices : notices // ignore: cast_nullable_to_non_nullable
as List<Notice>,readFilter: null == readFilter ? _self.readFilter : readFilter // ignore: cast_nullable_to_non_nullable
as NoticeReadFilter,selectedCategory: freezed == selectedCategory ? _self.selectedCategory : selectedCategory // ignore: cast_nullable_to_non_nullable
as NoticeCategory?,expandedNoticeId: freezed == expandedNoticeId ? _self.expandedNoticeId : expandedNoticeId // ignore: cast_nullable_to_non_nullable
as String?,pendingNoticeIds: null == pendingNoticeIds ? _self.pendingNoticeIds : pendingNoticeIds // ignore: cast_nullable_to_non_nullable
as Set<String>,isMarkingAllRead: null == isMarkingAllRead ? _self.isMarkingAllRead : isMarkingAllRead // ignore: cast_nullable_to_non_nullable
as bool,isRefreshing: null == isRefreshing ? _self.isRefreshing : isRefreshing // ignore: cast_nullable_to_non_nullable
as bool,feedbackEvent: freezed == feedbackEvent ? _self.feedbackEvent : feedbackEvent // ignore: cast_nullable_to_non_nullable
as NoticeFeedbackEvent?,
  ));
}
/// Create a copy of NoticeBoardState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoticeFeedbackEventCopyWith<$Res>? get feedbackEvent {
    if (_self.feedbackEvent == null) {
    return null;
  }

  return $NoticeFeedbackEventCopyWith<$Res>(_self.feedbackEvent!, (value) {
    return _then(_self.copyWith(feedbackEvent: value));
  });
}
}


/// Adds pattern-matching-related methods to [NoticeBoardState].
extension NoticeBoardStatePatterns on NoticeBoardState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticeBoardState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticeBoardState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticeBoardState value)  $default,){
final _that = this;
switch (_that) {
case _NoticeBoardState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticeBoardState value)?  $default,){
final _that = this;
switch (_that) {
case _NoticeBoardState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Notice> notices,  NoticeReadFilter readFilter,  NoticeCategory? selectedCategory,  String? expandedNoticeId,  Set<String> pendingNoticeIds,  bool isMarkingAllRead,  bool isRefreshing,  NoticeFeedbackEvent? feedbackEvent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticeBoardState() when $default != null:
return $default(_that.notices,_that.readFilter,_that.selectedCategory,_that.expandedNoticeId,_that.pendingNoticeIds,_that.isMarkingAllRead,_that.isRefreshing,_that.feedbackEvent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Notice> notices,  NoticeReadFilter readFilter,  NoticeCategory? selectedCategory,  String? expandedNoticeId,  Set<String> pendingNoticeIds,  bool isMarkingAllRead,  bool isRefreshing,  NoticeFeedbackEvent? feedbackEvent)  $default,) {final _that = this;
switch (_that) {
case _NoticeBoardState():
return $default(_that.notices,_that.readFilter,_that.selectedCategory,_that.expandedNoticeId,_that.pendingNoticeIds,_that.isMarkingAllRead,_that.isRefreshing,_that.feedbackEvent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Notice> notices,  NoticeReadFilter readFilter,  NoticeCategory? selectedCategory,  String? expandedNoticeId,  Set<String> pendingNoticeIds,  bool isMarkingAllRead,  bool isRefreshing,  NoticeFeedbackEvent? feedbackEvent)?  $default,) {final _that = this;
switch (_that) {
case _NoticeBoardState() when $default != null:
return $default(_that.notices,_that.readFilter,_that.selectedCategory,_that.expandedNoticeId,_that.pendingNoticeIds,_that.isMarkingAllRead,_that.isRefreshing,_that.feedbackEvent);case _:
  return null;

}
}

}

/// @nodoc


class _NoticeBoardState extends NoticeBoardState {
  const _NoticeBoardState({required  List<Notice> notices, this.readFilter = NoticeReadFilter.all, this.selectedCategory, this.expandedNoticeId,  Set<String> pendingNoticeIds = const <String>{}, this.isMarkingAllRead = false, this.isRefreshing = false, this.feedbackEvent}): _notices = notices,_pendingNoticeIds = pendingNoticeIds,super._();
  

 final  List<Notice> _notices;
@override List<Notice> get notices {
  if (_notices is EqualUnmodifiableListView) return _notices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notices);
}

@override@JsonKey() final  NoticeReadFilter readFilter;
@override final  NoticeCategory? selectedCategory;
@override final  String? expandedNoticeId;
 final  Set<String> _pendingNoticeIds;
@override@JsonKey() Set<String> get pendingNoticeIds {
  if (_pendingNoticeIds is EqualUnmodifiableSetView) return _pendingNoticeIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_pendingNoticeIds);
}

@override@JsonKey() final  bool isMarkingAllRead;
@override@JsonKey() final  bool isRefreshing;
@override final  NoticeFeedbackEvent? feedbackEvent;

/// Create a copy of NoticeBoardState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticeBoardStateCopyWith<_NoticeBoardState> get copyWith => __$NoticeBoardStateCopyWithImpl<_NoticeBoardState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticeBoardState&&const DeepCollectionEquality().equals(other.notices, _notices)&&(identical(other.readFilter, readFilter) || other.readFilter == readFilter)&&(identical(other.selectedCategory, selectedCategory) || other.selectedCategory == selectedCategory)&&(identical(other.expandedNoticeId, expandedNoticeId) || other.expandedNoticeId == expandedNoticeId)&&const DeepCollectionEquality().equals(other.pendingNoticeIds, _pendingNoticeIds)&&(identical(other.isMarkingAllRead, isMarkingAllRead) || other.isMarkingAllRead == isMarkingAllRead)&&(identical(other.isRefreshing, isRefreshing) || other.isRefreshing == isRefreshing)&&(identical(other.feedbackEvent, feedbackEvent) || other.feedbackEvent == feedbackEvent));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_notices),readFilter,selectedCategory,expandedNoticeId,const DeepCollectionEquality().hash(_pendingNoticeIds),isMarkingAllRead,isRefreshing,feedbackEvent);
}

@override
String toString() {
    return 'NoticeBoardState(notices: $notices, readFilter: $readFilter, selectedCategory: $selectedCategory, expandedNoticeId: $expandedNoticeId, pendingNoticeIds: $pendingNoticeIds, isMarkingAllRead: $isMarkingAllRead, isRefreshing: $isRefreshing, feedbackEvent: $feedbackEvent)';
}


}

/// @nodoc
abstract mixin class _$NoticeBoardStateCopyWith<$Res> implements $NoticeBoardStateCopyWith<$Res> {
  factory _$NoticeBoardStateCopyWith(_NoticeBoardState value, $Res Function(_NoticeBoardState) _then) = __$NoticeBoardStateCopyWithImpl;
@override @useResult
$Res call({
 List<Notice> notices, NoticeReadFilter readFilter, NoticeCategory? selectedCategory, String? expandedNoticeId, Set<String> pendingNoticeIds, bool isMarkingAllRead, bool isRefreshing, NoticeFeedbackEvent? feedbackEvent
});


@override $NoticeFeedbackEventCopyWith<$Res>? get feedbackEvent;

}
/// @nodoc
class __$NoticeBoardStateCopyWithImpl<$Res>
    implements _$NoticeBoardStateCopyWith<$Res> {
  __$NoticeBoardStateCopyWithImpl(this._self, this._then);

  final _NoticeBoardState _self;
  final $Res Function(_NoticeBoardState) _then;

/// Create a copy of NoticeBoardState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? notices = null,Object? readFilter = null,Object? selectedCategory = freezed,Object? expandedNoticeId = freezed,Object? pendingNoticeIds = null,Object? isMarkingAllRead = null,Object? isRefreshing = null,Object? feedbackEvent = freezed,}) {
  return _then(_NoticeBoardState(
notices: null == notices ? _self._notices : notices // ignore: cast_nullable_to_non_nullable
as List<Notice>,readFilter: null == readFilter ? _self.readFilter : readFilter // ignore: cast_nullable_to_non_nullable
as NoticeReadFilter,selectedCategory: freezed == selectedCategory ? _self.selectedCategory : selectedCategory // ignore: cast_nullable_to_non_nullable
as NoticeCategory?,expandedNoticeId: freezed == expandedNoticeId ? _self.expandedNoticeId : expandedNoticeId // ignore: cast_nullable_to_non_nullable
as String?,pendingNoticeIds: null == pendingNoticeIds ? _self._pendingNoticeIds : pendingNoticeIds // ignore: cast_nullable_to_non_nullable
as Set<String>,isMarkingAllRead: null == isMarkingAllRead ? _self.isMarkingAllRead : isMarkingAllRead // ignore: cast_nullable_to_non_nullable
as bool,isRefreshing: null == isRefreshing ? _self.isRefreshing : isRefreshing // ignore: cast_nullable_to_non_nullable
as bool,feedbackEvent: freezed == feedbackEvent ? _self.feedbackEvent : feedbackEvent // ignore: cast_nullable_to_non_nullable
as NoticeFeedbackEvent?,
  ));
}

/// Create a copy of NoticeBoardState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoticeFeedbackEventCopyWith<$Res>? get feedbackEvent {
    if (_self.feedbackEvent == null) {
    return null;
  }

  return $NoticeFeedbackEventCopyWith<$Res>(_self.feedbackEvent!, (value) {
    return _then(_self.copyWith(feedbackEvent: value));
  });
}
}

// dart format on
