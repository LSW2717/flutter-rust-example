// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'simple.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ConvertError {

 String get field0;
/// Create a copy of ConvertError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConvertErrorCopyWith<ConvertError> get copyWith => _$ConvertErrorCopyWithImpl<ConvertError>(this as ConvertError, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConvertError&&(identical(other.field0, field0) || other.field0 == field0));
}


@override
int get hashCode => Object.hash(runtimeType,field0);

@override
String toString() {
  return 'ConvertError(field0: $field0)';
}


}

/// @nodoc
abstract mixin class $ConvertErrorCopyWith<$Res>  {
  factory $ConvertErrorCopyWith(ConvertError value, $Res Function(ConvertError) _then) = _$ConvertErrorCopyWithImpl;
@useResult
$Res call({
 String field0
});




}
/// @nodoc
class _$ConvertErrorCopyWithImpl<$Res>
    implements $ConvertErrorCopyWith<$Res> {
  _$ConvertErrorCopyWithImpl(this._self, this._then);

  final ConvertError _self;
  final $Res Function(ConvertError) _then;

/// Create a copy of ConvertError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? field0 = null,}) {
  return _then(_self.copyWith(
field0: null == field0 ? _self.field0 : field0 // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ConvertError].
extension ConvertErrorPatterns on ConvertError {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ConvertError_Decode value)?  decode,TResult Function( ConvertError_Encode value)?  encode,TResult Function( ConvertError_Invalid value)?  invalid,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ConvertError_Decode() when decode != null:
return decode(_that);case ConvertError_Encode() when encode != null:
return encode(_that);case ConvertError_Invalid() when invalid != null:
return invalid(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ConvertError_Decode value)  decode,required TResult Function( ConvertError_Encode value)  encode,required TResult Function( ConvertError_Invalid value)  invalid,}){
final _that = this;
switch (_that) {
case ConvertError_Decode():
return decode(_that);case ConvertError_Encode():
return encode(_that);case ConvertError_Invalid():
return invalid(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ConvertError_Decode value)?  decode,TResult? Function( ConvertError_Encode value)?  encode,TResult? Function( ConvertError_Invalid value)?  invalid,}){
final _that = this;
switch (_that) {
case ConvertError_Decode() when decode != null:
return decode(_that);case ConvertError_Encode() when encode != null:
return encode(_that);case ConvertError_Invalid() when invalid != null:
return invalid(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String field0)?  decode,TResult Function( String field0)?  encode,TResult Function( String field0)?  invalid,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ConvertError_Decode() when decode != null:
return decode(_that.field0);case ConvertError_Encode() when encode != null:
return encode(_that.field0);case ConvertError_Invalid() when invalid != null:
return invalid(_that.field0);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String field0)  decode,required TResult Function( String field0)  encode,required TResult Function( String field0)  invalid,}) {final _that = this;
switch (_that) {
case ConvertError_Decode():
return decode(_that.field0);case ConvertError_Encode():
return encode(_that.field0);case ConvertError_Invalid():
return invalid(_that.field0);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String field0)?  decode,TResult? Function( String field0)?  encode,TResult? Function( String field0)?  invalid,}) {final _that = this;
switch (_that) {
case ConvertError_Decode() when decode != null:
return decode(_that.field0);case ConvertError_Encode() when encode != null:
return encode(_that.field0);case ConvertError_Invalid() when invalid != null:
return invalid(_that.field0);case _:
  return null;

}
}

}

/// @nodoc


class ConvertError_Decode extends ConvertError {
  const ConvertError_Decode(this.field0): super._();
  

@override final  String field0;

/// Create a copy of ConvertError
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConvertError_DecodeCopyWith<ConvertError_Decode> get copyWith => _$ConvertError_DecodeCopyWithImpl<ConvertError_Decode>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConvertError_Decode&&(identical(other.field0, field0) || other.field0 == field0));
}


@override
int get hashCode => Object.hash(runtimeType,field0);

@override
String toString() {
  return 'ConvertError.decode(field0: $field0)';
}


}

/// @nodoc
abstract mixin class $ConvertError_DecodeCopyWith<$Res> implements $ConvertErrorCopyWith<$Res> {
  factory $ConvertError_DecodeCopyWith(ConvertError_Decode value, $Res Function(ConvertError_Decode) _then) = _$ConvertError_DecodeCopyWithImpl;
@override @useResult
$Res call({
 String field0
});




}
/// @nodoc
class _$ConvertError_DecodeCopyWithImpl<$Res>
    implements $ConvertError_DecodeCopyWith<$Res> {
  _$ConvertError_DecodeCopyWithImpl(this._self, this._then);

  final ConvertError_Decode _self;
  final $Res Function(ConvertError_Decode) _then;

/// Create a copy of ConvertError
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? field0 = null,}) {
  return _then(ConvertError_Decode(
null == field0 ? _self.field0 : field0 // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ConvertError_Encode extends ConvertError {
  const ConvertError_Encode(this.field0): super._();
  

@override final  String field0;

/// Create a copy of ConvertError
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConvertError_EncodeCopyWith<ConvertError_Encode> get copyWith => _$ConvertError_EncodeCopyWithImpl<ConvertError_Encode>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConvertError_Encode&&(identical(other.field0, field0) || other.field0 == field0));
}


@override
int get hashCode => Object.hash(runtimeType,field0);

@override
String toString() {
  return 'ConvertError.encode(field0: $field0)';
}


}

/// @nodoc
abstract mixin class $ConvertError_EncodeCopyWith<$Res> implements $ConvertErrorCopyWith<$Res> {
  factory $ConvertError_EncodeCopyWith(ConvertError_Encode value, $Res Function(ConvertError_Encode) _then) = _$ConvertError_EncodeCopyWithImpl;
@override @useResult
$Res call({
 String field0
});




}
/// @nodoc
class _$ConvertError_EncodeCopyWithImpl<$Res>
    implements $ConvertError_EncodeCopyWith<$Res> {
  _$ConvertError_EncodeCopyWithImpl(this._self, this._then);

  final ConvertError_Encode _self;
  final $Res Function(ConvertError_Encode) _then;

/// Create a copy of ConvertError
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? field0 = null,}) {
  return _then(ConvertError_Encode(
null == field0 ? _self.field0 : field0 // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ConvertError_Invalid extends ConvertError {
  const ConvertError_Invalid(this.field0): super._();
  

@override final  String field0;

/// Create a copy of ConvertError
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConvertError_InvalidCopyWith<ConvertError_Invalid> get copyWith => _$ConvertError_InvalidCopyWithImpl<ConvertError_Invalid>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConvertError_Invalid&&(identical(other.field0, field0) || other.field0 == field0));
}


@override
int get hashCode => Object.hash(runtimeType,field0);

@override
String toString() {
  return 'ConvertError.invalid(field0: $field0)';
}


}

/// @nodoc
abstract mixin class $ConvertError_InvalidCopyWith<$Res> implements $ConvertErrorCopyWith<$Res> {
  factory $ConvertError_InvalidCopyWith(ConvertError_Invalid value, $Res Function(ConvertError_Invalid) _then) = _$ConvertError_InvalidCopyWithImpl;
@override @useResult
$Res call({
 String field0
});




}
/// @nodoc
class _$ConvertError_InvalidCopyWithImpl<$Res>
    implements $ConvertError_InvalidCopyWith<$Res> {
  _$ConvertError_InvalidCopyWithImpl(this._self, this._then);

  final ConvertError_Invalid _self;
  final $Res Function(ConvertError_Invalid) _then;

/// Create a copy of ConvertError
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? field0 = null,}) {
  return _then(ConvertError_Invalid(
null == field0 ? _self.field0 : field0 // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
