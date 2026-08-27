// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_commit_sms_code_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AuthCommitSmsCodeEntity _$AuthCommitSmsCodeEntityFromJson(
    Map<String, dynamic> json) {
  return _AuthCommitSmsCodeEntity.fromJson(json);
}

/// @nodoc
mixin _$AuthCommitSmsCodeEntity {
  @JsonKey(name: 'GUID')
  String get GUID => throw _privateConstructorUsedError;
  @JsonKey(name: 'GUID')
  set GUID(String value) => throw _privateConstructorUsedError;
  String get accessToken => throw _privateConstructorUsedError;
  set accessToken(String value) => throw _privateConstructorUsedError;
  String get refreshToken => throw _privateConstructorUsedError;
  set refreshToken(String value) => throw _privateConstructorUsedError;

  /// Serializes this AuthCommitSmsCodeEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AuthCommitSmsCodeEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AuthCommitSmsCodeEntityCopyWith<AuthCommitSmsCodeEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuthCommitSmsCodeEntityCopyWith<$Res> {
  factory $AuthCommitSmsCodeEntityCopyWith(AuthCommitSmsCodeEntity value,
          $Res Function(AuthCommitSmsCodeEntity) then) =
      _$AuthCommitSmsCodeEntityCopyWithImpl<$Res, AuthCommitSmsCodeEntity>;
  @useResult
  $Res call(
      {@JsonKey(name: 'GUID') String GUID,
      String accessToken,
      String refreshToken});
}

/// @nodoc
class _$AuthCommitSmsCodeEntityCopyWithImpl<$Res,
        $Val extends AuthCommitSmsCodeEntity>
    implements $AuthCommitSmsCodeEntityCopyWith<$Res> {
  _$AuthCommitSmsCodeEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AuthCommitSmsCodeEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? GUID = null,
    Object? accessToken = null,
    Object? refreshToken = null,
  }) {
    return _then(_value.copyWith(
      GUID: null == GUID
          ? _value.GUID
          : GUID // ignore: cast_nullable_to_non_nullable
              as String,
      accessToken: null == accessToken
          ? _value.accessToken
          : accessToken // ignore: cast_nullable_to_non_nullable
              as String,
      refreshToken: null == refreshToken
          ? _value.refreshToken
          : refreshToken // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AuthCommitSmsCodeEntityImplCopyWith<$Res>
    implements $AuthCommitSmsCodeEntityCopyWith<$Res> {
  factory _$$AuthCommitSmsCodeEntityImplCopyWith(
          _$AuthCommitSmsCodeEntityImpl value,
          $Res Function(_$AuthCommitSmsCodeEntityImpl) then) =
      __$$AuthCommitSmsCodeEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'GUID') String GUID,
      String accessToken,
      String refreshToken});
}

/// @nodoc
class __$$AuthCommitSmsCodeEntityImplCopyWithImpl<$Res>
    extends _$AuthCommitSmsCodeEntityCopyWithImpl<$Res,
        _$AuthCommitSmsCodeEntityImpl>
    implements _$$AuthCommitSmsCodeEntityImplCopyWith<$Res> {
  __$$AuthCommitSmsCodeEntityImplCopyWithImpl(
      _$AuthCommitSmsCodeEntityImpl _value,
      $Res Function(_$AuthCommitSmsCodeEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthCommitSmsCodeEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? GUID = null,
    Object? accessToken = null,
    Object? refreshToken = null,
  }) {
    return _then(_$AuthCommitSmsCodeEntityImpl(
      GUID: null == GUID
          ? _value.GUID
          : GUID // ignore: cast_nullable_to_non_nullable
              as String,
      accessToken: null == accessToken
          ? _value.accessToken
          : accessToken // ignore: cast_nullable_to_non_nullable
              as String,
      refreshToken: null == refreshToken
          ? _value.refreshToken
          : refreshToken // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AuthCommitSmsCodeEntityImpl implements _AuthCommitSmsCodeEntity {
  _$AuthCommitSmsCodeEntityImpl(
      {@JsonKey(name: 'GUID') required this.GUID,
      required this.accessToken,
      required this.refreshToken});

  factory _$AuthCommitSmsCodeEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$AuthCommitSmsCodeEntityImplFromJson(json);

  @override
  @JsonKey(name: 'GUID')
  String GUID;
  @override
  String accessToken;
  @override
  String refreshToken;

  @override
  String toString() {
    return 'AuthCommitSmsCodeEntity(GUID: $GUID, accessToken: $accessToken, refreshToken: $refreshToken)';
  }

  /// Create a copy of AuthCommitSmsCodeEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AuthCommitSmsCodeEntityImplCopyWith<_$AuthCommitSmsCodeEntityImpl>
      get copyWith => __$$AuthCommitSmsCodeEntityImplCopyWithImpl<
          _$AuthCommitSmsCodeEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AuthCommitSmsCodeEntityImplToJson(
      this,
    );
  }
}

abstract class _AuthCommitSmsCodeEntity implements AuthCommitSmsCodeEntity {
  factory _AuthCommitSmsCodeEntity(
      {@JsonKey(name: 'GUID') required String GUID,
      required String accessToken,
      required String refreshToken}) = _$AuthCommitSmsCodeEntityImpl;

  factory _AuthCommitSmsCodeEntity.fromJson(Map<String, dynamic> json) =
      _$AuthCommitSmsCodeEntityImpl.fromJson;

  @override
  @JsonKey(name: 'GUID')
  String get GUID;
  @JsonKey(name: 'GUID')
  set GUID(String value);
  @override
  String get accessToken;
  set accessToken(String value);
  @override
  String get refreshToken;
  set refreshToken(String value);

  /// Create a copy of AuthCommitSmsCodeEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AuthCommitSmsCodeEntityImplCopyWith<_$AuthCommitSmsCodeEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}
