// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'emotion_card.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EmotionCard {

 String get id; EmotionKind get kind; String get emoji; String get label; bool get isCustom;
/// Create a copy of EmotionCard
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EmotionCardCopyWith<EmotionCard> get copyWith => _$EmotionCardCopyWithImpl<EmotionCard>(this as EmotionCard, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmotionCard&&(identical(other.id, id) || other.id == id)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.emoji, emoji) || other.emoji == emoji)&&(identical(other.label, label) || other.label == label)&&(identical(other.isCustom, isCustom) || other.isCustom == isCustom));
}


@override
int get hashCode => Object.hash(runtimeType,id,kind,emoji,label,isCustom);

@override
String toString() {
  return 'EmotionCard(id: $id, kind: $kind, emoji: $emoji, label: $label, isCustom: $isCustom)';
}


}

/// @nodoc
abstract mixin class $EmotionCardCopyWith<$Res>  {
  factory $EmotionCardCopyWith(EmotionCard value, $Res Function(EmotionCard) _then) = _$EmotionCardCopyWithImpl;
@useResult
$Res call({
 String id, EmotionKind kind, String emoji, String label, bool isCustom
});




}
/// @nodoc
class _$EmotionCardCopyWithImpl<$Res>
    implements $EmotionCardCopyWith<$Res> {
  _$EmotionCardCopyWithImpl(this._self, this._then);

  final EmotionCard _self;
  final $Res Function(EmotionCard) _then;

/// Create a copy of EmotionCard
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? kind = null,Object? emoji = null,Object? label = null,Object? isCustom = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as EmotionKind,emoji: null == emoji ? _self.emoji : emoji // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,isCustom: null == isCustom ? _self.isCustom : isCustom // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [EmotionCard].
extension EmotionCardPatterns on EmotionCard {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EmotionCard value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EmotionCard() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EmotionCard value)  $default,){
final _that = this;
switch (_that) {
case _EmotionCard():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EmotionCard value)?  $default,){
final _that = this;
switch (_that) {
case _EmotionCard() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  EmotionKind kind,  String emoji,  String label,  bool isCustom)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EmotionCard() when $default != null:
return $default(_that.id,_that.kind,_that.emoji,_that.label,_that.isCustom);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  EmotionKind kind,  String emoji,  String label,  bool isCustom)  $default,) {final _that = this;
switch (_that) {
case _EmotionCard():
return $default(_that.id,_that.kind,_that.emoji,_that.label,_that.isCustom);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  EmotionKind kind,  String emoji,  String label,  bool isCustom)?  $default,) {final _that = this;
switch (_that) {
case _EmotionCard() when $default != null:
return $default(_that.id,_that.kind,_that.emoji,_that.label,_that.isCustom);case _:
  return null;

}
}

}

/// @nodoc


class _EmotionCard implements EmotionCard {
  const _EmotionCard({required this.id, required this.kind, required this.emoji, required this.label, this.isCustom = false});
  

@override final  String id;
@override final  EmotionKind kind;
@override final  String emoji;
@override final  String label;
@override@JsonKey() final  bool isCustom;

/// Create a copy of EmotionCard
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EmotionCardCopyWith<_EmotionCard> get copyWith => __$EmotionCardCopyWithImpl<_EmotionCard>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EmotionCard&&(identical(other.id, id) || other.id == id)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.emoji, emoji) || other.emoji == emoji)&&(identical(other.label, label) || other.label == label)&&(identical(other.isCustom, isCustom) || other.isCustom == isCustom));
}


@override
int get hashCode => Object.hash(runtimeType,id,kind,emoji,label,isCustom);

@override
String toString() {
  return 'EmotionCard(id: $id, kind: $kind, emoji: $emoji, label: $label, isCustom: $isCustom)';
}


}

/// @nodoc
abstract mixin class _$EmotionCardCopyWith<$Res> implements $EmotionCardCopyWith<$Res> {
  factory _$EmotionCardCopyWith(_EmotionCard value, $Res Function(_EmotionCard) _then) = __$EmotionCardCopyWithImpl;
@override @useResult
$Res call({
 String id, EmotionKind kind, String emoji, String label, bool isCustom
});




}
/// @nodoc
class __$EmotionCardCopyWithImpl<$Res>
    implements _$EmotionCardCopyWith<$Res> {
  __$EmotionCardCopyWithImpl(this._self, this._then);

  final _EmotionCard _self;
  final $Res Function(_EmotionCard) _then;

/// Create a copy of EmotionCard
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? kind = null,Object? emoji = null,Object? label = null,Object? isCustom = null,}) {
  return _then(_EmotionCard(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as EmotionKind,emoji: null == emoji ? _self.emoji : emoji // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,isCustom: null == isCustom ? _self.isCustom : isCustom // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
