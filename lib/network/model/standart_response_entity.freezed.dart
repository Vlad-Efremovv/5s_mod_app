// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'standart_response_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

StandartResponseEntity _$StandartResponseEntityFromJson(
    Map<String, dynamic> json) {
  return _StandartResponseEntity.fromJson(json);
}

/// @nodoc
mixin _$StandartResponseEntity {
  int get statusCode => throw _privateConstructorUsedError;
  set statusCode(int value) => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  set message(String value) => throw _privateConstructorUsedError;

  /// Serializes this StandartResponseEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StandartResponseEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StandartResponseEntityCopyWith<StandartResponseEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StandartResponseEntityCopyWith<$Res> {
  factory $StandartResponseEntityCopyWith(StandartResponseEntity value,
          $Res Function(StandartResponseEntity) then) =
      _$StandartResponseEntityCopyWithImpl<$Res, StandartResponseEntity>;
  @useResult
  $Res call({int statusCode, String message});
}

/// @nodoc
class _$StandartResponseEntityCopyWithImpl<$Res,
        $Val extends StandartResponseEntity>
    implements $StandartResponseEntityCopyWith<$Res> {
  _$StandartResponseEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StandartResponseEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? statusCode = null,
    Object? message = null,
  }) {
    return _then(_value.copyWith(
      statusCode: null == statusCode
          ? _value.statusCode
          : statusCode // ignore: cast_nullable_to_non_nullable
              as int,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$StandartResponseEntityImplCopyWith<$Res>
    implements $StandartResponseEntityCopyWith<$Res> {
  factory _$$StandartResponseEntityImplCopyWith(
          _$StandartResponseEntityImpl value,
          $Res Function(_$StandartResponseEntityImpl) then) =
      __$$StandartResponseEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int statusCode, String message});
}

/// @nodoc
class __$$StandartResponseEntityImplCopyWithImpl<$Res>
    extends _$StandartResponseEntityCopyWithImpl<$Res,
        _$StandartResponseEntityImpl>
    implements _$$StandartResponseEntityImplCopyWith<$Res> {
  __$$StandartResponseEntityImplCopyWithImpl(
      _$StandartResponseEntityImpl _value,
      $Res Function(_$StandartResponseEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of StandartResponseEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? statusCode = null,
    Object? message = null,
  }) {
    return _then(_$StandartResponseEntityImpl(
      statusCode: null == statusCode
          ? _value.statusCode
          : statusCode // ignore: cast_nullable_to_non_nullable
              as int,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$StandartResponseEntityImpl implements _StandartResponseEntity {
  _$StandartResponseEntityImpl(
      {required this.statusCode, required this.message});

  factory _$StandartResponseEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$StandartResponseEntityImplFromJson(json);

  @override
  int statusCode;
  @override
  String message;

  @override
  String toString() {
    return 'StandartResponseEntity(statusCode: $statusCode, message: $message)';
  }

  /// Create a copy of StandartResponseEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StandartResponseEntityImplCopyWith<_$StandartResponseEntityImpl>
      get copyWith => __$$StandartResponseEntityImplCopyWithImpl<
          _$StandartResponseEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StandartResponseEntityImplToJson(
      this,
    );
  }
}

abstract class _StandartResponseEntity implements StandartResponseEntity {
  factory _StandartResponseEntity(
      {required int statusCode,
      required String message}) = _$StandartResponseEntityImpl;

  factory _StandartResponseEntity.fromJson(Map<String, dynamic> json) =
      _$StandartResponseEntityImpl.fromJson;

  @override
  int get statusCode;
  set statusCode(int value);
  @override
  String get message;
  set message(String value);

  /// Create a copy of StandartResponseEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StandartResponseEntityImplCopyWith<_$StandartResponseEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}
