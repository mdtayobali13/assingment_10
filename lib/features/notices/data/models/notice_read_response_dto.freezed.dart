// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notice_read_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NoticeReadResponseDto {

 String get id;@JsonKey(name: 'is_read') bool get isRead;
/// Create a copy of NoticeReadResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeReadResponseDtoCopyWith<NoticeReadResponseDto> get copyWith => _$NoticeReadResponseDtoCopyWithImpl<NoticeReadResponseDto>(this as NoticeReadResponseDto, _$identity);

  /// Serializes this NoticeReadResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeReadResponseDto&&(identical(other.id, id) || other.id == id)&&(identical(other.isRead, isRead) || other.isRead == isRead));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,isRead);

@override
String toString() {
  return 'NoticeReadResponseDto(id: $id, isRead: $isRead)';
}


}

/// @nodoc
abstract mixin class $NoticeReadResponseDtoCopyWith<$Res>  {
  factory $NoticeReadResponseDtoCopyWith(NoticeReadResponseDto value, $Res Function(NoticeReadResponseDto) _then) = _$NoticeReadResponseDtoCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'is_read') bool isRead
});




}
/// @nodoc
class _$NoticeReadResponseDtoCopyWithImpl<$Res>
    implements $NoticeReadResponseDtoCopyWith<$Res> {
  _$NoticeReadResponseDtoCopyWithImpl(this._self, this._then);

  final NoticeReadResponseDto _self;
  final $Res Function(NoticeReadResponseDto) _then;

/// Create a copy of NoticeReadResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? isRead = null,}) {
  return _then(NoticeReadResponseDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [NoticeReadResponseDto].
extension NoticeReadResponseDtoPatterns on NoticeReadResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticeReadResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticeReadResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticeReadResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _NoticeReadResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticeReadResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _NoticeReadResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'is_read')  bool isRead)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticeReadResponseDto() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'is_read')  bool isRead)  $default,) {final _that = this;
switch (_that) {
case _NoticeReadResponseDto():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'is_read')  bool isRead)?  $default,) {final _that = this;
switch (_that) {
case _NoticeReadResponseDto() when $default != null:
return $default(_that.id,_that.isRead);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NoticeReadResponseDto extends NoticeReadResponseDto {
  const _NoticeReadResponseDto({this.id = '', @JsonKey(name: 'is_read') this.isRead = false}): super._();
  factory _NoticeReadResponseDto.fromJson(Map<String, dynamic> json) => _$NoticeReadResponseDtoFromJson(json);

@override@JsonKey() final  String id;
@override@JsonKey(name: 'is_read') final  bool isRead;

/// Create a copy of NoticeReadResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticeReadResponseDtoCopyWith<_NoticeReadResponseDto> get copyWith => __$NoticeReadResponseDtoCopyWithImpl<_NoticeReadResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NoticeReadResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticeReadResponseDto&&(identical(other.id, id) || other.id == id)&&(identical(other.isRead, isRead) || other.isRead == isRead));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,isRead);

@override
String toString() {
  return 'NoticeReadResponseDto(id: $id, isRead: $isRead)';
}


}

/// @nodoc
abstract mixin class _$NoticeReadResponseDtoCopyWith<$Res> implements $NoticeReadResponseDtoCopyWith<$Res> {
  factory _$NoticeReadResponseDtoCopyWith(_NoticeReadResponseDto value, $Res Function(_NoticeReadResponseDto) _then) = __$NoticeReadResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'is_read') bool isRead
});




}
/// @nodoc
class __$NoticeReadResponseDtoCopyWithImpl<$Res>
    implements _$NoticeReadResponseDtoCopyWith<$Res> {
  __$NoticeReadResponseDtoCopyWithImpl(this._self, this._then);

  final _NoticeReadResponseDto _self;
  final $Res Function(_NoticeReadResponseDto) _then;

/// Create a copy of NoticeReadResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? isRead = null,}) {
  return _then(_NoticeReadResponseDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$NoticeReadAllResponseDto {

 int get updated;
/// Create a copy of NoticeReadAllResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeReadAllResponseDtoCopyWith<NoticeReadAllResponseDto> get copyWith => _$NoticeReadAllResponseDtoCopyWithImpl<NoticeReadAllResponseDto>(this as NoticeReadAllResponseDto, _$identity);

  /// Serializes this NoticeReadAllResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeReadAllResponseDto&&(identical(other.updated, updated) || other.updated == updated));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,updated);

@override
String toString() {
  return 'NoticeReadAllResponseDto(updated: $updated)';
}


}

/// @nodoc
abstract mixin class $NoticeReadAllResponseDtoCopyWith<$Res>  {
  factory $NoticeReadAllResponseDtoCopyWith(NoticeReadAllResponseDto value, $Res Function(NoticeReadAllResponseDto) _then) = _$NoticeReadAllResponseDtoCopyWithImpl;
@useResult
$Res call({
 int updated
});




}
/// @nodoc
class _$NoticeReadAllResponseDtoCopyWithImpl<$Res>
    implements $NoticeReadAllResponseDtoCopyWith<$Res> {
  _$NoticeReadAllResponseDtoCopyWithImpl(this._self, this._then);

  final NoticeReadAllResponseDto _self;
  final $Res Function(NoticeReadAllResponseDto) _then;

/// Create a copy of NoticeReadAllResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? updated = null,}) {
  return _then(NoticeReadAllResponseDto(
updated: null == updated ? _self.updated : updated // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [NoticeReadAllResponseDto].
extension NoticeReadAllResponseDtoPatterns on NoticeReadAllResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticeReadAllResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticeReadAllResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticeReadAllResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _NoticeReadAllResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticeReadAllResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _NoticeReadAllResponseDto() when $default != null:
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
case _NoticeReadAllResponseDto() when $default != null:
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
case _NoticeReadAllResponseDto():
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
case _NoticeReadAllResponseDto() when $default != null:
return $default(_that.updated);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NoticeReadAllResponseDto extends NoticeReadAllResponseDto {
  const _NoticeReadAllResponseDto({this.updated = 0}): super._();
  factory _NoticeReadAllResponseDto.fromJson(Map<String, dynamic> json) => _$NoticeReadAllResponseDtoFromJson(json);

@override@JsonKey() final  int updated;

/// Create a copy of NoticeReadAllResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticeReadAllResponseDtoCopyWith<_NoticeReadAllResponseDto> get copyWith => __$NoticeReadAllResponseDtoCopyWithImpl<_NoticeReadAllResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NoticeReadAllResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticeReadAllResponseDto&&(identical(other.updated, updated) || other.updated == updated));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,updated);

@override
String toString() {
  return 'NoticeReadAllResponseDto(updated: $updated)';
}


}

/// @nodoc
abstract mixin class _$NoticeReadAllResponseDtoCopyWith<$Res> implements $NoticeReadAllResponseDtoCopyWith<$Res> {
  factory _$NoticeReadAllResponseDtoCopyWith(_NoticeReadAllResponseDto value, $Res Function(_NoticeReadAllResponseDto) _then) = __$NoticeReadAllResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 int updated
});




}
/// @nodoc
class __$NoticeReadAllResponseDtoCopyWithImpl<$Res>
    implements _$NoticeReadAllResponseDtoCopyWith<$Res> {
  __$NoticeReadAllResponseDtoCopyWithImpl(this._self, this._then);

  final _NoticeReadAllResponseDto _self;
  final $Res Function(_NoticeReadAllResponseDto) _then;

/// Create a copy of NoticeReadAllResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? updated = null,}) {
  return _then(_NoticeReadAllResponseDto(
updated: null == updated ? _self.updated : updated // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
