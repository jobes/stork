// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dronecan_generator.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DroneCanGeneratorMessageState {

 int get id; DroneCanMessageTemplate get template; Map<String, String> get values; String get interval; bool get running; bool get unappliedChanges; int get sentCount; DateTime? get lastSentAt; DroneCanGeneratorStopReason? get stopReason;
/// Create a copy of DroneCanGeneratorMessageState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DroneCanGeneratorMessageStateCopyWith<DroneCanGeneratorMessageState> get copyWith => _$DroneCanGeneratorMessageStateCopyWithImpl<DroneCanGeneratorMessageState>(this as DroneCanGeneratorMessageState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DroneCanGeneratorMessageState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DroneCanGeneratorMessageState&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.template, _this.template) || other.template == _this.template)&&const DeepCollectionEquality().equals(other.values, _this.values)&&(identical(other.interval, _this.interval) || other.interval == _this.interval)&&(identical(other.running, _this.running) || other.running == _this.running)&&(identical(other.unappliedChanges, _this.unappliedChanges) || other.unappliedChanges == _this.unappliedChanges)&&(identical(other.sentCount, _this.sentCount) || other.sentCount == _this.sentCount)&&(identical(other.lastSentAt, _this.lastSentAt) || other.lastSentAt == _this.lastSentAt)&&(identical(other.stopReason, _this.stopReason) || other.stopReason == _this.stopReason));
}


@override
int get hashCode {
  final _this = this as DroneCanGeneratorMessageState;
  return Object.hash(runtimeType,_this.id,_this.template,const DeepCollectionEquality().hash(_this.values),_this.interval,_this.running,_this.unappliedChanges,_this.sentCount,_this.lastSentAt,_this.stopReason);
}

@override
String toString() {
  final _this = this as DroneCanGeneratorMessageState;
  return 'DroneCanGeneratorMessageState(id: ${_this.id}, template: ${_this.template}, values: ${_this.values}, interval: ${_this.interval}, running: ${_this.running}, unappliedChanges: ${_this.unappliedChanges}, sentCount: ${_this.sentCount}, lastSentAt: ${_this.lastSentAt}, stopReason: ${_this.stopReason})';
}


}

/// @nodoc
abstract mixin class $DroneCanGeneratorMessageStateCopyWith<$Res>  {
  factory $DroneCanGeneratorMessageStateCopyWith(DroneCanGeneratorMessageState value, $Res Function(DroneCanGeneratorMessageState) _then) = _$DroneCanGeneratorMessageStateCopyWithImpl;
@useResult
$Res call({
 int id, DroneCanMessageTemplate template, Map<String, String> values, String interval, bool running, bool unappliedChanges, int sentCount, DateTime? lastSentAt, DroneCanGeneratorStopReason? stopReason
});




}
/// @nodoc
class _$DroneCanGeneratorMessageStateCopyWithImpl<$Res>
    implements $DroneCanGeneratorMessageStateCopyWith<$Res> {
  _$DroneCanGeneratorMessageStateCopyWithImpl(this._self, this._then);

  final DroneCanGeneratorMessageState _self;
  final $Res Function(DroneCanGeneratorMessageState) _then;

/// Create a copy of DroneCanGeneratorMessageState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? template = null,Object? values = null,Object? interval = null,Object? running = null,Object? unappliedChanges = null,Object? sentCount = null,Object? lastSentAt = freezed,Object? stopReason = freezed,}) {
  return _then(DroneCanGeneratorMessageState(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,template: null == template ? _self.template : template // ignore: cast_nullable_to_non_nullable
as DroneCanMessageTemplate,values: null == values ? _self.values : values // ignore: cast_nullable_to_non_nullable
as Map<String, String>,interval: null == interval ? _self.interval : interval // ignore: cast_nullable_to_non_nullable
as String,running: null == running ? _self.running : running // ignore: cast_nullable_to_non_nullable
as bool,unappliedChanges: null == unappliedChanges ? _self.unappliedChanges : unappliedChanges // ignore: cast_nullable_to_non_nullable
as bool,sentCount: null == sentCount ? _self.sentCount : sentCount // ignore: cast_nullable_to_non_nullable
as int,lastSentAt: freezed == lastSentAt ? _self.lastSentAt : lastSentAt // ignore: cast_nullable_to_non_nullable
as DateTime?,stopReason: freezed == stopReason ? _self.stopReason : stopReason // ignore: cast_nullable_to_non_nullable
as DroneCanGeneratorStopReason?,
  ));
}

}


/// Adds pattern-matching-related methods to [DroneCanGeneratorMessageState].
extension DroneCanGeneratorMessageStatePatterns on DroneCanGeneratorMessageState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DroneCanGeneratorMessageState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DroneCanGeneratorMessageState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DroneCanGeneratorMessageState value)  $default,){
final _that = this;
switch (_that) {
case _DroneCanGeneratorMessageState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DroneCanGeneratorMessageState value)?  $default,){
final _that = this;
switch (_that) {
case _DroneCanGeneratorMessageState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  DroneCanMessageTemplate template,  Map<String, String> values,  String interval,  bool running,  bool unappliedChanges,  int sentCount,  DateTime? lastSentAt,  DroneCanGeneratorStopReason? stopReason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DroneCanGeneratorMessageState() when $default != null:
return $default(_that.id,_that.template,_that.values,_that.interval,_that.running,_that.unappliedChanges,_that.sentCount,_that.lastSentAt,_that.stopReason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  DroneCanMessageTemplate template,  Map<String, String> values,  String interval,  bool running,  bool unappliedChanges,  int sentCount,  DateTime? lastSentAt,  DroneCanGeneratorStopReason? stopReason)  $default,) {final _that = this;
switch (_that) {
case _DroneCanGeneratorMessageState():
return $default(_that.id,_that.template,_that.values,_that.interval,_that.running,_that.unappliedChanges,_that.sentCount,_that.lastSentAt,_that.stopReason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  DroneCanMessageTemplate template,  Map<String, String> values,  String interval,  bool running,  bool unappliedChanges,  int sentCount,  DateTime? lastSentAt,  DroneCanGeneratorStopReason? stopReason)?  $default,) {final _that = this;
switch (_that) {
case _DroneCanGeneratorMessageState() when $default != null:
return $default(_that.id,_that.template,_that.values,_that.interval,_that.running,_that.unappliedChanges,_that.sentCount,_that.lastSentAt,_that.stopReason);case _:
  return null;

}
}

}

/// @nodoc


class _DroneCanGeneratorMessageState implements DroneCanGeneratorMessageState {
  const _DroneCanGeneratorMessageState({required this.id, this.template = DroneCanMessageTemplate.engineRpm,  Map<String, String> values = const <String, String>{}, this.interval = '500', this.running = false, this.unappliedChanges = false, this.sentCount = 0, this.lastSentAt, this.stopReason}): _values = values;
  

@override final  int id;
@override@JsonKey() final  DroneCanMessageTemplate template;
 final  Map<String, String> _values;
@override@JsonKey() Map<String, String> get values {
  if (_values is EqualUnmodifiableMapView) return _values;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_values);
}

@override@JsonKey() final  String interval;
@override@JsonKey() final  bool running;
@override@JsonKey() final  bool unappliedChanges;
@override@JsonKey() final  int sentCount;
@override final  DateTime? lastSentAt;
@override final  DroneCanGeneratorStopReason? stopReason;

/// Create a copy of DroneCanGeneratorMessageState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DroneCanGeneratorMessageStateCopyWith<_DroneCanGeneratorMessageState> get copyWith => __$DroneCanGeneratorMessageStateCopyWithImpl<_DroneCanGeneratorMessageState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DroneCanGeneratorMessageState&&(identical(other.id, id) || other.id == id)&&(identical(other.template, template) || other.template == template)&&const DeepCollectionEquality().equals(other.values, _values)&&(identical(other.interval, interval) || other.interval == interval)&&(identical(other.running, running) || other.running == running)&&(identical(other.unappliedChanges, unappliedChanges) || other.unappliedChanges == unappliedChanges)&&(identical(other.sentCount, sentCount) || other.sentCount == sentCount)&&(identical(other.lastSentAt, lastSentAt) || other.lastSentAt == lastSentAt)&&(identical(other.stopReason, stopReason) || other.stopReason == stopReason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,template,const DeepCollectionEquality().hash(_values),interval,running,unappliedChanges,sentCount,lastSentAt,stopReason);
}

@override
String toString() {
    return 'DroneCanGeneratorMessageState(id: $id, template: $template, values: $values, interval: $interval, running: $running, unappliedChanges: $unappliedChanges, sentCount: $sentCount, lastSentAt: $lastSentAt, stopReason: $stopReason)';
}


}

/// @nodoc
abstract mixin class _$DroneCanGeneratorMessageStateCopyWith<$Res> implements $DroneCanGeneratorMessageStateCopyWith<$Res> {
  factory _$DroneCanGeneratorMessageStateCopyWith(_DroneCanGeneratorMessageState value, $Res Function(_DroneCanGeneratorMessageState) _then) = __$DroneCanGeneratorMessageStateCopyWithImpl;
@override @useResult
$Res call({
 int id, DroneCanMessageTemplate template, Map<String, String> values, String interval, bool running, bool unappliedChanges, int sentCount, DateTime? lastSentAt, DroneCanGeneratorStopReason? stopReason
});




}
/// @nodoc
class __$DroneCanGeneratorMessageStateCopyWithImpl<$Res>
    implements _$DroneCanGeneratorMessageStateCopyWith<$Res> {
  __$DroneCanGeneratorMessageStateCopyWithImpl(this._self, this._then);

  final _DroneCanGeneratorMessageState _self;
  final $Res Function(_DroneCanGeneratorMessageState) _then;

/// Create a copy of DroneCanGeneratorMessageState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? template = null,Object? values = null,Object? interval = null,Object? running = null,Object? unappliedChanges = null,Object? sentCount = null,Object? lastSentAt = freezed,Object? stopReason = freezed,}) {
  return _then(_DroneCanGeneratorMessageState(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,template: null == template ? _self.template : template // ignore: cast_nullable_to_non_nullable
as DroneCanMessageTemplate,values: null == values ? _self._values : values // ignore: cast_nullable_to_non_nullable
as Map<String, String>,interval: null == interval ? _self.interval : interval // ignore: cast_nullable_to_non_nullable
as String,running: null == running ? _self.running : running // ignore: cast_nullable_to_non_nullable
as bool,unappliedChanges: null == unappliedChanges ? _self.unappliedChanges : unappliedChanges // ignore: cast_nullable_to_non_nullable
as bool,sentCount: null == sentCount ? _self.sentCount : sentCount // ignore: cast_nullable_to_non_nullable
as int,lastSentAt: freezed == lastSentAt ? _self.lastSentAt : lastSentAt // ignore: cast_nullable_to_non_nullable
as DateTime?,stopReason: freezed == stopReason ? _self.stopReason : stopReason // ignore: cast_nullable_to_non_nullable
as DroneCanGeneratorStopReason?,
  ));
}


}

/// @nodoc
mixin _$DroneCanGeneratorState {

 List<DroneCanGeneratorMessageState> get messages; int get selectedId; DroneCanGeneratorStopReason? get notice;
/// Create a copy of DroneCanGeneratorState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DroneCanGeneratorStateCopyWith<DroneCanGeneratorState> get copyWith => _$DroneCanGeneratorStateCopyWithImpl<DroneCanGeneratorState>(this as DroneCanGeneratorState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DroneCanGeneratorState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DroneCanGeneratorState&&const DeepCollectionEquality().equals(other.messages, _this.messages)&&(identical(other.selectedId, _this.selectedId) || other.selectedId == _this.selectedId)&&(identical(other.notice, _this.notice) || other.notice == _this.notice));
}


@override
int get hashCode {
  final _this = this as DroneCanGeneratorState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.messages),_this.selectedId,_this.notice);
}

@override
String toString() {
  final _this = this as DroneCanGeneratorState;
  return 'DroneCanGeneratorState(messages: ${_this.messages}, selectedId: ${_this.selectedId}, notice: ${_this.notice})';
}


}

/// @nodoc
abstract mixin class $DroneCanGeneratorStateCopyWith<$Res>  {
  factory $DroneCanGeneratorStateCopyWith(DroneCanGeneratorState value, $Res Function(DroneCanGeneratorState) _then) = _$DroneCanGeneratorStateCopyWithImpl;
@useResult
$Res call({
 List<DroneCanGeneratorMessageState> messages, int selectedId, DroneCanGeneratorStopReason? notice
});




}
/// @nodoc
class _$DroneCanGeneratorStateCopyWithImpl<$Res>
    implements $DroneCanGeneratorStateCopyWith<$Res> {
  _$DroneCanGeneratorStateCopyWithImpl(this._self, this._then);

  final DroneCanGeneratorState _self;
  final $Res Function(DroneCanGeneratorState) _then;

/// Create a copy of DroneCanGeneratorState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? messages = null,Object? selectedId = null,Object? notice = freezed,}) {
  return _then(DroneCanGeneratorState(
messages: null == messages ? _self.messages : messages // ignore: cast_nullable_to_non_nullable
as List<DroneCanGeneratorMessageState>,selectedId: null == selectedId ? _self.selectedId : selectedId // ignore: cast_nullable_to_non_nullable
as int,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as DroneCanGeneratorStopReason?,
  ));
}

}


/// Adds pattern-matching-related methods to [DroneCanGeneratorState].
extension DroneCanGeneratorStatePatterns on DroneCanGeneratorState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DroneCanGeneratorState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DroneCanGeneratorState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DroneCanGeneratorState value)  $default,){
final _that = this;
switch (_that) {
case _DroneCanGeneratorState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DroneCanGeneratorState value)?  $default,){
final _that = this;
switch (_that) {
case _DroneCanGeneratorState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<DroneCanGeneratorMessageState> messages,  int selectedId,  DroneCanGeneratorStopReason? notice)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DroneCanGeneratorState() when $default != null:
return $default(_that.messages,_that.selectedId,_that.notice);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<DroneCanGeneratorMessageState> messages,  int selectedId,  DroneCanGeneratorStopReason? notice)  $default,) {final _that = this;
switch (_that) {
case _DroneCanGeneratorState():
return $default(_that.messages,_that.selectedId,_that.notice);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<DroneCanGeneratorMessageState> messages,  int selectedId,  DroneCanGeneratorStopReason? notice)?  $default,) {final _that = this;
switch (_that) {
case _DroneCanGeneratorState() when $default != null:
return $default(_that.messages,_that.selectedId,_that.notice);case _:
  return null;

}
}

}

/// @nodoc


class _DroneCanGeneratorState extends DroneCanGeneratorState {
  const _DroneCanGeneratorState({required  List<DroneCanGeneratorMessageState> messages, required this.selectedId, this.notice}): _messages = messages,super._();
  

 final  List<DroneCanGeneratorMessageState> _messages;
@override List<DroneCanGeneratorMessageState> get messages {
  if (_messages is EqualUnmodifiableListView) return _messages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_messages);
}

@override final  int selectedId;
@override final  DroneCanGeneratorStopReason? notice;

/// Create a copy of DroneCanGeneratorState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DroneCanGeneratorStateCopyWith<_DroneCanGeneratorState> get copyWith => __$DroneCanGeneratorStateCopyWithImpl<_DroneCanGeneratorState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DroneCanGeneratorState&&const DeepCollectionEquality().equals(other.messages, _messages)&&(identical(other.selectedId, selectedId) || other.selectedId == selectedId)&&(identical(other.notice, notice) || other.notice == notice));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_messages),selectedId,notice);
}

@override
String toString() {
    return 'DroneCanGeneratorState(messages: $messages, selectedId: $selectedId, notice: $notice)';
}


}

/// @nodoc
abstract mixin class _$DroneCanGeneratorStateCopyWith<$Res> implements $DroneCanGeneratorStateCopyWith<$Res> {
  factory _$DroneCanGeneratorStateCopyWith(_DroneCanGeneratorState value, $Res Function(_DroneCanGeneratorState) _then) = __$DroneCanGeneratorStateCopyWithImpl;
@override @useResult
$Res call({
 List<DroneCanGeneratorMessageState> messages, int selectedId, DroneCanGeneratorStopReason? notice
});




}
/// @nodoc
class __$DroneCanGeneratorStateCopyWithImpl<$Res>
    implements _$DroneCanGeneratorStateCopyWith<$Res> {
  __$DroneCanGeneratorStateCopyWithImpl(this._self, this._then);

  final _DroneCanGeneratorState _self;
  final $Res Function(_DroneCanGeneratorState) _then;

/// Create a copy of DroneCanGeneratorState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? messages = null,Object? selectedId = null,Object? notice = freezed,}) {
  return _then(_DroneCanGeneratorState(
messages: null == messages ? _self._messages : messages // ignore: cast_nullable_to_non_nullable
as List<DroneCanGeneratorMessageState>,selectedId: null == selectedId ? _self.selectedId : selectedId // ignore: cast_nullable_to_non_nullable
as int,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as DroneCanGeneratorStopReason?,
  ));
}


}

// dart format on
