// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mail_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MailObject {

 MailEnvelope get envelope; String get content;
/// Create a copy of MailObject
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MailObjectCopyWith<MailObject> get copyWith => _$MailObjectCopyWithImpl<MailObject>(this as MailObject, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MailObject;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MailObject&&(identical(other.envelope, _this.envelope) || other.envelope == _this.envelope)&&(identical(other.content, _this.content) || other.content == _this.content));
}


@override
int get hashCode {
  final _this = this as MailObject;
  return Object.hash(runtimeType,_this.envelope,_this.content);
}

@override
String toString() {
  final _this = this as MailObject;
  return 'MailObject(envelope: ${_this.envelope}, content: ${_this.content})';
}


}

/// @nodoc
abstract mixin class $MailObjectCopyWith<$Res>  {
  factory $MailObjectCopyWith(MailObject value, $Res Function(MailObject) _then) = _$MailObjectCopyWithImpl;
@useResult
$Res call({
 MailEnvelope envelope, String content
});


$MailEnvelopeCopyWith<$Res> get envelope;

}
/// @nodoc
class _$MailObjectCopyWithImpl<$Res>
    implements $MailObjectCopyWith<$Res> {
  _$MailObjectCopyWithImpl(this._self, this._then);

  final MailObject _self;
  final $Res Function(MailObject) _then;

/// Create a copy of MailObject
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? envelope = null,Object? content = null,}) {
  return _then(MailObject(
envelope: null == envelope ? _self.envelope : envelope // ignore: cast_nullable_to_non_nullable
as MailEnvelope,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of MailObject
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MailEnvelopeCopyWith<$Res> get envelope {
  
  return $MailEnvelopeCopyWith<$Res>(_self.envelope, (value) {
    return _then(_self.copyWith(envelope: value));
  });
}
}


/// Adds pattern-matching-related methods to [MailObject].
extension MailObjectPatterns on MailObject {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MailObject value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MailObject() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MailObject value)  $default,){
final _that = this;
switch (_that) {
case _MailObject():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MailObject value)?  $default,){
final _that = this;
switch (_that) {
case _MailObject() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( MailEnvelope envelope,  String content)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MailObject() when $default != null:
return $default(_that.envelope,_that.content);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( MailEnvelope envelope,  String content)  $default,) {final _that = this;
switch (_that) {
case _MailObject():
return $default(_that.envelope,_that.content);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( MailEnvelope envelope,  String content)?  $default,) {final _that = this;
switch (_that) {
case _MailObject() when $default != null:
return $default(_that.envelope,_that.content);case _:
  return null;

}
}

}

/// @nodoc


class _MailObject implements MailObject {
  const _MailObject({required this.envelope, this.content = ''});
  

@override final  MailEnvelope envelope;
@override@JsonKey() final  String content;

/// Create a copy of MailObject
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MailObjectCopyWith<_MailObject> get copyWith => __$MailObjectCopyWithImpl<_MailObject>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MailObject&&(identical(other.envelope, envelope) || other.envelope == envelope)&&(identical(other.content, content) || other.content == content));
}


@override
int get hashCode {
    return Object.hash(runtimeType,envelope,content);
}

@override
String toString() {
    return 'MailObject(envelope: $envelope, content: $content)';
}


}

/// @nodoc
abstract mixin class _$MailObjectCopyWith<$Res> implements $MailObjectCopyWith<$Res> {
  factory _$MailObjectCopyWith(_MailObject value, $Res Function(_MailObject) _then) = __$MailObjectCopyWithImpl;
@override @useResult
$Res call({
 MailEnvelope envelope, String content
});


@override $MailEnvelopeCopyWith<$Res> get envelope;

}
/// @nodoc
class __$MailObjectCopyWithImpl<$Res>
    implements _$MailObjectCopyWith<$Res> {
  __$MailObjectCopyWithImpl(this._self, this._then);

  final _MailObject _self;
  final $Res Function(_MailObject) _then;

/// Create a copy of MailObject
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? envelope = null,Object? content = null,}) {
  return _then(_MailObject(
envelope: null == envelope ? _self.envelope : envelope // ignore: cast_nullable_to_non_nullable
as MailEnvelope,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of MailObject
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MailEnvelopeCopyWith<$Res> get envelope {
  
  return $MailEnvelopeCopyWith<$Res>(_self.envelope, (value) {
    return _then(_self.copyWith(envelope: value));
  });
}
}

/// @nodoc
mixin _$MailEnvelope {

 String? get sender; Map<String, String>? get params; List<String> get recipient;
/// Create a copy of MailEnvelope
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MailEnvelopeCopyWith<MailEnvelope> get copyWith => _$MailEnvelopeCopyWithImpl<MailEnvelope>(this as MailEnvelope, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MailEnvelope;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MailEnvelope&&(identical(other.sender, _this.sender) || other.sender == _this.sender)&&const DeepCollectionEquality().equals(other.params, _this.params)&&const DeepCollectionEquality().equals(other.recipient, _this.recipient));
}


@override
int get hashCode {
  final _this = this as MailEnvelope;
  return Object.hash(runtimeType,_this.sender,const DeepCollectionEquality().hash(_this.params),const DeepCollectionEquality().hash(_this.recipient));
}

@override
String toString() {
  final _this = this as MailEnvelope;
  return 'MailEnvelope(sender: ${_this.sender}, params: ${_this.params}, recipient: ${_this.recipient})';
}


}

/// @nodoc
abstract mixin class $MailEnvelopeCopyWith<$Res>  {
  factory $MailEnvelopeCopyWith(MailEnvelope value, $Res Function(MailEnvelope) _then) = _$MailEnvelopeCopyWithImpl;
@useResult
$Res call({
 String? sender, Map<String, String>? params, List<String> recipient
});




}
/// @nodoc
class _$MailEnvelopeCopyWithImpl<$Res>
    implements $MailEnvelopeCopyWith<$Res> {
  _$MailEnvelopeCopyWithImpl(this._self, this._then);

  final MailEnvelope _self;
  final $Res Function(MailEnvelope) _then;

/// Create a copy of MailEnvelope
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sender = freezed,Object? params = freezed,Object? recipient = null,}) {
  return _then(MailEnvelope(
sender: freezed == sender ? _self.sender : sender // ignore: cast_nullable_to_non_nullable
as String?,params: freezed == params ? _self.params : params // ignore: cast_nullable_to_non_nullable
as Map<String, String>?,recipient: null == recipient ? _self.recipient : recipient // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [MailEnvelope].
extension MailEnvelopePatterns on MailEnvelope {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MailEnvelope value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MailEnvelope() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MailEnvelope value)  $default,){
final _that = this;
switch (_that) {
case _MailEnvelope():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MailEnvelope value)?  $default,){
final _that = this;
switch (_that) {
case _MailEnvelope() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? sender,  Map<String, String>? params,  List<String> recipient)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MailEnvelope() when $default != null:
return $default(_that.sender,_that.params,_that.recipient);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? sender,  Map<String, String>? params,  List<String> recipient)  $default,) {final _that = this;
switch (_that) {
case _MailEnvelope():
return $default(_that.sender,_that.params,_that.recipient);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? sender,  Map<String, String>? params,  List<String> recipient)?  $default,) {final _that = this;
switch (_that) {
case _MailEnvelope() when $default != null:
return $default(_that.sender,_that.params,_that.recipient);case _:
  return null;

}
}

}

/// @nodoc


class _MailEnvelope implements MailEnvelope {
  const _MailEnvelope({this.sender,  Map<String, String>? params, required  List<String> recipient}): _params = params,_recipient = recipient;
  

@override final  String? sender;
 final  Map<String, String>? _params;
@override Map<String, String>? get params {
  final value = _params;
  if (value == null) return null;
  if (_params is EqualUnmodifiableMapView) return _params;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  List<String> _recipient;
@override List<String> get recipient {
  if (_recipient is EqualUnmodifiableListView) return _recipient;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_recipient);
}


/// Create a copy of MailEnvelope
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MailEnvelopeCopyWith<_MailEnvelope> get copyWith => __$MailEnvelopeCopyWithImpl<_MailEnvelope>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MailEnvelope&&(identical(other.sender, sender) || other.sender == sender)&&const DeepCollectionEquality().equals(other.params, _params)&&const DeepCollectionEquality().equals(other.recipient, _recipient));
}


@override
int get hashCode {
    return Object.hash(runtimeType,sender,const DeepCollectionEquality().hash(_params),const DeepCollectionEquality().hash(_recipient));
}

@override
String toString() {
    return 'MailEnvelope(sender: $sender, params: $params, recipient: $recipient)';
}


}

/// @nodoc
abstract mixin class _$MailEnvelopeCopyWith<$Res> implements $MailEnvelopeCopyWith<$Res> {
  factory _$MailEnvelopeCopyWith(_MailEnvelope value, $Res Function(_MailEnvelope) _then) = __$MailEnvelopeCopyWithImpl;
@override @useResult
$Res call({
 String? sender, Map<String, String>? params, List<String> recipient
});




}
/// @nodoc
class __$MailEnvelopeCopyWithImpl<$Res>
    implements _$MailEnvelopeCopyWith<$Res> {
  __$MailEnvelopeCopyWithImpl(this._self, this._then);

  final _MailEnvelope _self;
  final $Res Function(_MailEnvelope) _then;

/// Create a copy of MailEnvelope
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sender = freezed,Object? params = freezed,Object? recipient = null,}) {
  return _then(_MailEnvelope(
sender: freezed == sender ? _self.sender : sender // ignore: cast_nullable_to_non_nullable
as String?,params: freezed == params ? _self._params : params // ignore: cast_nullable_to_non_nullable
as Map<String, String>?,recipient: null == recipient ? _self._recipient : recipient // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
