// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'calm_activity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CalmActivity {

 String get id; String get name; int get durationMinutes; String get description; IconData get icon;
/// Create a copy of CalmActivity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CalmActivityCopyWith<CalmActivity> get copyWith => _$CalmActivityCopyWithImpl<CalmActivity>(this as CalmActivity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CalmActivity&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.durationMinutes, durationMinutes) || other.durationMinutes == durationMinutes)&&(identical(other.description, description) || other.description == description)&&(identical(other.icon, icon) || other.icon == icon));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,durationMinutes,description,icon);

@override
String toString() {
  return 'CalmActivity(id: $id, name: $name, durationMinutes: $durationMinutes, description: $description, icon: $icon)';
}


}

/// @nodoc
abstract mixin class $CalmActivityCopyWith<$Res>  {
  factory $CalmActivityCopyWith(CalmActivity value, $Res Function(CalmActivity) _then) = _$CalmActivityCopyWithImpl;
@useResult
$Res call({
 String id, String name, int durationMinutes, String description, IconData icon
});




}
/// @nodoc
class _$CalmActivityCopyWithImpl<$Res>
    implements $CalmActivityCopyWith<$Res> {
  _$CalmActivityCopyWithImpl(this._self, this._then);

  final CalmActivity _self;
  final $Res Function(CalmActivity) _then;

/// Create a copy of CalmActivity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? durationMinutes = null,Object? description = null,Object? icon = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,durationMinutes: null == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as IconData,
  ));
}

}


/// Adds pattern-matching-related methods to [CalmActivity].
extension CalmActivityPatterns on CalmActivity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CalmActivity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CalmActivity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CalmActivity value)  $default,){
final _that = this;
switch (_that) {
case _CalmActivity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CalmActivity value)?  $default,){
final _that = this;
switch (_that) {
case _CalmActivity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  int durationMinutes,  String description,  IconData icon)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CalmActivity() when $default != null:
return $default(_that.id,_that.name,_that.durationMinutes,_that.description,_that.icon);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  int durationMinutes,  String description,  IconData icon)  $default,) {final _that = this;
switch (_that) {
case _CalmActivity():
return $default(_that.id,_that.name,_that.durationMinutes,_that.description,_that.icon);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  int durationMinutes,  String description,  IconData icon)?  $default,) {final _that = this;
switch (_that) {
case _CalmActivity() when $default != null:
return $default(_that.id,_that.name,_that.durationMinutes,_that.description,_that.icon);case _:
  return null;

}
}

}

/// @nodoc


class _CalmActivity implements CalmActivity {
  const _CalmActivity({required this.id, required this.name, required this.durationMinutes, required this.description, required this.icon});
  

@override final  String id;
@override final  String name;
@override final  int durationMinutes;
@override final  String description;
@override final  IconData icon;

/// Create a copy of CalmActivity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CalmActivityCopyWith<_CalmActivity> get copyWith => __$CalmActivityCopyWithImpl<_CalmActivity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CalmActivity&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.durationMinutes, durationMinutes) || other.durationMinutes == durationMinutes)&&(identical(other.description, description) || other.description == description)&&(identical(other.icon, icon) || other.icon == icon));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,durationMinutes,description,icon);

@override
String toString() {
  return 'CalmActivity(id: $id, name: $name, durationMinutes: $durationMinutes, description: $description, icon: $icon)';
}


}

/// @nodoc
abstract mixin class _$CalmActivityCopyWith<$Res> implements $CalmActivityCopyWith<$Res> {
  factory _$CalmActivityCopyWith(_CalmActivity value, $Res Function(_CalmActivity) _then) = __$CalmActivityCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, int durationMinutes, String description, IconData icon
});




}
/// @nodoc
class __$CalmActivityCopyWithImpl<$Res>
    implements _$CalmActivityCopyWith<$Res> {
  __$CalmActivityCopyWithImpl(this._self, this._then);

  final _CalmActivity _self;
  final $Res Function(_CalmActivity) _then;

/// Create a copy of CalmActivity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? durationMinutes = null,Object? description = null,Object? icon = null,}) {
  return _then(_CalmActivity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,durationMinutes: null == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as IconData,
  ));
}


}

// dart format on
