// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'drink.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Drink {

 String get idDrink; String get strDrink; String get strDrinkThumb;
/// Create a copy of Drink
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DrinkCopyWith<Drink> get copyWith => _$DrinkCopyWithImpl<Drink>(this as Drink, _$identity);

  /// Serializes this Drink to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Drink&&(identical(other.idDrink, idDrink) || other.idDrink == idDrink)&&(identical(other.strDrink, strDrink) || other.strDrink == strDrink)&&(identical(other.strDrinkThumb, strDrinkThumb) || other.strDrinkThumb == strDrinkThumb));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,idDrink,strDrink,strDrinkThumb);

@override
String toString() {
  return 'Drink(idDrink: $idDrink, strDrink: $strDrink, strDrinkThumb: $strDrinkThumb)';
}


}

/// @nodoc
abstract mixin class $DrinkCopyWith<$Res>  {
  factory $DrinkCopyWith(Drink value, $Res Function(Drink) _then) = _$DrinkCopyWithImpl;
@useResult
$Res call({
 String idDrink, String strDrink, String strDrinkThumb
});




}
/// @nodoc
class _$DrinkCopyWithImpl<$Res>
    implements $DrinkCopyWith<$Res> {
  _$DrinkCopyWithImpl(this._self, this._then);

  final Drink _self;
  final $Res Function(Drink) _then;

/// Create a copy of Drink
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? idDrink = null,Object? strDrink = null,Object? strDrinkThumb = null,}) {
  return _then(Drink(
idDrink: null == idDrink ? _self.idDrink : idDrink // ignore: cast_nullable_to_non_nullable
as String,strDrink: null == strDrink ? _self.strDrink : strDrink // ignore: cast_nullable_to_non_nullable
as String,strDrinkThumb: null == strDrinkThumb ? _self.strDrinkThumb : strDrinkThumb // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Drink].
extension DrinkPatterns on Drink {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Drink value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Drink() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Drink value)  $default,){
final _that = this;
switch (_that) {
case _Drink():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Drink value)?  $default,){
final _that = this;
switch (_that) {
case _Drink() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String idDrink,  String strDrink,  String strDrinkThumb)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Drink() when $default != null:
return $default(_that.idDrink,_that.strDrink,_that.strDrinkThumb);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String idDrink,  String strDrink,  String strDrinkThumb)  $default,) {final _that = this;
switch (_that) {
case _Drink():
return $default(_that.idDrink,_that.strDrink,_that.strDrinkThumb);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String idDrink,  String strDrink,  String strDrinkThumb)?  $default,) {final _that = this;
switch (_that) {
case _Drink() when $default != null:
return $default(_that.idDrink,_that.strDrink,_that.strDrinkThumb);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Drink implements Drink {
  const _Drink({required this.idDrink, required this.strDrink, required this.strDrinkThumb});
  factory _Drink.fromJson(Map<String, dynamic> json) => _$DrinkFromJson(json);

@override final  String idDrink;
@override final  String strDrink;
@override final  String strDrinkThumb;

/// Create a copy of Drink
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DrinkCopyWith<_Drink> get copyWith => __$DrinkCopyWithImpl<_Drink>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DrinkToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Drink&&(identical(other.idDrink, idDrink) || other.idDrink == idDrink)&&(identical(other.strDrink, strDrink) || other.strDrink == strDrink)&&(identical(other.strDrinkThumb, strDrinkThumb) || other.strDrinkThumb == strDrinkThumb));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,idDrink,strDrink,strDrinkThumb);

@override
String toString() {
  return 'Drink(idDrink: $idDrink, strDrink: $strDrink, strDrinkThumb: $strDrinkThumb)';
}


}

/// @nodoc
abstract mixin class _$DrinkCopyWith<$Res> implements $DrinkCopyWith<$Res> {
  factory _$DrinkCopyWith(_Drink value, $Res Function(_Drink) _then) = __$DrinkCopyWithImpl;
@override @useResult
$Res call({
 String idDrink, String strDrink, String strDrinkThumb
});




}
/// @nodoc
class __$DrinkCopyWithImpl<$Res>
    implements _$DrinkCopyWith<$Res> {
  __$DrinkCopyWithImpl(this._self, this._then);

  final _Drink _self;
  final $Res Function(_Drink) _then;

/// Create a copy of Drink
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? idDrink = null,Object? strDrink = null,Object? strDrinkThumb = null,}) {
  return _then(_Drink(
idDrink: null == idDrink ? _self.idDrink : idDrink // ignore: cast_nullable_to_non_nullable
as String,strDrink: null == strDrink ? _self.strDrink : strDrink // ignore: cast_nullable_to_non_nullable
as String,strDrinkThumb: null == strDrinkThumb ? _self.strDrinkThumb : strDrinkThumb // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
