// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'journal_entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$JournalEntry {

 String get id; String get childId; EmotionKind get kind; DateTime get timestamp; List<String> get contextTags; String get description; String get trigger; String get whatTried; String get authorId; String get authorName; CaregiverRole get authorRole; EffectivenessRating? get effectiveness; bool get hasPhoto;
/// Create a copy of JournalEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JournalEntryCopyWith<JournalEntry> get copyWith => _$JournalEntryCopyWithImpl<JournalEntry>(this as JournalEntry, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JournalEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.childId, childId) || other.childId == childId)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp)&&const DeepCollectionEquality().equals(other.contextTags, contextTags)&&(identical(other.description, description) || other.description == description)&&(identical(other.trigger, trigger) || other.trigger == trigger)&&(identical(other.whatTried, whatTried) || other.whatTried == whatTried)&&(identical(other.authorId, authorId) || other.authorId == authorId)&&(identical(other.authorName, authorName) || other.authorName == authorName)&&(identical(other.authorRole, authorRole) || other.authorRole == authorRole)&&(identical(other.effectiveness, effectiveness) || other.effectiveness == effectiveness)&&(identical(other.hasPhoto, hasPhoto) || other.hasPhoto == hasPhoto));
}


@override
int get hashCode => Object.hash(runtimeType,id,childId,kind,timestamp,const DeepCollectionEquality().hash(contextTags),description,trigger,whatTried,authorId,authorName,authorRole,effectiveness,hasPhoto);

@override
String toString() {
  return 'JournalEntry(id: $id, childId: $childId, kind: $kind, timestamp: $timestamp, contextTags: $contextTags, description: $description, trigger: $trigger, whatTried: $whatTried, authorId: $authorId, authorName: $authorName, authorRole: $authorRole, effectiveness: $effectiveness, hasPhoto: $hasPhoto)';
}


}

/// @nodoc
abstract mixin class $JournalEntryCopyWith<$Res>  {
  factory $JournalEntryCopyWith(JournalEntry value, $Res Function(JournalEntry) _then) = _$JournalEntryCopyWithImpl;
@useResult
$Res call({
 String id, String childId, EmotionKind kind, DateTime timestamp, List<String> contextTags, String description, String trigger, String whatTried, String authorId, String authorName, CaregiverRole authorRole, EffectivenessRating? effectiveness, bool hasPhoto
});




}
/// @nodoc
class _$JournalEntryCopyWithImpl<$Res>
    implements $JournalEntryCopyWith<$Res> {
  _$JournalEntryCopyWithImpl(this._self, this._then);

  final JournalEntry _self;
  final $Res Function(JournalEntry) _then;

/// Create a copy of JournalEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? childId = null,Object? kind = null,Object? timestamp = null,Object? contextTags = null,Object? description = null,Object? trigger = null,Object? whatTried = null,Object? authorId = null,Object? authorName = null,Object? authorRole = null,Object? effectiveness = freezed,Object? hasPhoto = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,childId: null == childId ? _self.childId : childId // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as EmotionKind,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,contextTags: null == contextTags ? _self.contextTags : contextTags // ignore: cast_nullable_to_non_nullable
as List<String>,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,trigger: null == trigger ? _self.trigger : trigger // ignore: cast_nullable_to_non_nullable
as String,whatTried: null == whatTried ? _self.whatTried : whatTried // ignore: cast_nullable_to_non_nullable
as String,authorId: null == authorId ? _self.authorId : authorId // ignore: cast_nullable_to_non_nullable
as String,authorName: null == authorName ? _self.authorName : authorName // ignore: cast_nullable_to_non_nullable
as String,authorRole: null == authorRole ? _self.authorRole : authorRole // ignore: cast_nullable_to_non_nullable
as CaregiverRole,effectiveness: freezed == effectiveness ? _self.effectiveness : effectiveness // ignore: cast_nullable_to_non_nullable
as EffectivenessRating?,hasPhoto: null == hasPhoto ? _self.hasPhoto : hasPhoto // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [JournalEntry].
extension JournalEntryPatterns on JournalEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JournalEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JournalEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JournalEntry value)  $default,){
final _that = this;
switch (_that) {
case _JournalEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JournalEntry value)?  $default,){
final _that = this;
switch (_that) {
case _JournalEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String childId,  EmotionKind kind,  DateTime timestamp,  List<String> contextTags,  String description,  String trigger,  String whatTried,  String authorId,  String authorName,  CaregiverRole authorRole,  EffectivenessRating? effectiveness,  bool hasPhoto)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _JournalEntry() when $default != null:
return $default(_that.id,_that.childId,_that.kind,_that.timestamp,_that.contextTags,_that.description,_that.trigger,_that.whatTried,_that.authorId,_that.authorName,_that.authorRole,_that.effectiveness,_that.hasPhoto);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String childId,  EmotionKind kind,  DateTime timestamp,  List<String> contextTags,  String description,  String trigger,  String whatTried,  String authorId,  String authorName,  CaregiverRole authorRole,  EffectivenessRating? effectiveness,  bool hasPhoto)  $default,) {final _that = this;
switch (_that) {
case _JournalEntry():
return $default(_that.id,_that.childId,_that.kind,_that.timestamp,_that.contextTags,_that.description,_that.trigger,_that.whatTried,_that.authorId,_that.authorName,_that.authorRole,_that.effectiveness,_that.hasPhoto);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String childId,  EmotionKind kind,  DateTime timestamp,  List<String> contextTags,  String description,  String trigger,  String whatTried,  String authorId,  String authorName,  CaregiverRole authorRole,  EffectivenessRating? effectiveness,  bool hasPhoto)?  $default,) {final _that = this;
switch (_that) {
case _JournalEntry() when $default != null:
return $default(_that.id,_that.childId,_that.kind,_that.timestamp,_that.contextTags,_that.description,_that.trigger,_that.whatTried,_that.authorId,_that.authorName,_that.authorRole,_that.effectiveness,_that.hasPhoto);case _:
  return null;

}
}

}

/// @nodoc


class _JournalEntry implements JournalEntry {
  const _JournalEntry({required this.id, required this.childId, required this.kind, required this.timestamp, required final  List<String> contextTags, required this.description, required this.trigger, required this.whatTried, required this.authorId, required this.authorName, required this.authorRole, this.effectiveness, this.hasPhoto = false}): _contextTags = contextTags;
  

@override final  String id;
@override final  String childId;
@override final  EmotionKind kind;
@override final  DateTime timestamp;
 final  List<String> _contextTags;
@override List<String> get contextTags {
  if (_contextTags is EqualUnmodifiableListView) return _contextTags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_contextTags);
}

@override final  String description;
@override final  String trigger;
@override final  String whatTried;
@override final  String authorId;
@override final  String authorName;
@override final  CaregiverRole authorRole;
@override final  EffectivenessRating? effectiveness;
@override@JsonKey() final  bool hasPhoto;

/// Create a copy of JournalEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JournalEntryCopyWith<_JournalEntry> get copyWith => __$JournalEntryCopyWithImpl<_JournalEntry>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _JournalEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.childId, childId) || other.childId == childId)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp)&&const DeepCollectionEquality().equals(other._contextTags, _contextTags)&&(identical(other.description, description) || other.description == description)&&(identical(other.trigger, trigger) || other.trigger == trigger)&&(identical(other.whatTried, whatTried) || other.whatTried == whatTried)&&(identical(other.authorId, authorId) || other.authorId == authorId)&&(identical(other.authorName, authorName) || other.authorName == authorName)&&(identical(other.authorRole, authorRole) || other.authorRole == authorRole)&&(identical(other.effectiveness, effectiveness) || other.effectiveness == effectiveness)&&(identical(other.hasPhoto, hasPhoto) || other.hasPhoto == hasPhoto));
}


@override
int get hashCode => Object.hash(runtimeType,id,childId,kind,timestamp,const DeepCollectionEquality().hash(_contextTags),description,trigger,whatTried,authorId,authorName,authorRole,effectiveness,hasPhoto);

@override
String toString() {
  return 'JournalEntry(id: $id, childId: $childId, kind: $kind, timestamp: $timestamp, contextTags: $contextTags, description: $description, trigger: $trigger, whatTried: $whatTried, authorId: $authorId, authorName: $authorName, authorRole: $authorRole, effectiveness: $effectiveness, hasPhoto: $hasPhoto)';
}


}

/// @nodoc
abstract mixin class _$JournalEntryCopyWith<$Res> implements $JournalEntryCopyWith<$Res> {
  factory _$JournalEntryCopyWith(_JournalEntry value, $Res Function(_JournalEntry) _then) = __$JournalEntryCopyWithImpl;
@override @useResult
$Res call({
 String id, String childId, EmotionKind kind, DateTime timestamp, List<String> contextTags, String description, String trigger, String whatTried, String authorId, String authorName, CaregiverRole authorRole, EffectivenessRating? effectiveness, bool hasPhoto
});




}
/// @nodoc
class __$JournalEntryCopyWithImpl<$Res>
    implements _$JournalEntryCopyWith<$Res> {
  __$JournalEntryCopyWithImpl(this._self, this._then);

  final _JournalEntry _self;
  final $Res Function(_JournalEntry) _then;

/// Create a copy of JournalEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? childId = null,Object? kind = null,Object? timestamp = null,Object? contextTags = null,Object? description = null,Object? trigger = null,Object? whatTried = null,Object? authorId = null,Object? authorName = null,Object? authorRole = null,Object? effectiveness = freezed,Object? hasPhoto = null,}) {
  return _then(_JournalEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,childId: null == childId ? _self.childId : childId // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as EmotionKind,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,contextTags: null == contextTags ? _self._contextTags : contextTags // ignore: cast_nullable_to_non_nullable
as List<String>,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,trigger: null == trigger ? _self.trigger : trigger // ignore: cast_nullable_to_non_nullable
as String,whatTried: null == whatTried ? _self.whatTried : whatTried // ignore: cast_nullable_to_non_nullable
as String,authorId: null == authorId ? _self.authorId : authorId // ignore: cast_nullable_to_non_nullable
as String,authorName: null == authorName ? _self.authorName : authorName // ignore: cast_nullable_to_non_nullable
as String,authorRole: null == authorRole ? _self.authorRole : authorRole // ignore: cast_nullable_to_non_nullable
as CaregiverRole,effectiveness: freezed == effectiveness ? _self.effectiveness : effectiveness // ignore: cast_nullable_to_non_nullable
as EffectivenessRating?,hasPhoto: null == hasPhoto ? _self.hasPhoto : hasPhoto // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
