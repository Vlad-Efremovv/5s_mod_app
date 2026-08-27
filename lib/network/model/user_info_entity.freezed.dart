// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_info_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

UserInfoEntity _$UserInfoEntityFromJson(Map<String, dynamic> json) {
  return _UserInfoEntity.fromJson(json);
}

/// @nodoc
mixin _$UserInfoEntity {
  UserInfoUserInfoEntity get userInfo => throw _privateConstructorUsedError;
  set userInfo(UserInfoUserInfoEntity value) =>
      throw _privateConstructorUsedError;
  List<UserInfoAuditHistoryEntity>? get auditHistory =>
      throw _privateConstructorUsedError;
  set auditHistory(List<UserInfoAuditHistoryEntity>? value) =>
      throw _privateConstructorUsedError;

  /// Serializes this UserInfoEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserInfoEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserInfoEntityCopyWith<UserInfoEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserInfoEntityCopyWith<$Res> {
  factory $UserInfoEntityCopyWith(
          UserInfoEntity value, $Res Function(UserInfoEntity) then) =
      _$UserInfoEntityCopyWithImpl<$Res, UserInfoEntity>;
  @useResult
  $Res call(
      {UserInfoUserInfoEntity userInfo,
      List<UserInfoAuditHistoryEntity>? auditHistory});

  $UserInfoUserInfoEntityCopyWith<$Res> get userInfo;
}

/// @nodoc
class _$UserInfoEntityCopyWithImpl<$Res, $Val extends UserInfoEntity>
    implements $UserInfoEntityCopyWith<$Res> {
  _$UserInfoEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserInfoEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userInfo = null,
    Object? auditHistory = freezed,
  }) {
    return _then(_value.copyWith(
      userInfo: null == userInfo
          ? _value.userInfo
          : userInfo // ignore: cast_nullable_to_non_nullable
              as UserInfoUserInfoEntity,
      auditHistory: freezed == auditHistory
          ? _value.auditHistory
          : auditHistory // ignore: cast_nullable_to_non_nullable
              as List<UserInfoAuditHistoryEntity>?,
    ) as $Val);
  }

  /// Create a copy of UserInfoEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserInfoUserInfoEntityCopyWith<$Res> get userInfo {
    return $UserInfoUserInfoEntityCopyWith<$Res>(_value.userInfo, (value) {
      return _then(_value.copyWith(userInfo: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$UserInfoEntityImplCopyWith<$Res>
    implements $UserInfoEntityCopyWith<$Res> {
  factory _$$UserInfoEntityImplCopyWith(_$UserInfoEntityImpl value,
          $Res Function(_$UserInfoEntityImpl) then) =
      __$$UserInfoEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {UserInfoUserInfoEntity userInfo,
      List<UserInfoAuditHistoryEntity>? auditHistory});

  @override
  $UserInfoUserInfoEntityCopyWith<$Res> get userInfo;
}

/// @nodoc
class __$$UserInfoEntityImplCopyWithImpl<$Res>
    extends _$UserInfoEntityCopyWithImpl<$Res, _$UserInfoEntityImpl>
    implements _$$UserInfoEntityImplCopyWith<$Res> {
  __$$UserInfoEntityImplCopyWithImpl(
      _$UserInfoEntityImpl _value, $Res Function(_$UserInfoEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of UserInfoEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userInfo = null,
    Object? auditHistory = freezed,
  }) {
    return _then(_$UserInfoEntityImpl(
      userInfo: null == userInfo
          ? _value.userInfo
          : userInfo // ignore: cast_nullable_to_non_nullable
              as UserInfoUserInfoEntity,
      auditHistory: freezed == auditHistory
          ? _value.auditHistory
          : auditHistory // ignore: cast_nullable_to_non_nullable
              as List<UserInfoAuditHistoryEntity>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserInfoEntityImpl implements _UserInfoEntity {
  _$UserInfoEntityImpl({required this.userInfo, required this.auditHistory});

  factory _$UserInfoEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserInfoEntityImplFromJson(json);

  @override
  UserInfoUserInfoEntity userInfo;
  @override
  List<UserInfoAuditHistoryEntity>? auditHistory;

  @override
  String toString() {
    return 'UserInfoEntity(userInfo: $userInfo, auditHistory: $auditHistory)';
  }

  /// Create a copy of UserInfoEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserInfoEntityImplCopyWith<_$UserInfoEntityImpl> get copyWith =>
      __$$UserInfoEntityImplCopyWithImpl<_$UserInfoEntityImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserInfoEntityImplToJson(
      this,
    );
  }
}

abstract class _UserInfoEntity implements UserInfoEntity {
  factory _UserInfoEntity(
          {required UserInfoUserInfoEntity userInfo,
          required List<UserInfoAuditHistoryEntity>? auditHistory}) =
      _$UserInfoEntityImpl;

  factory _UserInfoEntity.fromJson(Map<String, dynamic> json) =
      _$UserInfoEntityImpl.fromJson;

  @override
  UserInfoUserInfoEntity get userInfo;
  set userInfo(UserInfoUserInfoEntity value);
  @override
  List<UserInfoAuditHistoryEntity>? get auditHistory;
  set auditHistory(List<UserInfoAuditHistoryEntity>? value);

  /// Create a copy of UserInfoEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserInfoEntityImplCopyWith<_$UserInfoEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

UserInfoUserInfoEntity _$UserInfoUserInfoEntityFromJson(
    Map<String, dynamic> json) {
  return _UserInfoUserInfoEntity.fromJson(json);
}

/// @nodoc
mixin _$UserInfoUserInfoEntity {
  @JsonKey(name: 'GUID')
  String get GUID => throw _privateConstructorUsedError;
  @JsonKey(name: 'GUID')
  set GUID(String value) => throw _privateConstructorUsedError;
  String get userName => throw _privateConstructorUsedError;
  set userName(String value) => throw _privateConstructorUsedError;
  String get fullName => throw _privateConstructorUsedError;
  set fullName(String value) => throw _privateConstructorUsedError;
  String get snils => throw _privateConstructorUsedError;
  set snils(String value) => throw _privateConstructorUsedError;
  UserInfoUserInfoRoleEntity get role => throw _privateConstructorUsedError;
  set role(UserInfoUserInfoRoleEntity value) =>
      throw _privateConstructorUsedError;
  UserInfoUserInfoShiftEntity get shift => throw _privateConstructorUsedError;
  set shift(UserInfoUserInfoShiftEntity value) =>
      throw _privateConstructorUsedError;
  UserInfoUserInfoPositionEntity get position =>
      throw _privateConstructorUsedError;
  set position(UserInfoUserInfoPositionEntity value) =>
      throw _privateConstructorUsedError;
  UserInfoUserInfoDivisionEntity get division =>
      throw _privateConstructorUsedError;
  set division(UserInfoUserInfoDivisionEntity value) =>
      throw _privateConstructorUsedError;
  UserInfoUserInfoMainOrgEntity get mainOrg =>
      throw _privateConstructorUsedError;
  set mainOrg(UserInfoUserInfoMainOrgEntity value) =>
      throw _privateConstructorUsedError;
  @JsonKey(name: 'app_version')
  String get appVersion => throw _privateConstructorUsedError;
  @JsonKey(name: 'app_version')
  set appVersion(String value) => throw _privateConstructorUsedError;

  /// Serializes this UserInfoUserInfoEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserInfoUserInfoEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserInfoUserInfoEntityCopyWith<UserInfoUserInfoEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserInfoUserInfoEntityCopyWith<$Res> {
  factory $UserInfoUserInfoEntityCopyWith(UserInfoUserInfoEntity value,
          $Res Function(UserInfoUserInfoEntity) then) =
      _$UserInfoUserInfoEntityCopyWithImpl<$Res, UserInfoUserInfoEntity>;
  @useResult
  $Res call(
      {@JsonKey(name: 'GUID') String GUID,
      String userName,
      String fullName,
      String snils,
      UserInfoUserInfoRoleEntity role,
      UserInfoUserInfoShiftEntity shift,
      UserInfoUserInfoPositionEntity position,
      UserInfoUserInfoDivisionEntity division,
      UserInfoUserInfoMainOrgEntity mainOrg,
      @JsonKey(name: 'app_version') String appVersion});

  $UserInfoUserInfoRoleEntityCopyWith<$Res> get role;
  $UserInfoUserInfoShiftEntityCopyWith<$Res> get shift;
  $UserInfoUserInfoPositionEntityCopyWith<$Res> get position;
  $UserInfoUserInfoDivisionEntityCopyWith<$Res> get division;
  $UserInfoUserInfoMainOrgEntityCopyWith<$Res> get mainOrg;
}

/// @nodoc
class _$UserInfoUserInfoEntityCopyWithImpl<$Res,
        $Val extends UserInfoUserInfoEntity>
    implements $UserInfoUserInfoEntityCopyWith<$Res> {
  _$UserInfoUserInfoEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserInfoUserInfoEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? GUID = null,
    Object? userName = null,
    Object? fullName = null,
    Object? snils = null,
    Object? role = null,
    Object? shift = null,
    Object? position = null,
    Object? division = null,
    Object? mainOrg = null,
    Object? appVersion = null,
  }) {
    return _then(_value.copyWith(
      GUID: null == GUID
          ? _value.GUID
          : GUID // ignore: cast_nullable_to_non_nullable
              as String,
      userName: null == userName
          ? _value.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String,
      fullName: null == fullName
          ? _value.fullName
          : fullName // ignore: cast_nullable_to_non_nullable
              as String,
      snils: null == snils
          ? _value.snils
          : snils // ignore: cast_nullable_to_non_nullable
              as String,
      role: null == role
          ? _value.role
          : role // ignore: cast_nullable_to_non_nullable
              as UserInfoUserInfoRoleEntity,
      shift: null == shift
          ? _value.shift
          : shift // ignore: cast_nullable_to_non_nullable
              as UserInfoUserInfoShiftEntity,
      position: null == position
          ? _value.position
          : position // ignore: cast_nullable_to_non_nullable
              as UserInfoUserInfoPositionEntity,
      division: null == division
          ? _value.division
          : division // ignore: cast_nullable_to_non_nullable
              as UserInfoUserInfoDivisionEntity,
      mainOrg: null == mainOrg
          ? _value.mainOrg
          : mainOrg // ignore: cast_nullable_to_non_nullable
              as UserInfoUserInfoMainOrgEntity,
      appVersion: null == appVersion
          ? _value.appVersion
          : appVersion // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }

  /// Create a copy of UserInfoUserInfoEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserInfoUserInfoRoleEntityCopyWith<$Res> get role {
    return $UserInfoUserInfoRoleEntityCopyWith<$Res>(_value.role, (value) {
      return _then(_value.copyWith(role: value) as $Val);
    });
  }

  /// Create a copy of UserInfoUserInfoEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserInfoUserInfoShiftEntityCopyWith<$Res> get shift {
    return $UserInfoUserInfoShiftEntityCopyWith<$Res>(_value.shift, (value) {
      return _then(_value.copyWith(shift: value) as $Val);
    });
  }

  /// Create a copy of UserInfoUserInfoEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserInfoUserInfoPositionEntityCopyWith<$Res> get position {
    return $UserInfoUserInfoPositionEntityCopyWith<$Res>(_value.position,
        (value) {
      return _then(_value.copyWith(position: value) as $Val);
    });
  }

  /// Create a copy of UserInfoUserInfoEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserInfoUserInfoDivisionEntityCopyWith<$Res> get division {
    return $UserInfoUserInfoDivisionEntityCopyWith<$Res>(_value.division,
        (value) {
      return _then(_value.copyWith(division: value) as $Val);
    });
  }

  /// Create a copy of UserInfoUserInfoEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserInfoUserInfoMainOrgEntityCopyWith<$Res> get mainOrg {
    return $UserInfoUserInfoMainOrgEntityCopyWith<$Res>(_value.mainOrg,
        (value) {
      return _then(_value.copyWith(mainOrg: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$UserInfoUserInfoEntityImplCopyWith<$Res>
    implements $UserInfoUserInfoEntityCopyWith<$Res> {
  factory _$$UserInfoUserInfoEntityImplCopyWith(
          _$UserInfoUserInfoEntityImpl value,
          $Res Function(_$UserInfoUserInfoEntityImpl) then) =
      __$$UserInfoUserInfoEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'GUID') String GUID,
      String userName,
      String fullName,
      String snils,
      UserInfoUserInfoRoleEntity role,
      UserInfoUserInfoShiftEntity shift,
      UserInfoUserInfoPositionEntity position,
      UserInfoUserInfoDivisionEntity division,
      UserInfoUserInfoMainOrgEntity mainOrg,
      @JsonKey(name: 'app_version') String appVersion});

  @override
  $UserInfoUserInfoRoleEntityCopyWith<$Res> get role;
  @override
  $UserInfoUserInfoShiftEntityCopyWith<$Res> get shift;
  @override
  $UserInfoUserInfoPositionEntityCopyWith<$Res> get position;
  @override
  $UserInfoUserInfoDivisionEntityCopyWith<$Res> get division;
  @override
  $UserInfoUserInfoMainOrgEntityCopyWith<$Res> get mainOrg;
}

/// @nodoc
class __$$UserInfoUserInfoEntityImplCopyWithImpl<$Res>
    extends _$UserInfoUserInfoEntityCopyWithImpl<$Res,
        _$UserInfoUserInfoEntityImpl>
    implements _$$UserInfoUserInfoEntityImplCopyWith<$Res> {
  __$$UserInfoUserInfoEntityImplCopyWithImpl(
      _$UserInfoUserInfoEntityImpl _value,
      $Res Function(_$UserInfoUserInfoEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of UserInfoUserInfoEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? GUID = null,
    Object? userName = null,
    Object? fullName = null,
    Object? snils = null,
    Object? role = null,
    Object? shift = null,
    Object? position = null,
    Object? division = null,
    Object? mainOrg = null,
    Object? appVersion = null,
  }) {
    return _then(_$UserInfoUserInfoEntityImpl(
      GUID: null == GUID
          ? _value.GUID
          : GUID // ignore: cast_nullable_to_non_nullable
              as String,
      userName: null == userName
          ? _value.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String,
      fullName: null == fullName
          ? _value.fullName
          : fullName // ignore: cast_nullable_to_non_nullable
              as String,
      snils: null == snils
          ? _value.snils
          : snils // ignore: cast_nullable_to_non_nullable
              as String,
      role: null == role
          ? _value.role
          : role // ignore: cast_nullable_to_non_nullable
              as UserInfoUserInfoRoleEntity,
      shift: null == shift
          ? _value.shift
          : shift // ignore: cast_nullable_to_non_nullable
              as UserInfoUserInfoShiftEntity,
      position: null == position
          ? _value.position
          : position // ignore: cast_nullable_to_non_nullable
              as UserInfoUserInfoPositionEntity,
      division: null == division
          ? _value.division
          : division // ignore: cast_nullable_to_non_nullable
              as UserInfoUserInfoDivisionEntity,
      mainOrg: null == mainOrg
          ? _value.mainOrg
          : mainOrg // ignore: cast_nullable_to_non_nullable
              as UserInfoUserInfoMainOrgEntity,
      appVersion: null == appVersion
          ? _value.appVersion
          : appVersion // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserInfoUserInfoEntityImpl implements _UserInfoUserInfoEntity {
  _$UserInfoUserInfoEntityImpl(
      {@JsonKey(name: 'GUID') required this.GUID,
      required this.userName,
      required this.fullName,
      required this.snils,
      required this.role,
      required this.shift,
      required this.position,
      required this.division,
      required this.mainOrg,
      @JsonKey(name: 'app_version') required this.appVersion});

  factory _$UserInfoUserInfoEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserInfoUserInfoEntityImplFromJson(json);

  @override
  @JsonKey(name: 'GUID')
  String GUID;
  @override
  String userName;
  @override
  String fullName;
  @override
  String snils;
  @override
  UserInfoUserInfoRoleEntity role;
  @override
  UserInfoUserInfoShiftEntity shift;
  @override
  UserInfoUserInfoPositionEntity position;
  @override
  UserInfoUserInfoDivisionEntity division;
  @override
  UserInfoUserInfoMainOrgEntity mainOrg;
  @override
  @JsonKey(name: 'app_version')
  String appVersion;

  @override
  String toString() {
    return 'UserInfoUserInfoEntity(GUID: $GUID, userName: $userName, fullName: $fullName, snils: $snils, role: $role, shift: $shift, position: $position, division: $division, mainOrg: $mainOrg, appVersion: $appVersion)';
  }

  /// Create a copy of UserInfoUserInfoEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserInfoUserInfoEntityImplCopyWith<_$UserInfoUserInfoEntityImpl>
      get copyWith => __$$UserInfoUserInfoEntityImplCopyWithImpl<
          _$UserInfoUserInfoEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserInfoUserInfoEntityImplToJson(
      this,
    );
  }
}

abstract class _UserInfoUserInfoEntity implements UserInfoUserInfoEntity {
  factory _UserInfoUserInfoEntity(
          {@JsonKey(name: 'GUID') required String GUID,
          required String userName,
          required String fullName,
          required String snils,
          required UserInfoUserInfoRoleEntity role,
          required UserInfoUserInfoShiftEntity shift,
          required UserInfoUserInfoPositionEntity position,
          required UserInfoUserInfoDivisionEntity division,
          required UserInfoUserInfoMainOrgEntity mainOrg,
          @JsonKey(name: 'app_version') required String appVersion}) =
      _$UserInfoUserInfoEntityImpl;

  factory _UserInfoUserInfoEntity.fromJson(Map<String, dynamic> json) =
      _$UserInfoUserInfoEntityImpl.fromJson;

  @override
  @JsonKey(name: 'GUID')
  String get GUID;
  @JsonKey(name: 'GUID')
  set GUID(String value);
  @override
  String get userName;
  set userName(String value);
  @override
  String get fullName;
  set fullName(String value);
  @override
  String get snils;
  set snils(String value);
  @override
  UserInfoUserInfoRoleEntity get role;
  set role(UserInfoUserInfoRoleEntity value);
  @override
  UserInfoUserInfoShiftEntity get shift;
  set shift(UserInfoUserInfoShiftEntity value);
  @override
  UserInfoUserInfoPositionEntity get position;
  set position(UserInfoUserInfoPositionEntity value);
  @override
  UserInfoUserInfoDivisionEntity get division;
  set division(UserInfoUserInfoDivisionEntity value);
  @override
  UserInfoUserInfoMainOrgEntity get mainOrg;
  set mainOrg(UserInfoUserInfoMainOrgEntity value);
  @override
  @JsonKey(name: 'app_version')
  String get appVersion;
  @JsonKey(name: 'app_version')
  set appVersion(String value);

  /// Create a copy of UserInfoUserInfoEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserInfoUserInfoEntityImplCopyWith<_$UserInfoUserInfoEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}

UserInfoUserInfoRoleEntity _$UserInfoUserInfoRoleEntityFromJson(
    Map<String, dynamic> json) {
  return _UserInfoUserInfoRoleEntity.fromJson(json);
}

/// @nodoc
mixin _$UserInfoUserInfoRoleEntity {
  int get id => throw _privateConstructorUsedError;
  set id(int value) => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  set name(String value) => throw _privateConstructorUsedError;

  /// Serializes this UserInfoUserInfoRoleEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserInfoUserInfoRoleEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserInfoUserInfoRoleEntityCopyWith<UserInfoUserInfoRoleEntity>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserInfoUserInfoRoleEntityCopyWith<$Res> {
  factory $UserInfoUserInfoRoleEntityCopyWith(UserInfoUserInfoRoleEntity value,
          $Res Function(UserInfoUserInfoRoleEntity) then) =
      _$UserInfoUserInfoRoleEntityCopyWithImpl<$Res,
          UserInfoUserInfoRoleEntity>;
  @useResult
  $Res call({int id, String name});
}

/// @nodoc
class _$UserInfoUserInfoRoleEntityCopyWithImpl<$Res,
        $Val extends UserInfoUserInfoRoleEntity>
    implements $UserInfoUserInfoRoleEntityCopyWith<$Res> {
  _$UserInfoUserInfoRoleEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserInfoUserInfoRoleEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserInfoUserInfoRoleEntityImplCopyWith<$Res>
    implements $UserInfoUserInfoRoleEntityCopyWith<$Res> {
  factory _$$UserInfoUserInfoRoleEntityImplCopyWith(
          _$UserInfoUserInfoRoleEntityImpl value,
          $Res Function(_$UserInfoUserInfoRoleEntityImpl) then) =
      __$$UserInfoUserInfoRoleEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String name});
}

/// @nodoc
class __$$UserInfoUserInfoRoleEntityImplCopyWithImpl<$Res>
    extends _$UserInfoUserInfoRoleEntityCopyWithImpl<$Res,
        _$UserInfoUserInfoRoleEntityImpl>
    implements _$$UserInfoUserInfoRoleEntityImplCopyWith<$Res> {
  __$$UserInfoUserInfoRoleEntityImplCopyWithImpl(
      _$UserInfoUserInfoRoleEntityImpl _value,
      $Res Function(_$UserInfoUserInfoRoleEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of UserInfoUserInfoRoleEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
  }) {
    return _then(_$UserInfoUserInfoRoleEntityImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserInfoUserInfoRoleEntityImpl implements _UserInfoUserInfoRoleEntity {
  _$UserInfoUserInfoRoleEntityImpl({required this.id, required this.name});

  factory _$UserInfoUserInfoRoleEntityImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$UserInfoUserInfoRoleEntityImplFromJson(json);

  @override
  int id;
  @override
  String name;

  @override
  String toString() {
    return 'UserInfoUserInfoRoleEntity(id: $id, name: $name)';
  }

  /// Create a copy of UserInfoUserInfoRoleEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserInfoUserInfoRoleEntityImplCopyWith<_$UserInfoUserInfoRoleEntityImpl>
      get copyWith => __$$UserInfoUserInfoRoleEntityImplCopyWithImpl<
          _$UserInfoUserInfoRoleEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserInfoUserInfoRoleEntityImplToJson(
      this,
    );
  }
}

abstract class _UserInfoUserInfoRoleEntity
    implements UserInfoUserInfoRoleEntity {
  factory _UserInfoUserInfoRoleEntity({required int id, required String name}) =
      _$UserInfoUserInfoRoleEntityImpl;

  factory _UserInfoUserInfoRoleEntity.fromJson(Map<String, dynamic> json) =
      _$UserInfoUserInfoRoleEntityImpl.fromJson;

  @override
  int get id;
  set id(int value);
  @override
  String get name;
  set name(String value);

  /// Create a copy of UserInfoUserInfoRoleEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserInfoUserInfoRoleEntityImplCopyWith<_$UserInfoUserInfoRoleEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}

UserInfoUserInfoShiftEntity _$UserInfoUserInfoShiftEntityFromJson(
    Map<String, dynamic> json) {
  return _UserInfoUserInfoShiftEntity.fromJson(json);
}

/// @nodoc
mixin _$UserInfoUserInfoShiftEntity {
  int get id => throw _privateConstructorUsedError;
  set id(int value) => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  set name(String value) => throw _privateConstructorUsedError;

  /// Serializes this UserInfoUserInfoShiftEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserInfoUserInfoShiftEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserInfoUserInfoShiftEntityCopyWith<UserInfoUserInfoShiftEntity>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserInfoUserInfoShiftEntityCopyWith<$Res> {
  factory $UserInfoUserInfoShiftEntityCopyWith(
          UserInfoUserInfoShiftEntity value,
          $Res Function(UserInfoUserInfoShiftEntity) then) =
      _$UserInfoUserInfoShiftEntityCopyWithImpl<$Res,
          UserInfoUserInfoShiftEntity>;
  @useResult
  $Res call({int id, String name});
}

/// @nodoc
class _$UserInfoUserInfoShiftEntityCopyWithImpl<$Res,
        $Val extends UserInfoUserInfoShiftEntity>
    implements $UserInfoUserInfoShiftEntityCopyWith<$Res> {
  _$UserInfoUserInfoShiftEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserInfoUserInfoShiftEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserInfoUserInfoShiftEntityImplCopyWith<$Res>
    implements $UserInfoUserInfoShiftEntityCopyWith<$Res> {
  factory _$$UserInfoUserInfoShiftEntityImplCopyWith(
          _$UserInfoUserInfoShiftEntityImpl value,
          $Res Function(_$UserInfoUserInfoShiftEntityImpl) then) =
      __$$UserInfoUserInfoShiftEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String name});
}

/// @nodoc
class __$$UserInfoUserInfoShiftEntityImplCopyWithImpl<$Res>
    extends _$UserInfoUserInfoShiftEntityCopyWithImpl<$Res,
        _$UserInfoUserInfoShiftEntityImpl>
    implements _$$UserInfoUserInfoShiftEntityImplCopyWith<$Res> {
  __$$UserInfoUserInfoShiftEntityImplCopyWithImpl(
      _$UserInfoUserInfoShiftEntityImpl _value,
      $Res Function(_$UserInfoUserInfoShiftEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of UserInfoUserInfoShiftEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
  }) {
    return _then(_$UserInfoUserInfoShiftEntityImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserInfoUserInfoShiftEntityImpl
    implements _UserInfoUserInfoShiftEntity {
  _$UserInfoUserInfoShiftEntityImpl({required this.id, required this.name});

  factory _$UserInfoUserInfoShiftEntityImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$UserInfoUserInfoShiftEntityImplFromJson(json);

  @override
  int id;
  @override
  String name;

  @override
  String toString() {
    return 'UserInfoUserInfoShiftEntity(id: $id, name: $name)';
  }

  /// Create a copy of UserInfoUserInfoShiftEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserInfoUserInfoShiftEntityImplCopyWith<_$UserInfoUserInfoShiftEntityImpl>
      get copyWith => __$$UserInfoUserInfoShiftEntityImplCopyWithImpl<
          _$UserInfoUserInfoShiftEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserInfoUserInfoShiftEntityImplToJson(
      this,
    );
  }
}

abstract class _UserInfoUserInfoShiftEntity
    implements UserInfoUserInfoShiftEntity {
  factory _UserInfoUserInfoShiftEntity(
      {required int id,
      required String name}) = _$UserInfoUserInfoShiftEntityImpl;

  factory _UserInfoUserInfoShiftEntity.fromJson(Map<String, dynamic> json) =
      _$UserInfoUserInfoShiftEntityImpl.fromJson;

  @override
  int get id;
  set id(int value);
  @override
  String get name;
  set name(String value);

  /// Create a copy of UserInfoUserInfoShiftEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserInfoUserInfoShiftEntityImplCopyWith<_$UserInfoUserInfoShiftEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}

UserInfoUserInfoPositionEntity _$UserInfoUserInfoPositionEntityFromJson(
    Map<String, dynamic> json) {
  return _UserInfoUserInfoPositionEntity.fromJson(json);
}

/// @nodoc
mixin _$UserInfoUserInfoPositionEntity {
  int get id => throw _privateConstructorUsedError;
  set id(int value) => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  set name(String value) => throw _privateConstructorUsedError;

  /// Serializes this UserInfoUserInfoPositionEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserInfoUserInfoPositionEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserInfoUserInfoPositionEntityCopyWith<UserInfoUserInfoPositionEntity>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserInfoUserInfoPositionEntityCopyWith<$Res> {
  factory $UserInfoUserInfoPositionEntityCopyWith(
          UserInfoUserInfoPositionEntity value,
          $Res Function(UserInfoUserInfoPositionEntity) then) =
      _$UserInfoUserInfoPositionEntityCopyWithImpl<$Res,
          UserInfoUserInfoPositionEntity>;
  @useResult
  $Res call({int id, String name});
}

/// @nodoc
class _$UserInfoUserInfoPositionEntityCopyWithImpl<$Res,
        $Val extends UserInfoUserInfoPositionEntity>
    implements $UserInfoUserInfoPositionEntityCopyWith<$Res> {
  _$UserInfoUserInfoPositionEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserInfoUserInfoPositionEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserInfoUserInfoPositionEntityImplCopyWith<$Res>
    implements $UserInfoUserInfoPositionEntityCopyWith<$Res> {
  factory _$$UserInfoUserInfoPositionEntityImplCopyWith(
          _$UserInfoUserInfoPositionEntityImpl value,
          $Res Function(_$UserInfoUserInfoPositionEntityImpl) then) =
      __$$UserInfoUserInfoPositionEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String name});
}

/// @nodoc
class __$$UserInfoUserInfoPositionEntityImplCopyWithImpl<$Res>
    extends _$UserInfoUserInfoPositionEntityCopyWithImpl<$Res,
        _$UserInfoUserInfoPositionEntityImpl>
    implements _$$UserInfoUserInfoPositionEntityImplCopyWith<$Res> {
  __$$UserInfoUserInfoPositionEntityImplCopyWithImpl(
      _$UserInfoUserInfoPositionEntityImpl _value,
      $Res Function(_$UserInfoUserInfoPositionEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of UserInfoUserInfoPositionEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
  }) {
    return _then(_$UserInfoUserInfoPositionEntityImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserInfoUserInfoPositionEntityImpl
    implements _UserInfoUserInfoPositionEntity {
  _$UserInfoUserInfoPositionEntityImpl({required this.id, required this.name});

  factory _$UserInfoUserInfoPositionEntityImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$UserInfoUserInfoPositionEntityImplFromJson(json);

  @override
  int id;
  @override
  String name;

  @override
  String toString() {
    return 'UserInfoUserInfoPositionEntity(id: $id, name: $name)';
  }

  /// Create a copy of UserInfoUserInfoPositionEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserInfoUserInfoPositionEntityImplCopyWith<
          _$UserInfoUserInfoPositionEntityImpl>
      get copyWith => __$$UserInfoUserInfoPositionEntityImplCopyWithImpl<
          _$UserInfoUserInfoPositionEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserInfoUserInfoPositionEntityImplToJson(
      this,
    );
  }
}

abstract class _UserInfoUserInfoPositionEntity
    implements UserInfoUserInfoPositionEntity {
  factory _UserInfoUserInfoPositionEntity(
      {required int id,
      required String name}) = _$UserInfoUserInfoPositionEntityImpl;

  factory _UserInfoUserInfoPositionEntity.fromJson(Map<String, dynamic> json) =
      _$UserInfoUserInfoPositionEntityImpl.fromJson;

  @override
  int get id;
  set id(int value);
  @override
  String get name;
  set name(String value);

  /// Create a copy of UserInfoUserInfoPositionEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserInfoUserInfoPositionEntityImplCopyWith<
          _$UserInfoUserInfoPositionEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}

UserInfoUserInfoDivisionEntity _$UserInfoUserInfoDivisionEntityFromJson(
    Map<String, dynamic> json) {
  return _UserInfoUserInfoDivisionEntity.fromJson(json);
}

/// @nodoc
mixin _$UserInfoUserInfoDivisionEntity {
  int get id => throw _privateConstructorUsedError;
  set id(int value) => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  set name(String value) => throw _privateConstructorUsedError;
  int get level => throw _privateConstructorUsedError;
  set level(int value) => throw _privateConstructorUsedError;

  /// Serializes this UserInfoUserInfoDivisionEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserInfoUserInfoDivisionEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserInfoUserInfoDivisionEntityCopyWith<UserInfoUserInfoDivisionEntity>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserInfoUserInfoDivisionEntityCopyWith<$Res> {
  factory $UserInfoUserInfoDivisionEntityCopyWith(
          UserInfoUserInfoDivisionEntity value,
          $Res Function(UserInfoUserInfoDivisionEntity) then) =
      _$UserInfoUserInfoDivisionEntityCopyWithImpl<$Res,
          UserInfoUserInfoDivisionEntity>;
  @useResult
  $Res call({int id, String name, int level});
}

/// @nodoc
class _$UserInfoUserInfoDivisionEntityCopyWithImpl<$Res,
        $Val extends UserInfoUserInfoDivisionEntity>
    implements $UserInfoUserInfoDivisionEntityCopyWith<$Res> {
  _$UserInfoUserInfoDivisionEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserInfoUserInfoDivisionEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? level = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      level: null == level
          ? _value.level
          : level // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserInfoUserInfoDivisionEntityImplCopyWith<$Res>
    implements $UserInfoUserInfoDivisionEntityCopyWith<$Res> {
  factory _$$UserInfoUserInfoDivisionEntityImplCopyWith(
          _$UserInfoUserInfoDivisionEntityImpl value,
          $Res Function(_$UserInfoUserInfoDivisionEntityImpl) then) =
      __$$UserInfoUserInfoDivisionEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String name, int level});
}

/// @nodoc
class __$$UserInfoUserInfoDivisionEntityImplCopyWithImpl<$Res>
    extends _$UserInfoUserInfoDivisionEntityCopyWithImpl<$Res,
        _$UserInfoUserInfoDivisionEntityImpl>
    implements _$$UserInfoUserInfoDivisionEntityImplCopyWith<$Res> {
  __$$UserInfoUserInfoDivisionEntityImplCopyWithImpl(
      _$UserInfoUserInfoDivisionEntityImpl _value,
      $Res Function(_$UserInfoUserInfoDivisionEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of UserInfoUserInfoDivisionEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? level = null,
  }) {
    return _then(_$UserInfoUserInfoDivisionEntityImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      level: null == level
          ? _value.level
          : level // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserInfoUserInfoDivisionEntityImpl
    implements _UserInfoUserInfoDivisionEntity {
  _$UserInfoUserInfoDivisionEntityImpl(
      {required this.id, required this.name, required this.level});

  factory _$UserInfoUserInfoDivisionEntityImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$UserInfoUserInfoDivisionEntityImplFromJson(json);

  @override
  int id;
  @override
  String name;
  @override
  int level;

  @override
  String toString() {
    return 'UserInfoUserInfoDivisionEntity(id: $id, name: $name, level: $level)';
  }

  /// Create a copy of UserInfoUserInfoDivisionEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserInfoUserInfoDivisionEntityImplCopyWith<
          _$UserInfoUserInfoDivisionEntityImpl>
      get copyWith => __$$UserInfoUserInfoDivisionEntityImplCopyWithImpl<
          _$UserInfoUserInfoDivisionEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserInfoUserInfoDivisionEntityImplToJson(
      this,
    );
  }
}

abstract class _UserInfoUserInfoDivisionEntity
    implements UserInfoUserInfoDivisionEntity {
  factory _UserInfoUserInfoDivisionEntity(
      {required int id,
      required String name,
      required int level}) = _$UserInfoUserInfoDivisionEntityImpl;

  factory _UserInfoUserInfoDivisionEntity.fromJson(Map<String, dynamic> json) =
      _$UserInfoUserInfoDivisionEntityImpl.fromJson;

  @override
  int get id;
  set id(int value);
  @override
  String get name;
  set name(String value);
  @override
  int get level;
  set level(int value);

  /// Create a copy of UserInfoUserInfoDivisionEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserInfoUserInfoDivisionEntityImplCopyWith<
          _$UserInfoUserInfoDivisionEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}

UserInfoUserInfoMainOrgEntity _$UserInfoUserInfoMainOrgEntityFromJson(
    Map<String, dynamic> json) {
  return _UserInfoUserInfoMainOrgEntity.fromJson(json);
}

/// @nodoc
mixin _$UserInfoUserInfoMainOrgEntity {
  int get id => throw _privateConstructorUsedError;
  set id(int value) => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  set name(String value) => throw _privateConstructorUsedError;

  /// Serializes this UserInfoUserInfoMainOrgEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserInfoUserInfoMainOrgEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserInfoUserInfoMainOrgEntityCopyWith<UserInfoUserInfoMainOrgEntity>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserInfoUserInfoMainOrgEntityCopyWith<$Res> {
  factory $UserInfoUserInfoMainOrgEntityCopyWith(
          UserInfoUserInfoMainOrgEntity value,
          $Res Function(UserInfoUserInfoMainOrgEntity) then) =
      _$UserInfoUserInfoMainOrgEntityCopyWithImpl<$Res,
          UserInfoUserInfoMainOrgEntity>;
  @useResult
  $Res call({int id, String name});
}

/// @nodoc
class _$UserInfoUserInfoMainOrgEntityCopyWithImpl<$Res,
        $Val extends UserInfoUserInfoMainOrgEntity>
    implements $UserInfoUserInfoMainOrgEntityCopyWith<$Res> {
  _$UserInfoUserInfoMainOrgEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserInfoUserInfoMainOrgEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserInfoUserInfoMainOrgEntityImplCopyWith<$Res>
    implements $UserInfoUserInfoMainOrgEntityCopyWith<$Res> {
  factory _$$UserInfoUserInfoMainOrgEntityImplCopyWith(
          _$UserInfoUserInfoMainOrgEntityImpl value,
          $Res Function(_$UserInfoUserInfoMainOrgEntityImpl) then) =
      __$$UserInfoUserInfoMainOrgEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String name});
}

/// @nodoc
class __$$UserInfoUserInfoMainOrgEntityImplCopyWithImpl<$Res>
    extends _$UserInfoUserInfoMainOrgEntityCopyWithImpl<$Res,
        _$UserInfoUserInfoMainOrgEntityImpl>
    implements _$$UserInfoUserInfoMainOrgEntityImplCopyWith<$Res> {
  __$$UserInfoUserInfoMainOrgEntityImplCopyWithImpl(
      _$UserInfoUserInfoMainOrgEntityImpl _value,
      $Res Function(_$UserInfoUserInfoMainOrgEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of UserInfoUserInfoMainOrgEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
  }) {
    return _then(_$UserInfoUserInfoMainOrgEntityImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserInfoUserInfoMainOrgEntityImpl
    implements _UserInfoUserInfoMainOrgEntity {
  _$UserInfoUserInfoMainOrgEntityImpl({required this.id, required this.name});

  factory _$UserInfoUserInfoMainOrgEntityImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$UserInfoUserInfoMainOrgEntityImplFromJson(json);

  @override
  int id;
  @override
  String name;

  @override
  String toString() {
    return 'UserInfoUserInfoMainOrgEntity(id: $id, name: $name)';
  }

  /// Create a copy of UserInfoUserInfoMainOrgEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserInfoUserInfoMainOrgEntityImplCopyWith<
          _$UserInfoUserInfoMainOrgEntityImpl>
      get copyWith => __$$UserInfoUserInfoMainOrgEntityImplCopyWithImpl<
          _$UserInfoUserInfoMainOrgEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserInfoUserInfoMainOrgEntityImplToJson(
      this,
    );
  }
}

abstract class _UserInfoUserInfoMainOrgEntity
    implements UserInfoUserInfoMainOrgEntity {
  factory _UserInfoUserInfoMainOrgEntity(
      {required int id,
      required String name}) = _$UserInfoUserInfoMainOrgEntityImpl;

  factory _UserInfoUserInfoMainOrgEntity.fromJson(Map<String, dynamic> json) =
      _$UserInfoUserInfoMainOrgEntityImpl.fromJson;

  @override
  int get id;
  set id(int value);
  @override
  String get name;
  set name(String value);

  /// Create a copy of UserInfoUserInfoMainOrgEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserInfoUserInfoMainOrgEntityImplCopyWith<
          _$UserInfoUserInfoMainOrgEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}

UserInfoAuditHistoryEntity _$UserInfoAuditHistoryEntityFromJson(
    Map<String, dynamic> json) {
  return _UserInfoAuditHistoryEntity.fromJson(json);
}

/// @nodoc
mixin _$UserInfoAuditHistoryEntity {
  int get id => throw _privateConstructorUsedError;
  set id(int value) => throw _privateConstructorUsedError;
  String get createdAt => throw _privateConstructorUsedError;
  set createdAt(String value) => throw _privateConstructorUsedError;
  String? get openAt => throw _privateConstructorUsedError;
  set openAt(String? value) => throw _privateConstructorUsedError;
  int get resultValue => throw _privateConstructorUsedError;
  set resultValue(int value) => throw _privateConstructorUsedError;
  bool get passed => throw _privateConstructorUsedError;
  set passed(bool value) => throw _privateConstructorUsedError;
  bool get audit => throw _privateConstructorUsedError;
  set audit(bool value) => throw _privateConstructorUsedError;
  int get divisionId => throw _privateConstructorUsedError;
  set divisionId(int value) => throw _privateConstructorUsedError;
  String get userGUID => throw _privateConstructorUsedError;
  set userGUID(String value) => throw _privateConstructorUsedError;
  String get employeeGUID => throw _privateConstructorUsedError;
  set employeeGUID(String value) => throw _privateConstructorUsedError;
  String get testGUID => throw _privateConstructorUsedError;
  set testGUID(String value) => throw _privateConstructorUsedError;
  List<UserInfoAuditHistoryResultDetailsEntity> get resultDetails =>
      throw _privateConstructorUsedError;
  set resultDetails(List<UserInfoAuditHistoryResultDetailsEntity> value) =>
      throw _privateConstructorUsedError;
  String get userName => throw _privateConstructorUsedError;
  set userName(String value) => throw _privateConstructorUsedError;
  int get testLevel => throw _privateConstructorUsedError;
  set testLevel(int value) => throw _privateConstructorUsedError;
  String get testName => throw _privateConstructorUsedError;
  set testName(String value) => throw _privateConstructorUsedError;

  /// Serializes this UserInfoAuditHistoryEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserInfoAuditHistoryEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserInfoAuditHistoryEntityCopyWith<UserInfoAuditHistoryEntity>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserInfoAuditHistoryEntityCopyWith<$Res> {
  factory $UserInfoAuditHistoryEntityCopyWith(UserInfoAuditHistoryEntity value,
          $Res Function(UserInfoAuditHistoryEntity) then) =
      _$UserInfoAuditHistoryEntityCopyWithImpl<$Res,
          UserInfoAuditHistoryEntity>;
  @useResult
  $Res call(
      {int id,
      String createdAt,
      String? openAt,
      int resultValue,
      bool passed,
      bool audit,
      int divisionId,
      String userGUID,
      String employeeGUID,
      String testGUID,
      List<UserInfoAuditHistoryResultDetailsEntity> resultDetails,
      String userName,
      int testLevel,
      String testName});
}

/// @nodoc
class _$UserInfoAuditHistoryEntityCopyWithImpl<$Res,
        $Val extends UserInfoAuditHistoryEntity>
    implements $UserInfoAuditHistoryEntityCopyWith<$Res> {
  _$UserInfoAuditHistoryEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserInfoAuditHistoryEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? createdAt = null,
    Object? openAt = freezed,
    Object? resultValue = null,
    Object? passed = null,
    Object? audit = null,
    Object? divisionId = null,
    Object? userGUID = null,
    Object? employeeGUID = null,
    Object? testGUID = null,
    Object? resultDetails = null,
    Object? userName = null,
    Object? testLevel = null,
    Object? testName = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
      openAt: freezed == openAt
          ? _value.openAt
          : openAt // ignore: cast_nullable_to_non_nullable
              as String?,
      resultValue: null == resultValue
          ? _value.resultValue
          : resultValue // ignore: cast_nullable_to_non_nullable
              as int,
      passed: null == passed
          ? _value.passed
          : passed // ignore: cast_nullable_to_non_nullable
              as bool,
      audit: null == audit
          ? _value.audit
          : audit // ignore: cast_nullable_to_non_nullable
              as bool,
      divisionId: null == divisionId
          ? _value.divisionId
          : divisionId // ignore: cast_nullable_to_non_nullable
              as int,
      userGUID: null == userGUID
          ? _value.userGUID
          : userGUID // ignore: cast_nullable_to_non_nullable
              as String,
      employeeGUID: null == employeeGUID
          ? _value.employeeGUID
          : employeeGUID // ignore: cast_nullable_to_non_nullable
              as String,
      testGUID: null == testGUID
          ? _value.testGUID
          : testGUID // ignore: cast_nullable_to_non_nullable
              as String,
      resultDetails: null == resultDetails
          ? _value.resultDetails
          : resultDetails // ignore: cast_nullable_to_non_nullable
              as List<UserInfoAuditHistoryResultDetailsEntity>,
      userName: null == userName
          ? _value.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String,
      testLevel: null == testLevel
          ? _value.testLevel
          : testLevel // ignore: cast_nullable_to_non_nullable
              as int,
      testName: null == testName
          ? _value.testName
          : testName // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserInfoAuditHistoryEntityImplCopyWith<$Res>
    implements $UserInfoAuditHistoryEntityCopyWith<$Res> {
  factory _$$UserInfoAuditHistoryEntityImplCopyWith(
          _$UserInfoAuditHistoryEntityImpl value,
          $Res Function(_$UserInfoAuditHistoryEntityImpl) then) =
      __$$UserInfoAuditHistoryEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String createdAt,
      String? openAt,
      int resultValue,
      bool passed,
      bool audit,
      int divisionId,
      String userGUID,
      String employeeGUID,
      String testGUID,
      List<UserInfoAuditHistoryResultDetailsEntity> resultDetails,
      String userName,
      int testLevel,
      String testName});
}

/// @nodoc
class __$$UserInfoAuditHistoryEntityImplCopyWithImpl<$Res>
    extends _$UserInfoAuditHistoryEntityCopyWithImpl<$Res,
        _$UserInfoAuditHistoryEntityImpl>
    implements _$$UserInfoAuditHistoryEntityImplCopyWith<$Res> {
  __$$UserInfoAuditHistoryEntityImplCopyWithImpl(
      _$UserInfoAuditHistoryEntityImpl _value,
      $Res Function(_$UserInfoAuditHistoryEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of UserInfoAuditHistoryEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? createdAt = null,
    Object? openAt = freezed,
    Object? resultValue = null,
    Object? passed = null,
    Object? audit = null,
    Object? divisionId = null,
    Object? userGUID = null,
    Object? employeeGUID = null,
    Object? testGUID = null,
    Object? resultDetails = null,
    Object? userName = null,
    Object? testLevel = null,
    Object? testName = null,
  }) {
    return _then(_$UserInfoAuditHistoryEntityImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
      openAt: freezed == openAt
          ? _value.openAt
          : openAt // ignore: cast_nullable_to_non_nullable
              as String?,
      resultValue: null == resultValue
          ? _value.resultValue
          : resultValue // ignore: cast_nullable_to_non_nullable
              as int,
      passed: null == passed
          ? _value.passed
          : passed // ignore: cast_nullable_to_non_nullable
              as bool,
      audit: null == audit
          ? _value.audit
          : audit // ignore: cast_nullable_to_non_nullable
              as bool,
      divisionId: null == divisionId
          ? _value.divisionId
          : divisionId // ignore: cast_nullable_to_non_nullable
              as int,
      userGUID: null == userGUID
          ? _value.userGUID
          : userGUID // ignore: cast_nullable_to_non_nullable
              as String,
      employeeGUID: null == employeeGUID
          ? _value.employeeGUID
          : employeeGUID // ignore: cast_nullable_to_non_nullable
              as String,
      testGUID: null == testGUID
          ? _value.testGUID
          : testGUID // ignore: cast_nullable_to_non_nullable
              as String,
      resultDetails: null == resultDetails
          ? _value.resultDetails
          : resultDetails // ignore: cast_nullable_to_non_nullable
              as List<UserInfoAuditHistoryResultDetailsEntity>,
      userName: null == userName
          ? _value.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String,
      testLevel: null == testLevel
          ? _value.testLevel
          : testLevel // ignore: cast_nullable_to_non_nullable
              as int,
      testName: null == testName
          ? _value.testName
          : testName // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserInfoAuditHistoryEntityImpl implements _UserInfoAuditHistoryEntity {
  _$UserInfoAuditHistoryEntityImpl(
      {required this.id,
      required this.createdAt,
      required this.openAt,
      required this.resultValue,
      required this.passed,
      required this.audit,
      required this.divisionId,
      required this.userGUID,
      required this.employeeGUID,
      required this.testGUID,
      required this.resultDetails,
      required this.userName,
      required this.testLevel,
      required this.testName});

  factory _$UserInfoAuditHistoryEntityImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$UserInfoAuditHistoryEntityImplFromJson(json);

  @override
  int id;
  @override
  String createdAt;
  @override
  String? openAt;
  @override
  int resultValue;
  @override
  bool passed;
  @override
  bool audit;
  @override
  int divisionId;
  @override
  String userGUID;
  @override
  String employeeGUID;
  @override
  String testGUID;
  @override
  List<UserInfoAuditHistoryResultDetailsEntity> resultDetails;
  @override
  String userName;
  @override
  int testLevel;
  @override
  String testName;

  @override
  String toString() {
    return 'UserInfoAuditHistoryEntity(id: $id, createdAt: $createdAt, openAt: $openAt, resultValue: $resultValue, passed: $passed, audit: $audit, divisionId: $divisionId, userGUID: $userGUID, employeeGUID: $employeeGUID, testGUID: $testGUID, resultDetails: $resultDetails, userName: $userName, testLevel: $testLevel, testName: $testName)';
  }

  /// Create a copy of UserInfoAuditHistoryEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserInfoAuditHistoryEntityImplCopyWith<_$UserInfoAuditHistoryEntityImpl>
      get copyWith => __$$UserInfoAuditHistoryEntityImplCopyWithImpl<
          _$UserInfoAuditHistoryEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserInfoAuditHistoryEntityImplToJson(
      this,
    );
  }
}

abstract class _UserInfoAuditHistoryEntity
    implements UserInfoAuditHistoryEntity {
  factory _UserInfoAuditHistoryEntity(
      {required int id,
      required String createdAt,
      required String? openAt,
      required int resultValue,
      required bool passed,
      required bool audit,
      required int divisionId,
      required String userGUID,
      required String employeeGUID,
      required String testGUID,
      required List<UserInfoAuditHistoryResultDetailsEntity> resultDetails,
      required String userName,
      required int testLevel,
      required String testName}) = _$UserInfoAuditHistoryEntityImpl;

  factory _UserInfoAuditHistoryEntity.fromJson(Map<String, dynamic> json) =
      _$UserInfoAuditHistoryEntityImpl.fromJson;

  @override
  int get id;
  set id(int value);
  @override
  String get createdAt;
  set createdAt(String value);
  @override
  String? get openAt;
  set openAt(String? value);
  @override
  int get resultValue;
  set resultValue(int value);
  @override
  bool get passed;
  set passed(bool value);
  @override
  bool get audit;
  set audit(bool value);
  @override
  int get divisionId;
  set divisionId(int value);
  @override
  String get userGUID;
  set userGUID(String value);
  @override
  String get employeeGUID;
  set employeeGUID(String value);
  @override
  String get testGUID;
  set testGUID(String value);
  @override
  List<UserInfoAuditHistoryResultDetailsEntity> get resultDetails;
  set resultDetails(List<UserInfoAuditHistoryResultDetailsEntity> value);
  @override
  String get userName;
  set userName(String value);
  @override
  int get testLevel;
  set testLevel(int value);
  @override
  String get testName;
  set testName(String value);

  /// Create a copy of UserInfoAuditHistoryEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserInfoAuditHistoryEntityImplCopyWith<_$UserInfoAuditHistoryEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}

UserInfoAuditHistoryResultDetailsEntity
    _$UserInfoAuditHistoryResultDetailsEntityFromJson(
        Map<String, dynamic> json) {
  return _UserInfoAuditHistoryResultDetailsEntity.fromJson(json);
}

/// @nodoc
mixin _$UserInfoAuditHistoryResultDetailsEntity {
  int get id => throw _privateConstructorUsedError;
  set id(int value) => throw _privateConstructorUsedError;
  int get value => throw _privateConstructorUsedError;
  set value(int value) => throw _privateConstructorUsedError;
  String get comment => throw _privateConstructorUsedError;
  set comment(String value) => throw _privateConstructorUsedError;
  int get userTestId => throw _privateConstructorUsedError;
  set userTestId(int value) => throw _privateConstructorUsedError;
  int get questionId => throw _privateConstructorUsedError;
  set questionId(int value) => throw _privateConstructorUsedError;
  UserInfoAuditHistoryResultDetailsQuestionEntity get question =>
      throw _privateConstructorUsedError;
  set question(UserInfoAuditHistoryResultDetailsQuestionEntity value) =>
      throw _privateConstructorUsedError;

  /// Serializes this UserInfoAuditHistoryResultDetailsEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserInfoAuditHistoryResultDetailsEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserInfoAuditHistoryResultDetailsEntityCopyWith<
          UserInfoAuditHistoryResultDetailsEntity>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserInfoAuditHistoryResultDetailsEntityCopyWith<$Res> {
  factory $UserInfoAuditHistoryResultDetailsEntityCopyWith(
          UserInfoAuditHistoryResultDetailsEntity value,
          $Res Function(UserInfoAuditHistoryResultDetailsEntity) then) =
      _$UserInfoAuditHistoryResultDetailsEntityCopyWithImpl<$Res,
          UserInfoAuditHistoryResultDetailsEntity>;
  @useResult
  $Res call(
      {int id,
      int value,
      String comment,
      int userTestId,
      int questionId,
      UserInfoAuditHistoryResultDetailsQuestionEntity question});

  $UserInfoAuditHistoryResultDetailsQuestionEntityCopyWith<$Res> get question;
}

/// @nodoc
class _$UserInfoAuditHistoryResultDetailsEntityCopyWithImpl<$Res,
        $Val extends UserInfoAuditHistoryResultDetailsEntity>
    implements $UserInfoAuditHistoryResultDetailsEntityCopyWith<$Res> {
  _$UserInfoAuditHistoryResultDetailsEntityCopyWithImpl(
      this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserInfoAuditHistoryResultDetailsEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? value = null,
    Object? comment = null,
    Object? userTestId = null,
    Object? questionId = null,
    Object? question = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as int,
      comment: null == comment
          ? _value.comment
          : comment // ignore: cast_nullable_to_non_nullable
              as String,
      userTestId: null == userTestId
          ? _value.userTestId
          : userTestId // ignore: cast_nullable_to_non_nullable
              as int,
      questionId: null == questionId
          ? _value.questionId
          : questionId // ignore: cast_nullable_to_non_nullable
              as int,
      question: null == question
          ? _value.question
          : question // ignore: cast_nullable_to_non_nullable
              as UserInfoAuditHistoryResultDetailsQuestionEntity,
    ) as $Val);
  }

  /// Create a copy of UserInfoAuditHistoryResultDetailsEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserInfoAuditHistoryResultDetailsQuestionEntityCopyWith<$Res> get question {
    return $UserInfoAuditHistoryResultDetailsQuestionEntityCopyWith<$Res>(
        _value.question, (value) {
      return _then(_value.copyWith(question: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$UserInfoAuditHistoryResultDetailsEntityImplCopyWith<$Res>
    implements $UserInfoAuditHistoryResultDetailsEntityCopyWith<$Res> {
  factory _$$UserInfoAuditHistoryResultDetailsEntityImplCopyWith(
          _$UserInfoAuditHistoryResultDetailsEntityImpl value,
          $Res Function(_$UserInfoAuditHistoryResultDetailsEntityImpl) then) =
      __$$UserInfoAuditHistoryResultDetailsEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      int value,
      String comment,
      int userTestId,
      int questionId,
      UserInfoAuditHistoryResultDetailsQuestionEntity question});

  @override
  $UserInfoAuditHistoryResultDetailsQuestionEntityCopyWith<$Res> get question;
}

/// @nodoc
class __$$UserInfoAuditHistoryResultDetailsEntityImplCopyWithImpl<$Res>
    extends _$UserInfoAuditHistoryResultDetailsEntityCopyWithImpl<$Res,
        _$UserInfoAuditHistoryResultDetailsEntityImpl>
    implements _$$UserInfoAuditHistoryResultDetailsEntityImplCopyWith<$Res> {
  __$$UserInfoAuditHistoryResultDetailsEntityImplCopyWithImpl(
      _$UserInfoAuditHistoryResultDetailsEntityImpl _value,
      $Res Function(_$UserInfoAuditHistoryResultDetailsEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of UserInfoAuditHistoryResultDetailsEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? value = null,
    Object? comment = null,
    Object? userTestId = null,
    Object? questionId = null,
    Object? question = null,
  }) {
    return _then(_$UserInfoAuditHistoryResultDetailsEntityImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as int,
      comment: null == comment
          ? _value.comment
          : comment // ignore: cast_nullable_to_non_nullable
              as String,
      userTestId: null == userTestId
          ? _value.userTestId
          : userTestId // ignore: cast_nullable_to_non_nullable
              as int,
      questionId: null == questionId
          ? _value.questionId
          : questionId // ignore: cast_nullable_to_non_nullable
              as int,
      question: null == question
          ? _value.question
          : question // ignore: cast_nullable_to_non_nullable
              as UserInfoAuditHistoryResultDetailsQuestionEntity,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserInfoAuditHistoryResultDetailsEntityImpl
    implements _UserInfoAuditHistoryResultDetailsEntity {
  _$UserInfoAuditHistoryResultDetailsEntityImpl(
      {required this.id,
      required this.value,
      required this.comment,
      required this.userTestId,
      required this.questionId,
      required this.question});

  factory _$UserInfoAuditHistoryResultDetailsEntityImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$UserInfoAuditHistoryResultDetailsEntityImplFromJson(json);

  @override
  int id;
  @override
  int value;
  @override
  String comment;
  @override
  int userTestId;
  @override
  int questionId;
  @override
  UserInfoAuditHistoryResultDetailsQuestionEntity question;

  @override
  String toString() {
    return 'UserInfoAuditHistoryResultDetailsEntity(id: $id, value: $value, comment: $comment, userTestId: $userTestId, questionId: $questionId, question: $question)';
  }

  /// Create a copy of UserInfoAuditHistoryResultDetailsEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserInfoAuditHistoryResultDetailsEntityImplCopyWith<
          _$UserInfoAuditHistoryResultDetailsEntityImpl>
      get copyWith =>
          __$$UserInfoAuditHistoryResultDetailsEntityImplCopyWithImpl<
              _$UserInfoAuditHistoryResultDetailsEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserInfoAuditHistoryResultDetailsEntityImplToJson(
      this,
    );
  }
}

abstract class _UserInfoAuditHistoryResultDetailsEntity
    implements UserInfoAuditHistoryResultDetailsEntity {
  factory _UserInfoAuditHistoryResultDetailsEntity(
          {required int id,
          required int value,
          required String comment,
          required int userTestId,
          required int questionId,
          required UserInfoAuditHistoryResultDetailsQuestionEntity question}) =
      _$UserInfoAuditHistoryResultDetailsEntityImpl;

  factory _UserInfoAuditHistoryResultDetailsEntity.fromJson(
          Map<String, dynamic> json) =
      _$UserInfoAuditHistoryResultDetailsEntityImpl.fromJson;

  @override
  int get id;
  set id(int value);
  @override
  int get value;
  set value(int value);
  @override
  String get comment;
  set comment(String value);
  @override
  int get userTestId;
  set userTestId(int value);
  @override
  int get questionId;
  set questionId(int value);
  @override
  UserInfoAuditHistoryResultDetailsQuestionEntity get question;
  set question(UserInfoAuditHistoryResultDetailsQuestionEntity value);

  /// Create a copy of UserInfoAuditHistoryResultDetailsEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserInfoAuditHistoryResultDetailsEntityImplCopyWith<
          _$UserInfoAuditHistoryResultDetailsEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}

UserInfoAuditHistoryResultDetailsQuestionEntity
    _$UserInfoAuditHistoryResultDetailsQuestionEntityFromJson(
        Map<String, dynamic> json) {
  return _UserInfoAuditHistoryResultDetailsQuestionEntity.fromJson(json);
}

/// @nodoc
mixin _$UserInfoAuditHistoryResultDetailsQuestionEntity {
  int get id => throw _privateConstructorUsedError;
  set id(int value) => throw _privateConstructorUsedError;
  String get value => throw _privateConstructorUsedError;
  set value(String value) => throw _privateConstructorUsedError;
  int get type => throw _privateConstructorUsedError;
  set type(int value) => throw _privateConstructorUsedError;
  int get level => throw _privateConstructorUsedError;
  set level(int value) => throw _privateConstructorUsedError;

  /// Serializes this UserInfoAuditHistoryResultDetailsQuestionEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserInfoAuditHistoryResultDetailsQuestionEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserInfoAuditHistoryResultDetailsQuestionEntityCopyWith<
          UserInfoAuditHistoryResultDetailsQuestionEntity>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserInfoAuditHistoryResultDetailsQuestionEntityCopyWith<$Res> {
  factory $UserInfoAuditHistoryResultDetailsQuestionEntityCopyWith(
          UserInfoAuditHistoryResultDetailsQuestionEntity value,
          $Res Function(UserInfoAuditHistoryResultDetailsQuestionEntity) then) =
      _$UserInfoAuditHistoryResultDetailsQuestionEntityCopyWithImpl<$Res,
          UserInfoAuditHistoryResultDetailsQuestionEntity>;
  @useResult
  $Res call({int id, String value, int type, int level});
}

/// @nodoc
class _$UserInfoAuditHistoryResultDetailsQuestionEntityCopyWithImpl<$Res,
        $Val extends UserInfoAuditHistoryResultDetailsQuestionEntity>
    implements $UserInfoAuditHistoryResultDetailsQuestionEntityCopyWith<$Res> {
  _$UserInfoAuditHistoryResultDetailsQuestionEntityCopyWithImpl(
      this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserInfoAuditHistoryResultDetailsQuestionEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? value = null,
    Object? type = null,
    Object? level = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as int,
      level: null == level
          ? _value.level
          : level // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserInfoAuditHistoryResultDetailsQuestionEntityImplCopyWith<
        $Res>
    implements $UserInfoAuditHistoryResultDetailsQuestionEntityCopyWith<$Res> {
  factory _$$UserInfoAuditHistoryResultDetailsQuestionEntityImplCopyWith(
          _$UserInfoAuditHistoryResultDetailsQuestionEntityImpl value,
          $Res Function(_$UserInfoAuditHistoryResultDetailsQuestionEntityImpl)
              then) =
      __$$UserInfoAuditHistoryResultDetailsQuestionEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String value, int type, int level});
}

/// @nodoc
class __$$UserInfoAuditHistoryResultDetailsQuestionEntityImplCopyWithImpl<$Res>
    extends _$UserInfoAuditHistoryResultDetailsQuestionEntityCopyWithImpl<$Res,
        _$UserInfoAuditHistoryResultDetailsQuestionEntityImpl>
    implements
        _$$UserInfoAuditHistoryResultDetailsQuestionEntityImplCopyWith<$Res> {
  __$$UserInfoAuditHistoryResultDetailsQuestionEntityImplCopyWithImpl(
      _$UserInfoAuditHistoryResultDetailsQuestionEntityImpl _value,
      $Res Function(_$UserInfoAuditHistoryResultDetailsQuestionEntityImpl)
          _then)
      : super(_value, _then);

  /// Create a copy of UserInfoAuditHistoryResultDetailsQuestionEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? value = null,
    Object? type = null,
    Object? level = null,
  }) {
    return _then(_$UserInfoAuditHistoryResultDetailsQuestionEntityImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as int,
      level: null == level
          ? _value.level
          : level // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserInfoAuditHistoryResultDetailsQuestionEntityImpl
    implements _UserInfoAuditHistoryResultDetailsQuestionEntity {
  _$UserInfoAuditHistoryResultDetailsQuestionEntityImpl(
      {required this.id,
      required this.value,
      required this.type,
      required this.level});

  factory _$UserInfoAuditHistoryResultDetailsQuestionEntityImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$UserInfoAuditHistoryResultDetailsQuestionEntityImplFromJson(json);

  @override
  int id;
  @override
  String value;
  @override
  int type;
  @override
  int level;

  @override
  String toString() {
    return 'UserInfoAuditHistoryResultDetailsQuestionEntity(id: $id, value: $value, type: $type, level: $level)';
  }

  /// Create a copy of UserInfoAuditHistoryResultDetailsQuestionEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserInfoAuditHistoryResultDetailsQuestionEntityImplCopyWith<
          _$UserInfoAuditHistoryResultDetailsQuestionEntityImpl>
      get copyWith =>
          __$$UserInfoAuditHistoryResultDetailsQuestionEntityImplCopyWithImpl<
                  _$UserInfoAuditHistoryResultDetailsQuestionEntityImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserInfoAuditHistoryResultDetailsQuestionEntityImplToJson(
      this,
    );
  }
}

abstract class _UserInfoAuditHistoryResultDetailsQuestionEntity
    implements UserInfoAuditHistoryResultDetailsQuestionEntity {
  factory _UserInfoAuditHistoryResultDetailsQuestionEntity(
          {required int id,
          required String value,
          required int type,
          required int level}) =
      _$UserInfoAuditHistoryResultDetailsQuestionEntityImpl;

  factory _UserInfoAuditHistoryResultDetailsQuestionEntity.fromJson(
          Map<String, dynamic> json) =
      _$UserInfoAuditHistoryResultDetailsQuestionEntityImpl.fromJson;

  @override
  int get id;
  set id(int value);
  @override
  String get value;
  set value(String value);
  @override
  int get type;
  set type(int value);
  @override
  int get level;
  set level(int value);

  /// Create a copy of UserInfoAuditHistoryResultDetailsQuestionEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserInfoAuditHistoryResultDetailsQuestionEntityImplCopyWith<
          _$UserInfoAuditHistoryResultDetailsQuestionEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}
