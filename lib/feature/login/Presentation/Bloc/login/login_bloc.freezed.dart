// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'login_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LoginEvent {

 Map<String, dynamic> get data;
/// Create a copy of LoginEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoginEventCopyWith<LoginEvent> get copyWith => _$LoginEventCopyWithImpl<LoginEvent>(this as LoginEvent, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginEvent&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'LoginEvent(data: $data)';
}


}

/// @nodoc
abstract mixin class $LoginEventCopyWith<$Res>  {
  factory $LoginEventCopyWith(LoginEvent value, $Res Function(LoginEvent) _then) = _$LoginEventCopyWithImpl;
@useResult
$Res call({
 Map<String, dynamic> data
});




}
/// @nodoc
class _$LoginEventCopyWithImpl<$Res>
    implements $LoginEventCopyWith<$Res> {
  _$LoginEventCopyWithImpl(this._self, this._then);

  final LoginEvent _self;
  final $Res Function(LoginEvent) _then;

/// Create a copy of LoginEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? data = null,}) {
  return _then(_self.copyWith(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [LoginEvent].
extension LoginEventPatterns on LoginEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Login value)?  login,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Login() when login != null:
return login(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Login value)  login,}){
final _that = this;
switch (_that) {
case Login():
return login(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Login value)?  login,}){
final _that = this;
switch (_that) {
case Login() when login != null:
return login(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Map<String, dynamic> data)?  login,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Login() when login != null:
return login(_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Map<String, dynamic> data)  login,}) {final _that = this;
switch (_that) {
case Login():
return login(_that.data);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Map<String, dynamic> data)?  login,}) {final _that = this;
switch (_that) {
case Login() when login != null:
return login(_that.data);case _:
  return null;

}
}

}

/// @nodoc


class Login implements LoginEvent {
  const Login(final  Map<String, dynamic> data): _data = data;
  

 final  Map<String, dynamic> _data;
@override Map<String, dynamic> get data {
  if (_data is EqualUnmodifiableMapView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_data);
}


/// Create a copy of LoginEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoginCopyWith<Login> get copyWith => _$LoginCopyWithImpl<Login>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Login&&const DeepCollectionEquality().equals(other._data, _data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_data));

@override
String toString() {
  return 'LoginEvent.login(data: $data)';
}


}

/// @nodoc
abstract mixin class $LoginCopyWith<$Res> implements $LoginEventCopyWith<$Res> {
  factory $LoginCopyWith(Login value, $Res Function(Login) _then) = _$LoginCopyWithImpl;
@override @useResult
$Res call({
 Map<String, dynamic> data
});




}
/// @nodoc
class _$LoginCopyWithImpl<$Res>
    implements $LoginCopyWith<$Res> {
  _$LoginCopyWithImpl(this._self, this._then);

  final Login _self;
  final $Res Function(Login) _then;

/// Create a copy of LoginEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(Login(
null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}

/// @nodoc
mixin _$LoginState {

 bool get isloading; bool get issuceess; bool get isfailure; String get errormsg;
/// Create a copy of LoginState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoginStateCopyWith<LoginState> get copyWith => _$LoginStateCopyWithImpl<LoginState>(this as LoginState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginState&&(identical(other.isloading, isloading) || other.isloading == isloading)&&(identical(other.issuceess, issuceess) || other.issuceess == issuceess)&&(identical(other.isfailure, isfailure) || other.isfailure == isfailure)&&(identical(other.errormsg, errormsg) || other.errormsg == errormsg));
}


@override
int get hashCode => Object.hash(runtimeType,isloading,issuceess,isfailure,errormsg);

@override
String toString() {
  return 'LoginState(isloading: $isloading, issuceess: $issuceess, isfailure: $isfailure, errormsg: $errormsg)';
}


}

/// @nodoc
abstract mixin class $LoginStateCopyWith<$Res>  {
  factory $LoginStateCopyWith(LoginState value, $Res Function(LoginState) _then) = _$LoginStateCopyWithImpl;
@useResult
$Res call({
 bool isloading, bool issuceess, bool isfailure, String errormsg
});




}
/// @nodoc
class _$LoginStateCopyWithImpl<$Res>
    implements $LoginStateCopyWith<$Res> {
  _$LoginStateCopyWithImpl(this._self, this._then);

  final LoginState _self;
  final $Res Function(LoginState) _then;

/// Create a copy of LoginState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isloading = null,Object? issuceess = null,Object? isfailure = null,Object? errormsg = null,}) {
  return _then(_self.copyWith(
isloading: null == isloading ? _self.isloading : isloading // ignore: cast_nullable_to_non_nullable
as bool,issuceess: null == issuceess ? _self.issuceess : issuceess // ignore: cast_nullable_to_non_nullable
as bool,isfailure: null == isfailure ? _self.isfailure : isfailure // ignore: cast_nullable_to_non_nullable
as bool,errormsg: null == errormsg ? _self.errormsg : errormsg // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [LoginState].
extension LoginStatePatterns on LoginState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _$loginState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _$loginState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _$loginState value)  $default,){
final _that = this;
switch (_that) {
case _$loginState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _$loginState value)?  $default,){
final _that = this;
switch (_that) {
case _$loginState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isloading,  bool issuceess,  bool isfailure,  String errormsg)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _$loginState() when $default != null:
return $default(_that.isloading,_that.issuceess,_that.isfailure,_that.errormsg);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isloading,  bool issuceess,  bool isfailure,  String errormsg)  $default,) {final _that = this;
switch (_that) {
case _$loginState():
return $default(_that.isloading,_that.issuceess,_that.isfailure,_that.errormsg);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isloading,  bool issuceess,  bool isfailure,  String errormsg)?  $default,) {final _that = this;
switch (_that) {
case _$loginState() when $default != null:
return $default(_that.isloading,_that.issuceess,_that.isfailure,_that.errormsg);case _:
  return null;

}
}

}

/// @nodoc


class _$loginState implements LoginState {
  const _$loginState({this.isloading = false, this.issuceess = false, this.isfailure = false, this.errormsg = ''});
  

@override@JsonKey() final  bool isloading;
@override@JsonKey() final  bool issuceess;
@override@JsonKey() final  bool isfailure;
@override@JsonKey() final  String errormsg;

/// Create a copy of LoginState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$$loginStateCopyWith<_$loginState> get copyWith => __$$loginStateCopyWithImpl<_$loginState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _$loginState&&(identical(other.isloading, isloading) || other.isloading == isloading)&&(identical(other.issuceess, issuceess) || other.issuceess == issuceess)&&(identical(other.isfailure, isfailure) || other.isfailure == isfailure)&&(identical(other.errormsg, errormsg) || other.errormsg == errormsg));
}


@override
int get hashCode => Object.hash(runtimeType,isloading,issuceess,isfailure,errormsg);

@override
String toString() {
  return 'LoginState(isloading: $isloading, issuceess: $issuceess, isfailure: $isfailure, errormsg: $errormsg)';
}


}

/// @nodoc
abstract mixin class _$$loginStateCopyWith<$Res> implements $LoginStateCopyWith<$Res> {
  factory _$$loginStateCopyWith(_$loginState value, $Res Function(_$loginState) _then) = __$$loginStateCopyWithImpl;
@override @useResult
$Res call({
 bool isloading, bool issuceess, bool isfailure, String errormsg
});




}
/// @nodoc
class __$$loginStateCopyWithImpl<$Res>
    implements _$$loginStateCopyWith<$Res> {
  __$$loginStateCopyWithImpl(this._self, this._then);

  final _$loginState _self;
  final $Res Function(_$loginState) _then;

/// Create a copy of LoginState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isloading = null,Object? issuceess = null,Object? isfailure = null,Object? errormsg = null,}) {
  return _then(_$loginState(
isloading: null == isloading ? _self.isloading : isloading // ignore: cast_nullable_to_non_nullable
as bool,issuceess: null == issuceess ? _self.issuceess : issuceess // ignore: cast_nullable_to_non_nullable
as bool,isfailure: null == isfailure ? _self.isfailure : isfailure // ignore: cast_nullable_to_non_nullable
as bool,errormsg: null == errormsg ? _self.errormsg : errormsg // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
