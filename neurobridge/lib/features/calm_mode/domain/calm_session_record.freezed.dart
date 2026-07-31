// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'calm_session_record.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CalmSessionRecord {

 String get id; String get childId; String get activityId; EffectivenessRating get rating; DateTime get timestamp;
/// Create a copy of CalmSessionRecord
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CalmSessionRecordCopyWith<CalmSessionRecord> get copyWith => _$CalmSessionRecordCopyWithImpl<CalmSessionRecord>(this as CalmSessionRecord, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CalmSessionRecord&&(identical(other.id, id) || other.id == id)&&(identical(other.childId, childId) || other.childId == childId)&&(identical(other.activityId, activityId) || other.activityId == activityId)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp));
}


@override
int get hashCode => Object.hash(runtimeType,id,childId,activityId,rating,timestamp);

@override
String toString() {
  return 'CalmSessionRecord(id: $id, childId: $childId, activityId: $activityId, rating: $rating, timestamp: $timestamp)';
}


}

/// @nodoc
abstract mixin class $CalmSessionRecordCopyWith<$Res>  {
  factory $CalmSessionRecordCopyWith(CalmSessionRecord value, $Res Function(CalmSessionRecord) _then) = _$CalmSessionRecordCopyWithImpl;
@useResult
$Res call({
 String id, String childId, String activityId, EffectivenessRating rating, DateTime timestamp
});




}
/// @nodoc
class _$CalmSessionRecordCopyWithImpl<$Res>
    implements $CalmSessionRecordCopyWith<$Res> {
  _$CalmSessionRecordCopyWithImpl(this._self, this._then);

  final CalmSessionRecord _self;
  final $Res Function(CalmSessionRecord) _then;

/// Create a copy of CalmSessionRecord
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? childId = null,Object? activityId = null,Object? rating = null,Object? timestamp = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,childId: null == childId ? _self.childId : childId // ignore: cast_nullable_to_non_nullable
as String,activityId: null == activityId ? _self.activityId : activityId // ignore: cast_nullable_to_non_nullable
as String,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as EffectivenessRating,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [CalmSessionRecord].
extension CalmSessionRecordPatterns on CalmSessionRecord {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CalmSessionRecord value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CalmSessionRecord() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CalmSessionRecord value)  $default,){
final _that = this;
switch (_that) {
case _CalmSessionRecord():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CalmSessionRecord value)?  $default,){
final _that = this;
switch (_that) {
case _CalmSessionRecord() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String childId,  String activityId,  EffectivenessRating rating,  DateTime timestamp)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CalmSessionRecord() when $default != null:
return $default(_that.id,_that.childId,_that.activityId,_that.rating,_that.timestamp);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String childId,  String activityId,  EffectivenessRating rating,  DateTime timestamp)  $default,) {final _that = this;
switch (_that) {
case _CalmSessionRecord():
return $default(_that.id,_that.childId,_that.activityId,_that.rating,_that.timestamp);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String childId,  String activityId,  EffectivenessRating rating,  DateTime timestamp)?  $default,) {final _that = this;
switch (_that) {
case _CalmSessionRecord() when $default != null:
return $default(_that.id,_that.childId,_that.activityId,_that.rating,_that.timestamp);case _:
  return null;

}
}

}

/// @nodoc


class _CalmSessionRecord implements CalmSessionRecord {
  const _CalmSessionRecord({required this.id, required this.childId, required this.activityId, required this.rating, required this.timestamp});
  

@override final  String id;
@override final  String childId;
@override final  String activityId;
@override final  EffectivenessRating rating;
@override final  DateTime timestamp;

/// Create a copy of CalmSessionRecord
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CalmSessionRecordCopyWith<_CalmSessionRecord> get copyWith => __$CalmSessionRecordCopyWithImpl<_CalmSessionRecord>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CalmSessionRecord&&(identical(other.id, id) || other.id == id)&&(identical(other.childId, childId) || other.childId == childId)&&(identical(other.activityId, activityId) || other.activityId == activityId)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp));
}


@override
int get hashCode => Object.hash(runtimeType,id,childId,activityId,rating,timestamp);

@override
String toString() {
  return 'CalmSessionRecord(id: $id, childId: $childId, activityId: $activityId, rating: $rating, timestamp: $timestamp)';
}


}

/// @nodoc
abstract mixin class _$CalmSessionRecordCopyWith<$Res> implements $CalmSessionRecordCopyWith<$Res> {
  factory _$CalmSessionRecordCopyWith(_CalmSessionRecord value, $Res Function(_CalmSessionRecord) _then) = __$CalmSessionRecordCopyWithImpl;
@override @useResult
$Res call({
 String id, String childId, String activityId, EffectivenessRating rating, DateTime timestamp
});




}
/// @nodoc
class __$CalmSessionRecordCopyWithImpl<$Res>
    implements _$CalmSessionRecordCopyWith<$Res> {
  __$CalmSessionRecordCopyWithImpl(this._self, this._then);

  final _CalmSessionRecord _self;
  final $Res Function(_CalmSessionRecord) _then;

/// Create a copy of CalmSessionRecord
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? childId = null,Object? activityId = null,Object? rating = null,Object? timestamp = null,}) {
  return _then(_CalmSessionRecord(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,childId: null == childId ? _self.childId : childId // ignore: cast_nullable_to_non_nullable
as String,activityId: null == activityId ? _self.activityId : activityId // ignore: cast_nullable_to_non_nullable
as String,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as EffectivenessRating,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
