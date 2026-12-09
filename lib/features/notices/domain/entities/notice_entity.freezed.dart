// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notice_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoticeFeedEntity {

 String get serverTime; List<NoticeEntity> get notices;
/// Create a copy of NoticeFeedEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeFeedEntityCopyWith<NoticeFeedEntity> get copyWith => _$NoticeFeedEntityCopyWithImpl<NoticeFeedEntity>(this as NoticeFeedEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeFeedEntity&&(identical(other.serverTime, serverTime) || other.serverTime == serverTime)&&const DeepCollectionEquality().equals(other.notices, notices));
}


@override
int get hashCode => Object.hash(runtimeType,serverTime,const DeepCollectionEquality().hash(notices));

@override
String toString() {
  return 'NoticeFeedEntity(serverTime: $serverTime, notices: $notices)';
}


}

/// @nodoc
abstract mixin class $NoticeFeedEntityCopyWith<$Res>  {
  factory $NoticeFeedEntityCopyWith(NoticeFeedEntity value, $Res Function(NoticeFeedEntity) _then) = _$NoticeFeedEntityCopyWithImpl;
@useResult
$Res call({
 String serverTime, List<NoticeEntity> notices
});




}
/// @nodoc
class _$NoticeFeedEntityCopyWithImpl<$Res>
    implements $NoticeFeedEntityCopyWith<$Res> {
  _$NoticeFeedEntityCopyWithImpl(this._self, this._then);

  final NoticeFeedEntity _self;
  final $Res Function(NoticeFeedEntity) _then;

/// Create a copy of NoticeFeedEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? serverTime = null,Object? notices = null,}) {
  return _then(NoticeFeedEntity(
serverTime: null == serverTime ? _self.serverTime : serverTime // ignore: cast_nullable_to_non_nullable
as String,notices: null == notices ? _self.notices : notices // ignore: cast_nullable_to_non_nullable
as List<NoticeEntity>,
  ));
}

}


/// Adds pattern-matching-related methods to [NoticeFeedEntity].
extension NoticeFeedEntityPatterns on NoticeFeedEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticeFeedEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticeFeedEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticeFeedEntity value)  $default,){
final _that = this;
switch (_that) {
case _NoticeFeedEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticeFeedEntity value)?  $default,){
final _that = this;
switch (_that) {
case _NoticeFeedEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String serverTime,  List<NoticeEntity> notices)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticeFeedEntity() when $default != null:
return $default(_that.serverTime,_that.notices);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String serverTime,  List<NoticeEntity> notices)  $default,) {final _that = this;
switch (_that) {
case _NoticeFeedEntity():
return $default(_that.serverTime,_that.notices);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String serverTime,  List<NoticeEntity> notices)?  $default,) {final _that = this;
switch (_that) {
case _NoticeFeedEntity() when $default != null:
return $default(_that.serverTime,_that.notices);case _:
  return null;

}
}

}

/// @nodoc


class _NoticeFeedEntity implements NoticeFeedEntity {
  const _NoticeFeedEntity({required this.serverTime, required  List<NoticeEntity> notices}): _notices = notices;
  

@override final  String serverTime;
 final  List<NoticeEntity> _notices;
@override List<NoticeEntity> get notices {
  if (_notices is EqualUnmodifiableListView) return _notices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notices);
}


/// Create a copy of NoticeFeedEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticeFeedEntityCopyWith<_NoticeFeedEntity> get copyWith => __$NoticeFeedEntityCopyWithImpl<_NoticeFeedEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticeFeedEntity&&(identical(other.serverTime, serverTime) || other.serverTime == serverTime)&&const DeepCollectionEquality().equals(other._notices, _notices));
}


@override
int get hashCode => Object.hash(runtimeType,serverTime,const DeepCollectionEquality().hash(_notices));

@override
String toString() {
  return 'NoticeFeedEntity(serverTime: $serverTime, notices: $notices)';
}


}

/// @nodoc
abstract mixin class _$NoticeFeedEntityCopyWith<$Res> implements $NoticeFeedEntityCopyWith<$Res> {
  factory _$NoticeFeedEntityCopyWith(_NoticeFeedEntity value, $Res Function(_NoticeFeedEntity) _then) = __$NoticeFeedEntityCopyWithImpl;
@override @useResult
$Res call({
 String serverTime, List<NoticeEntity> notices
});




}
/// @nodoc
class __$NoticeFeedEntityCopyWithImpl<$Res>
    implements _$NoticeFeedEntityCopyWith<$Res> {
  __$NoticeFeedEntityCopyWithImpl(this._self, this._then);

  final _NoticeFeedEntity _self;
  final $Res Function(_NoticeFeedEntity) _then;

/// Create a copy of NoticeFeedEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? serverTime = null,Object? notices = null,}) {
  return _then(_NoticeFeedEntity(
serverTime: null == serverTime ? _self.serverTime : serverTime // ignore: cast_nullable_to_non_nullable
as String,notices: null == notices ? _self._notices : notices // ignore: cast_nullable_to_non_nullable
as List<NoticeEntity>,
  ));
}


}

/// @nodoc
mixin _$NoticeEntity {

 String get id; NoticeCategory get category; String get titleEn; String get titleBn; String get bodyEn; String get bodyBn; String get publishedAt; bool get isRead;
/// Create a copy of NoticeEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeEntityCopyWith<NoticeEntity> get copyWith => _$NoticeEntityCopyWithImpl<NoticeEntity>(this as NoticeEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.category, category) || other.category == category)&&(identical(other.titleEn, titleEn) || other.titleEn == titleEn)&&(identical(other.titleBn, titleBn) || other.titleBn == titleBn)&&(identical(other.bodyEn, bodyEn) || other.bodyEn == bodyEn)&&(identical(other.bodyBn, bodyBn) || other.bodyBn == bodyBn)&&(identical(other.publishedAt, publishedAt) || other.publishedAt == publishedAt)&&(identical(other.isRead, isRead) || other.isRead == isRead));
}


@override
int get hashCode => Object.hash(runtimeType,id,category,titleEn,titleBn,bodyEn,bodyBn,publishedAt,isRead);

@override
String toString() {
  return 'NoticeEntity(id: $id, category: $category, titleEn: $titleEn, titleBn: $titleBn, bodyEn: $bodyEn, bodyBn: $bodyBn, publishedAt: $publishedAt, isRead: $isRead)';
}


}

/// @nodoc
abstract mixin class $NoticeEntityCopyWith<$Res>  {
  factory $NoticeEntityCopyWith(NoticeEntity value, $Res Function(NoticeEntity) _then) = _$NoticeEntityCopyWithImpl;
@useResult
$Res call({
 String id, NoticeCategory category, String titleEn, String titleBn, String bodyEn, String bodyBn, String publishedAt, bool isRead
});




}
/// @nodoc
class _$NoticeEntityCopyWithImpl<$Res>
    implements $NoticeEntityCopyWith<$Res> {
  _$NoticeEntityCopyWithImpl(this._self, this._then);

  final NoticeEntity _self;
  final $Res Function(NoticeEntity) _then;

/// Create a copy of NoticeEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? category = null,Object? titleEn = null,Object? titleBn = null,Object? bodyEn = null,Object? bodyBn = null,Object? publishedAt = null,Object? isRead = null,}) {
  return _then(NoticeEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as NoticeCategory,titleEn: null == titleEn ? _self.titleEn : titleEn // ignore: cast_nullable_to_non_nullable
as String,titleBn: null == titleBn ? _self.titleBn : titleBn // ignore: cast_nullable_to_non_nullable
as String,bodyEn: null == bodyEn ? _self.bodyEn : bodyEn // ignore: cast_nullable_to_non_nullable
as String,bodyBn: null == bodyBn ? _self.bodyBn : bodyBn // ignore: cast_nullable_to_non_nullable
as String,publishedAt: null == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as String,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [NoticeEntity].
extension NoticeEntityPatterns on NoticeEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticeEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticeEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticeEntity value)  $default,){
final _that = this;
switch (_that) {
case _NoticeEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticeEntity value)?  $default,){
final _that = this;
switch (_that) {
case _NoticeEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  NoticeCategory category,  String titleEn,  String titleBn,  String bodyEn,  String bodyBn,  String publishedAt,  bool isRead)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticeEntity() when $default != null:
return $default(_that.id,_that.category,_that.titleEn,_that.titleBn,_that.bodyEn,_that.bodyBn,_that.publishedAt,_that.isRead);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  NoticeCategory category,  String titleEn,  String titleBn,  String bodyEn,  String bodyBn,  String publishedAt,  bool isRead)  $default,) {final _that = this;
switch (_that) {
case _NoticeEntity():
return $default(_that.id,_that.category,_that.titleEn,_that.titleBn,_that.bodyEn,_that.bodyBn,_that.publishedAt,_that.isRead);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  NoticeCategory category,  String titleEn,  String titleBn,  String bodyEn,  String bodyBn,  String publishedAt,  bool isRead)?  $default,) {final _that = this;
switch (_that) {
case _NoticeEntity() when $default != null:
return $default(_that.id,_that.category,_that.titleEn,_that.titleBn,_that.bodyEn,_that.bodyBn,_that.publishedAt,_that.isRead);case _:
  return null;

}
}

}

/// @nodoc


class _NoticeEntity extends NoticeEntity {
  const _NoticeEntity({required this.id, required this.category, required this.titleEn, required this.titleBn, required this.bodyEn, required this.bodyBn, required this.publishedAt, required this.isRead}): super._();
  

@override final  String id;
@override final  NoticeCategory category;
@override final  String titleEn;
@override final  String titleBn;
@override final  String bodyEn;
@override final  String bodyBn;
@override final  String publishedAt;
@override final  bool isRead;

/// Create a copy of NoticeEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticeEntityCopyWith<_NoticeEntity> get copyWith => __$NoticeEntityCopyWithImpl<_NoticeEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticeEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.category, category) || other.category == category)&&(identical(other.titleEn, titleEn) || other.titleEn == titleEn)&&(identical(other.titleBn, titleBn) || other.titleBn == titleBn)&&(identical(other.bodyEn, bodyEn) || other.bodyEn == bodyEn)&&(identical(other.bodyBn, bodyBn) || other.bodyBn == bodyBn)&&(identical(other.publishedAt, publishedAt) || other.publishedAt == publishedAt)&&(identical(other.isRead, isRead) || other.isRead == isRead));
}


@override
int get hashCode => Object.hash(runtimeType,id,category,titleEn,titleBn,bodyEn,bodyBn,publishedAt,isRead);

@override
String toString() {
  return 'NoticeEntity(id: $id, category: $category, titleEn: $titleEn, titleBn: $titleBn, bodyEn: $bodyEn, bodyBn: $bodyBn, publishedAt: $publishedAt, isRead: $isRead)';
}


}

/// @nodoc
abstract mixin class _$NoticeEntityCopyWith<$Res> implements $NoticeEntityCopyWith<$Res> {
  factory _$NoticeEntityCopyWith(_NoticeEntity value, $Res Function(_NoticeEntity) _then) = __$NoticeEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, NoticeCategory category, String titleEn, String titleBn, String bodyEn, String bodyBn, String publishedAt, bool isRead
});




}
/// @nodoc
class __$NoticeEntityCopyWithImpl<$Res>
    implements _$NoticeEntityCopyWith<$Res> {
  __$NoticeEntityCopyWithImpl(this._self, this._then);

  final _NoticeEntity _self;
  final $Res Function(_NoticeEntity) _then;

/// Create a copy of NoticeEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? category = null,Object? titleEn = null,Object? titleBn = null,Object? bodyEn = null,Object? bodyBn = null,Object? publishedAt = null,Object? isRead = null,}) {
  return _then(_NoticeEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as NoticeCategory,titleEn: null == titleEn ? _self.titleEn : titleEn // ignore: cast_nullable_to_non_nullable
as String,titleBn: null == titleBn ? _self.titleBn : titleBn // ignore: cast_nullable_to_non_nullable
as String,bodyEn: null == bodyEn ? _self.bodyEn : bodyEn // ignore: cast_nullable_to_non_nullable
as String,bodyBn: null == bodyBn ? _self.bodyBn : bodyBn // ignore: cast_nullable_to_non_nullable
as String,publishedAt: null == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as String,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$NoticeReadResultEntity {

 String get id; bool get isRead;
/// Create a copy of NoticeReadResultEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeReadResultEntityCopyWith<NoticeReadResultEntity> get copyWith => _$NoticeReadResultEntityCopyWithImpl<NoticeReadResultEntity>(this as NoticeReadResultEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeReadResultEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.isRead, isRead) || other.isRead == isRead));
}


@override
int get hashCode => Object.hash(runtimeType,id,isRead);

@override
String toString() {
  return 'NoticeReadResultEntity(id: $id, isRead: $isRead)';
}


}

/// @nodoc
abstract mixin class $NoticeReadResultEntityCopyWith<$Res>  {
  factory $NoticeReadResultEntityCopyWith(NoticeReadResultEntity value, $Res Function(NoticeReadResultEntity) _then) = _$NoticeReadResultEntityCopyWithImpl;
@useResult
$Res call({
 String id, bool isRead
});




}
/// @nodoc
class _$NoticeReadResultEntityCopyWithImpl<$Res>
    implements $NoticeReadResultEntityCopyWith<$Res> {
  _$NoticeReadResultEntityCopyWithImpl(this._self, this._then);

  final NoticeReadResultEntity _self;
  final $Res Function(NoticeReadResultEntity) _then;

/// Create a copy of NoticeReadResultEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? isRead = null,}) {
  return _then(NoticeReadResultEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [NoticeReadResultEntity].
extension NoticeReadResultEntityPatterns on NoticeReadResultEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticeReadResultEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticeReadResultEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticeReadResultEntity value)  $default,){
final _that = this;
switch (_that) {
case _NoticeReadResultEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticeReadResultEntity value)?  $default,){
final _that = this;
switch (_that) {
case _NoticeReadResultEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  bool isRead)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticeReadResultEntity() when $default != null:
return $default(_that.id,_that.isRead);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  bool isRead)  $default,) {final _that = this;
switch (_that) {
case _NoticeReadResultEntity():
return $default(_that.id,_that.isRead);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  bool isRead)?  $default,) {final _that = this;
switch (_that) {
case _NoticeReadResultEntity() when $default != null:
return $default(_that.id,_that.isRead);case _:
  return null;

}
}

}

/// @nodoc


class _NoticeReadResultEntity implements NoticeReadResultEntity {
  const _NoticeReadResultEntity({required this.id, required this.isRead});
  

@override final  String id;
@override final  bool isRead;

/// Create a copy of NoticeReadResultEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticeReadResultEntityCopyWith<_NoticeReadResultEntity> get copyWith => __$NoticeReadResultEntityCopyWithImpl<_NoticeReadResultEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticeReadResultEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.isRead, isRead) || other.isRead == isRead));
}


@override
int get hashCode => Object.hash(runtimeType,id,isRead);

@override
String toString() {
  return 'NoticeReadResultEntity(id: $id, isRead: $isRead)';
}


}

/// @nodoc
abstract mixin class _$NoticeReadResultEntityCopyWith<$Res> implements $NoticeReadResultEntityCopyWith<$Res> {
  factory _$NoticeReadResultEntityCopyWith(_NoticeReadResultEntity value, $Res Function(_NoticeReadResultEntity) _then) = __$NoticeReadResultEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, bool isRead
});




}
/// @nodoc
class __$NoticeReadResultEntityCopyWithImpl<$Res>
    implements _$NoticeReadResultEntityCopyWith<$Res> {
  __$NoticeReadResultEntityCopyWithImpl(this._self, this._then);

  final _NoticeReadResultEntity _self;
  final $Res Function(_NoticeReadResultEntity) _then;

/// Create a copy of NoticeReadResultEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? isRead = null,}) {
  return _then(_NoticeReadResultEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$NoticeReadAllResultEntity {

 int get updated;
/// Create a copy of NoticeReadAllResultEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeReadAllResultEntityCopyWith<NoticeReadAllResultEntity> get copyWith => _$NoticeReadAllResultEntityCopyWithImpl<NoticeReadAllResultEntity>(this as NoticeReadAllResultEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeReadAllResultEntity&&(identical(other.updated, updated) || other.updated == updated));
}


@override
int get hashCode => Object.hash(runtimeType,updated);

@override
String toString() {
  return 'NoticeReadAllResultEntity(updated: $updated)';
}


}

/// @nodoc
abstract mixin class $NoticeReadAllResultEntityCopyWith<$Res>  {
  factory $NoticeReadAllResultEntityCopyWith(NoticeReadAllResultEntity value, $Res Function(NoticeReadAllResultEntity) _then) = _$NoticeReadAllResultEntityCopyWithImpl;
@useResult
$Res call({
 int updated
});




}
/// @nodoc
class _$NoticeReadAllResultEntityCopyWithImpl<$Res>
    implements $NoticeReadAllResultEntityCopyWith<$Res> {
  _$NoticeReadAllResultEntityCopyWithImpl(this._self, this._then);

  final NoticeReadAllResultEntity _self;
  final $Res Function(NoticeReadAllResultEntity) _then;

/// Create a copy of NoticeReadAllResultEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? updated = null,}) {
  return _then(NoticeReadAllResultEntity(
updated: null == updated ? _self.updated : updated // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [NoticeReadAllResultEntity].
extension NoticeReadAllResultEntityPatterns on NoticeReadAllResultEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticeReadAllResultEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticeReadAllResultEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticeReadAllResultEntity value)  $default,){
final _that = this;
switch (_that) {
case _NoticeReadAllResultEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticeReadAllResultEntity value)?  $default,){
final _that = this;
switch (_that) {
case _NoticeReadAllResultEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int updated)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticeReadAllResultEntity() when $default != null:
return $default(_that.updated);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int updated)  $default,) {final _that = this;
switch (_that) {
case _NoticeReadAllResultEntity():
return $default(_that.updated);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int updated)?  $default,) {final _that = this;
switch (_that) {
case _NoticeReadAllResultEntity() when $default != null:
return $default(_that.updated);case _:
  return null;

}
}

}

/// @nodoc


class _NoticeReadAllResultEntity implements NoticeReadAllResultEntity {
  const _NoticeReadAllResultEntity({required this.updated});
  

@override final  int updated;

/// Create a copy of NoticeReadAllResultEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticeReadAllResultEntityCopyWith<_NoticeReadAllResultEntity> get copyWith => __$NoticeReadAllResultEntityCopyWithImpl<_NoticeReadAllResultEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticeReadAllResultEntity&&(identical(other.updated, updated) || other.updated == updated));
}


@override
int get hashCode => Object.hash(runtimeType,updated);

@override
String toString() {
  return 'NoticeReadAllResultEntity(updated: $updated)';
}


}

/// @nodoc
abstract mixin class _$NoticeReadAllResultEntityCopyWith<$Res> implements $NoticeReadAllResultEntityCopyWith<$Res> {
  factory _$NoticeReadAllResultEntityCopyWith(_NoticeReadAllResultEntity value, $Res Function(_NoticeReadAllResultEntity) _then) = __$NoticeReadAllResultEntityCopyWithImpl;
@override @useResult
$Res call({
 int updated
});




}
/// @nodoc
class __$NoticeReadAllResultEntityCopyWithImpl<$Res>
    implements _$NoticeReadAllResultEntityCopyWith<$Res> {
  __$NoticeReadAllResultEntityCopyWithImpl(this._self, this._then);

  final _NoticeReadAllResultEntity _self;
  final $Res Function(_NoticeReadAllResultEntity) _then;

/// Create a copy of NoticeReadAllResultEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? updated = null,}) {
  return _then(_NoticeReadAllResultEntity(
updated: null == updated ? _self.updated : updated // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
