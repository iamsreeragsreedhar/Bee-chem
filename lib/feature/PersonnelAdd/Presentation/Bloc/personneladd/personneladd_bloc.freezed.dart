// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'personneladd_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PersonneladdEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PersonneladdEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PersonneladdEvent()';
}


}

/// @nodoc
class $PersonneladdEventCopyWith<$Res>  {
$PersonneladdEventCopyWith(PersonneladdEvent _, $Res Function(PersonneladdEvent) __);
}


/// Adds pattern-matching-related methods to [PersonneladdEvent].
extension PersonneladdEventPatterns on PersonneladdEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Personneladddetails value)?  personneladddetails,TResult Function( GetRolesdetails value)?  getRolesdetails,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Personneladddetails() when personneladddetails != null:
return personneladddetails(_that);case GetRolesdetails() when getRolesdetails != null:
return getRolesdetails(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Personneladddetails value)  personneladddetails,required TResult Function( GetRolesdetails value)  getRolesdetails,}){
final _that = this;
switch (_that) {
case Personneladddetails():
return personneladddetails(_that);case GetRolesdetails():
return getRolesdetails(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Personneladddetails value)?  personneladddetails,TResult? Function( GetRolesdetails value)?  getRolesdetails,}){
final _that = this;
switch (_that) {
case Personneladddetails() when personneladddetails != null:
return personneladddetails(_that);case GetRolesdetails() when getRolesdetails != null:
return getRolesdetails(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Map<String, dynamic> data)?  personneladddetails,TResult Function()?  getRolesdetails,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Personneladddetails() when personneladddetails != null:
return personneladddetails(_that.data);case GetRolesdetails() when getRolesdetails != null:
return getRolesdetails();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Map<String, dynamic> data)  personneladddetails,required TResult Function()  getRolesdetails,}) {final _that = this;
switch (_that) {
case Personneladddetails():
return personneladddetails(_that.data);case GetRolesdetails():
return getRolesdetails();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Map<String, dynamic> data)?  personneladddetails,TResult? Function()?  getRolesdetails,}) {final _that = this;
switch (_that) {
case Personneladddetails() when personneladddetails != null:
return personneladddetails(_that.data);case GetRolesdetails() when getRolesdetails != null:
return getRolesdetails();case _:
  return null;

}
}

}

/// @nodoc


class Personneladddetails implements PersonneladdEvent {
  const Personneladddetails(final  Map<String, dynamic> data): _data = data;
  

 final  Map<String, dynamic> _data;
 Map<String, dynamic> get data {
  if (_data is EqualUnmodifiableMapView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_data);
}


/// Create a copy of PersonneladdEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PersonneladddetailsCopyWith<Personneladddetails> get copyWith => _$PersonneladddetailsCopyWithImpl<Personneladddetails>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Personneladddetails&&const DeepCollectionEquality().equals(other._data, _data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_data));

@override
String toString() {
  return 'PersonneladdEvent.personneladddetails(data: $data)';
}


}

/// @nodoc
abstract mixin class $PersonneladddetailsCopyWith<$Res> implements $PersonneladdEventCopyWith<$Res> {
  factory $PersonneladddetailsCopyWith(Personneladddetails value, $Res Function(Personneladddetails) _then) = _$PersonneladddetailsCopyWithImpl;
@useResult
$Res call({
 Map<String, dynamic> data
});




}
/// @nodoc
class _$PersonneladddetailsCopyWithImpl<$Res>
    implements $PersonneladddetailsCopyWith<$Res> {
  _$PersonneladddetailsCopyWithImpl(this._self, this._then);

  final Personneladddetails _self;
  final $Res Function(Personneladddetails) _then;

/// Create a copy of PersonneladdEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(Personneladddetails(
null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}

/// @nodoc


class GetRolesdetails implements PersonneladdEvent {
  const GetRolesdetails();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetRolesdetails);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PersonneladdEvent.getRolesdetails()';
}


}




/// @nodoc
mixin _$PersonneladdState {

 bool get isloading; bool get issuceess; bool get isfailure; String get errormsg; String get Successmsg; List<RolesEntity> get DataList;
/// Create a copy of PersonneladdState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PersonneladdStateCopyWith<PersonneladdState> get copyWith => _$PersonneladdStateCopyWithImpl<PersonneladdState>(this as PersonneladdState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PersonneladdState&&(identical(other.isloading, isloading) || other.isloading == isloading)&&(identical(other.issuceess, issuceess) || other.issuceess == issuceess)&&(identical(other.isfailure, isfailure) || other.isfailure == isfailure)&&(identical(other.errormsg, errormsg) || other.errormsg == errormsg)&&(identical(other.Successmsg, Successmsg) || other.Successmsg == Successmsg)&&const DeepCollectionEquality().equals(other.DataList, DataList));
}


@override
int get hashCode => Object.hash(runtimeType,isloading,issuceess,isfailure,errormsg,Successmsg,const DeepCollectionEquality().hash(DataList));

@override
String toString() {
  return 'PersonneladdState(isloading: $isloading, issuceess: $issuceess, isfailure: $isfailure, errormsg: $errormsg, Successmsg: $Successmsg, DataList: $DataList)';
}


}

/// @nodoc
abstract mixin class $PersonneladdStateCopyWith<$Res>  {
  factory $PersonneladdStateCopyWith(PersonneladdState value, $Res Function(PersonneladdState) _then) = _$PersonneladdStateCopyWithImpl;
@useResult
$Res call({
 bool isloading, bool issuceess, bool isfailure, String errormsg, String Successmsg, List<RolesEntity> DataList
});




}
/// @nodoc
class _$PersonneladdStateCopyWithImpl<$Res>
    implements $PersonneladdStateCopyWith<$Res> {
  _$PersonneladdStateCopyWithImpl(this._self, this._then);

  final PersonneladdState _self;
  final $Res Function(PersonneladdState) _then;

/// Create a copy of PersonneladdState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isloading = null,Object? issuceess = null,Object? isfailure = null,Object? errormsg = null,Object? Successmsg = null,Object? DataList = null,}) {
  return _then(_self.copyWith(
isloading: null == isloading ? _self.isloading : isloading // ignore: cast_nullable_to_non_nullable
as bool,issuceess: null == issuceess ? _self.issuceess : issuceess // ignore: cast_nullable_to_non_nullable
as bool,isfailure: null == isfailure ? _self.isfailure : isfailure // ignore: cast_nullable_to_non_nullable
as bool,errormsg: null == errormsg ? _self.errormsg : errormsg // ignore: cast_nullable_to_non_nullable
as String,Successmsg: null == Successmsg ? _self.Successmsg : Successmsg // ignore: cast_nullable_to_non_nullable
as String,DataList: null == DataList ? _self.DataList : DataList // ignore: cast_nullable_to_non_nullable
as List<RolesEntity>,
  ));
}

}


/// Adds pattern-matching-related methods to [PersonneladdState].
extension PersonneladdStatePatterns on PersonneladdState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PersonneladdState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PersonneladdState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PersonneladdState value)  $default,){
final _that = this;
switch (_that) {
case _PersonneladdState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PersonneladdState value)?  $default,){
final _that = this;
switch (_that) {
case _PersonneladdState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isloading,  bool issuceess,  bool isfailure,  String errormsg,  String Successmsg,  List<RolesEntity> DataList)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PersonneladdState() when $default != null:
return $default(_that.isloading,_that.issuceess,_that.isfailure,_that.errormsg,_that.Successmsg,_that.DataList);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isloading,  bool issuceess,  bool isfailure,  String errormsg,  String Successmsg,  List<RolesEntity> DataList)  $default,) {final _that = this;
switch (_that) {
case _PersonneladdState():
return $default(_that.isloading,_that.issuceess,_that.isfailure,_that.errormsg,_that.Successmsg,_that.DataList);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isloading,  bool issuceess,  bool isfailure,  String errormsg,  String Successmsg,  List<RolesEntity> DataList)?  $default,) {final _that = this;
switch (_that) {
case _PersonneladdState() when $default != null:
return $default(_that.isloading,_that.issuceess,_that.isfailure,_that.errormsg,_that.Successmsg,_that.DataList);case _:
  return null;

}
}

}

/// @nodoc


class _PersonneladdState implements PersonneladdState {
  const _PersonneladdState({this.isloading = false, this.issuceess = false, this.isfailure = false, this.errormsg = '', this.Successmsg = '', final  List<RolesEntity> DataList = const []}): _DataList = DataList;
  

@override@JsonKey() final  bool isloading;
@override@JsonKey() final  bool issuceess;
@override@JsonKey() final  bool isfailure;
@override@JsonKey() final  String errormsg;
@override@JsonKey() final  String Successmsg;
 final  List<RolesEntity> _DataList;
@override@JsonKey() List<RolesEntity> get DataList {
  if (_DataList is EqualUnmodifiableListView) return _DataList;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_DataList);
}


/// Create a copy of PersonneladdState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PersonneladdStateCopyWith<_PersonneladdState> get copyWith => __$PersonneladdStateCopyWithImpl<_PersonneladdState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PersonneladdState&&(identical(other.isloading, isloading) || other.isloading == isloading)&&(identical(other.issuceess, issuceess) || other.issuceess == issuceess)&&(identical(other.isfailure, isfailure) || other.isfailure == isfailure)&&(identical(other.errormsg, errormsg) || other.errormsg == errormsg)&&(identical(other.Successmsg, Successmsg) || other.Successmsg == Successmsg)&&const DeepCollectionEquality().equals(other._DataList, _DataList));
}


@override
int get hashCode => Object.hash(runtimeType,isloading,issuceess,isfailure,errormsg,Successmsg,const DeepCollectionEquality().hash(_DataList));

@override
String toString() {
  return 'PersonneladdState(isloading: $isloading, issuceess: $issuceess, isfailure: $isfailure, errormsg: $errormsg, Successmsg: $Successmsg, DataList: $DataList)';
}


}

/// @nodoc
abstract mixin class _$PersonneladdStateCopyWith<$Res> implements $PersonneladdStateCopyWith<$Res> {
  factory _$PersonneladdStateCopyWith(_PersonneladdState value, $Res Function(_PersonneladdState) _then) = __$PersonneladdStateCopyWithImpl;
@override @useResult
$Res call({
 bool isloading, bool issuceess, bool isfailure, String errormsg, String Successmsg, List<RolesEntity> DataList
});




}
/// @nodoc
class __$PersonneladdStateCopyWithImpl<$Res>
    implements _$PersonneladdStateCopyWith<$Res> {
  __$PersonneladdStateCopyWithImpl(this._self, this._then);

  final _PersonneladdState _self;
  final $Res Function(_PersonneladdState) _then;

/// Create a copy of PersonneladdState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isloading = null,Object? issuceess = null,Object? isfailure = null,Object? errormsg = null,Object? Successmsg = null,Object? DataList = null,}) {
  return _then(_PersonneladdState(
isloading: null == isloading ? _self.isloading : isloading // ignore: cast_nullable_to_non_nullable
as bool,issuceess: null == issuceess ? _self.issuceess : issuceess // ignore: cast_nullable_to_non_nullable
as bool,isfailure: null == isfailure ? _self.isfailure : isfailure // ignore: cast_nullable_to_non_nullable
as bool,errormsg: null == errormsg ? _self.errormsg : errormsg // ignore: cast_nullable_to_non_nullable
as String,Successmsg: null == Successmsg ? _self.Successmsg : Successmsg // ignore: cast_nullable_to_non_nullable
as String,DataList: null == DataList ? _self._DataList : DataList // ignore: cast_nullable_to_non_nullable
as List<RolesEntity>,
  ));
}


}

// dart format on
