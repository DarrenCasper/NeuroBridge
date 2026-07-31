// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'child_profile.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ChildProfile {

 String get id; String get name; int get age; String get avatarEmoji; String get diagnosisNote; String get therapySchedule;
/// Create a copy of ChildProfile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChildProfileCopyWith<ChildProfile> get copyWith => _$ChildProfileCopyWithImpl<ChildProfile>(this as ChildProfile, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChildProfile&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.age, age) || other.age == age)&&(identical(other.avatarEmoji, avatarEmoji) || other.avatarEmoji == avatarEmoji)&&(identical(other.diagnosisNote, diagnosisNote) || other.diagnosisNote == diagnosisNote)&&(identical(other.therapySchedule, therapySchedule) || other.therapySchedule == therapySchedule));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,age,avatarEmoji,diagnosisNote,therapySchedule);

@override
String toString() {
  return 'ChildProfile(id: $id, name: $name, age: $age, avatarEmoji: $avatarEmoji, diagnosisNote: $diagnosisNote, therapySchedule: $therapySchedule)';
}


}

/// @nodoc
abstract mixin class $ChildProfileCopyWith<$Res>  {
  factory $ChildProfileCopyWith(ChildProfile value, $Res Function(ChildProfile) _then) = _$ChildProfileCopyWithImpl;
@useResult
$Res call({
 String id, String name, int age, String avatarEmoji, String diagnosisNote, String therapySchedule
});




}
/// @nodoc
class _$ChildProfileCopyWithImpl<$Res>
    implements $ChildProfileCopyWith<$Res> {
  _$ChildProfileCopyWithImpl(this._self, this._then);

  final ChildProfile _self;
  final $Res Function(ChildProfile) _then;

/// Create a copy of ChildProfile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? age = null,Object? avatarEmoji = null,Object? diagnosisNote = null,Object? therapySchedule = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,age: null == age ? _self.age : age // ignore: cast_nullable_to_non_nullable
as int,avatarEmoji: null == avatarEmoji ? _self.avatarEmoji : avatarEmoji // ignore: cast_nullable_to_non_nullable
as String,diagnosisNote: null == diagnosisNote ? _self.diagnosisNote : diagnosisNote // ignore: cast_nullable_to_non_nullable
as String,therapySchedule: null == therapySchedule ? _self.therapySchedule : therapySchedule // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ChildProfile].
extension ChildProfilePatterns on ChildProfile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChildProfile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChildProfile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChildProfile value)  $default,){
final _that = this;
switch (_that) {
case _ChildProfile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChildProfile value)?  $default,){
final _that = this;
switch (_that) {
case _ChildProfile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  int age,  String avatarEmoji,  String diagnosisNote,  String therapySchedule)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChildProfile() when $default != null:
return $default(_that.id,_that.name,_that.age,_that.avatarEmoji,_that.diagnosisNote,_that.therapySchedule);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  int age,  String avatarEmoji,  String diagnosisNote,  String therapySchedule)  $default,) {final _that = this;
switch (_that) {
case _ChildProfile():
return $default(_that.id,_that.name,_that.age,_that.avatarEmoji,_that.diagnosisNote,_that.therapySchedule);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  int age,  String avatarEmoji,  String diagnosisNote,  String therapySchedule)?  $default,) {final _that = this;
switch (_that) {
case _ChildProfile() when $default != null:
return $default(_that.id,_that.name,_that.age,_that.avatarEmoji,_that.diagnosisNote,_that.therapySchedule);case _:
  return null;

}
}

}

/// @nodoc


class _ChildProfile implements ChildProfile {
  const _ChildProfile({required this.id, required this.name, required this.age, required this.avatarEmoji, required this.diagnosisNote, required this.therapySchedule});
  

@override final  String id;
@override final  String name;
@override final  int age;
@override final  String avatarEmoji;
@override final  String diagnosisNote;
@override final  String therapySchedule;

/// Create a copy of ChildProfile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChildProfileCopyWith<_ChildProfile> get copyWith => __$ChildProfileCopyWithImpl<_ChildProfile>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChildProfile&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.age, age) || other.age == age)&&(identical(other.avatarEmoji, avatarEmoji) || other.avatarEmoji == avatarEmoji)&&(identical(other.diagnosisNote, diagnosisNote) || other.diagnosisNote == diagnosisNote)&&(identical(other.therapySchedule, therapySchedule) || other.therapySchedule == therapySchedule));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,age,avatarEmoji,diagnosisNote,therapySchedule);

@override
String toString() {
  return 'ChildProfile(id: $id, name: $name, age: $age, avatarEmoji: $avatarEmoji, diagnosisNote: $diagnosisNote, therapySchedule: $therapySchedule)';
}


}

/// @nodoc
abstract mixin class _$ChildProfileCopyWith<$Res> implements $ChildProfileCopyWith<$Res> {
  factory _$ChildProfileCopyWith(_ChildProfile value, $Res Function(_ChildProfile) _then) = __$ChildProfileCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, int age, String avatarEmoji, String diagnosisNote, String therapySchedule
});




}
/// @nodoc
class __$ChildProfileCopyWithImpl<$Res>
    implements _$ChildProfileCopyWith<$Res> {
  __$ChildProfileCopyWithImpl(this._self, this._then);

  final _ChildProfile _self;
  final $Res Function(_ChildProfile) _then;

/// Create a copy of ChildProfile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? age = null,Object? avatarEmoji = null,Object? diagnosisNote = null,Object? therapySchedule = null,}) {
  return _then(_ChildProfile(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,age: null == age ? _self.age : age // ignore: cast_nullable_to_non_nullable
as int,avatarEmoji: null == avatarEmoji ? _self.avatarEmoji : avatarEmoji // ignore: cast_nullable_to_non_nullable
as String,diagnosisNote: null == diagnosisNote ? _self.diagnosisNote : diagnosisNote // ignore: cast_nullable_to_non_nullable
as String,therapySchedule: null == therapySchedule ? _self.therapySchedule : therapySchedule // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
