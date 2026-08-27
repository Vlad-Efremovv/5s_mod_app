// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attendance_get_all_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AttendanceGetAllEntity _$AttendanceGetAllEntityFromJson(
    Map<String, dynamic> json) {
  return _AttendanceGetAllEntity.fromJson(json);
}

/// @nodoc
mixin _$AttendanceGetAllEntity {
  List<AttendanceGetAllAllAttendanceEntity> get allAttendance =>
      throw _privateConstructorUsedError;
  set allAttendance(List<AttendanceGetAllAllAttendanceEntity> value) =>
      throw _privateConstructorUsedError;

  /// Serializes this AttendanceGetAllEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AttendanceGetAllEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AttendanceGetAllEntityCopyWith<AttendanceGetAllEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AttendanceGetAllEntityCopyWith<$Res> {
  factory $AttendanceGetAllEntityCopyWith(AttendanceGetAllEntity value,
          $Res Function(AttendanceGetAllEntity) then) =
      _$AttendanceGetAllEntityCopyWithImpl<$Res, AttendanceGetAllEntity>;
  @useResult
  $Res call({List<AttendanceGetAllAllAttendanceEntity> allAttendance});
}

/// @nodoc
class _$AttendanceGetAllEntityCopyWithImpl<$Res,
        $Val extends AttendanceGetAllEntity>
    implements $AttendanceGetAllEntityCopyWith<$Res> {
  _$AttendanceGetAllEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AttendanceGetAllEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? allAttendance = null,
  }) {
    return _then(_value.copyWith(
      allAttendance: null == allAttendance
          ? _value.allAttendance
          : allAttendance // ignore: cast_nullable_to_non_nullable
              as List<AttendanceGetAllAllAttendanceEntity>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AttendanceGetAllEntityImplCopyWith<$Res>
    implements $AttendanceGetAllEntityCopyWith<$Res> {
  factory _$$AttendanceGetAllEntityImplCopyWith(
          _$AttendanceGetAllEntityImpl value,
          $Res Function(_$AttendanceGetAllEntityImpl) then) =
      __$$AttendanceGetAllEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<AttendanceGetAllAllAttendanceEntity> allAttendance});
}

/// @nodoc
class __$$AttendanceGetAllEntityImplCopyWithImpl<$Res>
    extends _$AttendanceGetAllEntityCopyWithImpl<$Res,
        _$AttendanceGetAllEntityImpl>
    implements _$$AttendanceGetAllEntityImplCopyWith<$Res> {
  __$$AttendanceGetAllEntityImplCopyWithImpl(
      _$AttendanceGetAllEntityImpl _value,
      $Res Function(_$AttendanceGetAllEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of AttendanceGetAllEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? allAttendance = null,
  }) {
    return _then(_$AttendanceGetAllEntityImpl(
      allAttendance: null == allAttendance
          ? _value.allAttendance
          : allAttendance // ignore: cast_nullable_to_non_nullable
              as List<AttendanceGetAllAllAttendanceEntity>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AttendanceGetAllEntityImpl implements _AttendanceGetAllEntity {
  _$AttendanceGetAllEntityImpl({required this.allAttendance});

  factory _$AttendanceGetAllEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$AttendanceGetAllEntityImplFromJson(json);

  @override
  List<AttendanceGetAllAllAttendanceEntity> allAttendance;

  @override
  String toString() {
    return 'AttendanceGetAllEntity(allAttendance: $allAttendance)';
  }

  /// Create a copy of AttendanceGetAllEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AttendanceGetAllEntityImplCopyWith<_$AttendanceGetAllEntityImpl>
      get copyWith => __$$AttendanceGetAllEntityImplCopyWithImpl<
          _$AttendanceGetAllEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AttendanceGetAllEntityImplToJson(
      this,
    );
  }
}

abstract class _AttendanceGetAllEntity implements AttendanceGetAllEntity {
  factory _AttendanceGetAllEntity(
          {required List<AttendanceGetAllAllAttendanceEntity> allAttendance}) =
      _$AttendanceGetAllEntityImpl;

  factory _AttendanceGetAllEntity.fromJson(Map<String, dynamic> json) =
      _$AttendanceGetAllEntityImpl.fromJson;

  @override
  List<AttendanceGetAllAllAttendanceEntity> get allAttendance;
  set allAttendance(List<AttendanceGetAllAllAttendanceEntity> value);

  /// Create a copy of AttendanceGetAllEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AttendanceGetAllEntityImplCopyWith<_$AttendanceGetAllEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}

AttendanceGetAllAllAttendanceEntity
    _$AttendanceGetAllAllAttendanceEntityFromJson(Map<String, dynamic> json) {
  return _AttendanceGetAllAllAttendanceEntity.fromJson(json);
}

/// @nodoc
mixin _$AttendanceGetAllAllAttendanceEntity {
  int get id => throw _privateConstructorUsedError;
  set id(int value) => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  set name(String value) => throw _privateConstructorUsedError;
  int get level => throw _privateConstructorUsedError;
  set level(int value) => throw _privateConstructorUsedError;
  List<AttendanceGetAllAllAttendanceMembersEntity> get members =>
      throw _privateConstructorUsedError;
  set members(List<AttendanceGetAllAllAttendanceMembersEntity> value) =>
      throw _privateConstructorUsedError;
  List<AttendanceGetAllAllAttendanceAttendanceEntity> get attendance =>
      throw _privateConstructorUsedError;
  set attendance(List<AttendanceGetAllAllAttendanceAttendanceEntity> value) =>
      throw _privateConstructorUsedError;

  /// Serializes this AttendanceGetAllAllAttendanceEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AttendanceGetAllAllAttendanceEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AttendanceGetAllAllAttendanceEntityCopyWith<
          AttendanceGetAllAllAttendanceEntity>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AttendanceGetAllAllAttendanceEntityCopyWith<$Res> {
  factory $AttendanceGetAllAllAttendanceEntityCopyWith(
          AttendanceGetAllAllAttendanceEntity value,
          $Res Function(AttendanceGetAllAllAttendanceEntity) then) =
      _$AttendanceGetAllAllAttendanceEntityCopyWithImpl<$Res,
          AttendanceGetAllAllAttendanceEntity>;
  @useResult
  $Res call(
      {int id,
      String name,
      int level,
      List<AttendanceGetAllAllAttendanceMembersEntity> members,
      List<AttendanceGetAllAllAttendanceAttendanceEntity> attendance});
}

/// @nodoc
class _$AttendanceGetAllAllAttendanceEntityCopyWithImpl<$Res,
        $Val extends AttendanceGetAllAllAttendanceEntity>
    implements $AttendanceGetAllAllAttendanceEntityCopyWith<$Res> {
  _$AttendanceGetAllAllAttendanceEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AttendanceGetAllAllAttendanceEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? level = null,
    Object? members = null,
    Object? attendance = null,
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
      members: null == members
          ? _value.members
          : members // ignore: cast_nullable_to_non_nullable
              as List<AttendanceGetAllAllAttendanceMembersEntity>,
      attendance: null == attendance
          ? _value.attendance
          : attendance // ignore: cast_nullable_to_non_nullable
              as List<AttendanceGetAllAllAttendanceAttendanceEntity>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AttendanceGetAllAllAttendanceEntityImplCopyWith<$Res>
    implements $AttendanceGetAllAllAttendanceEntityCopyWith<$Res> {
  factory _$$AttendanceGetAllAllAttendanceEntityImplCopyWith(
          _$AttendanceGetAllAllAttendanceEntityImpl value,
          $Res Function(_$AttendanceGetAllAllAttendanceEntityImpl) then) =
      __$$AttendanceGetAllAllAttendanceEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String name,
      int level,
      List<AttendanceGetAllAllAttendanceMembersEntity> members,
      List<AttendanceGetAllAllAttendanceAttendanceEntity> attendance});
}

/// @nodoc
class __$$AttendanceGetAllAllAttendanceEntityImplCopyWithImpl<$Res>
    extends _$AttendanceGetAllAllAttendanceEntityCopyWithImpl<$Res,
        _$AttendanceGetAllAllAttendanceEntityImpl>
    implements _$$AttendanceGetAllAllAttendanceEntityImplCopyWith<$Res> {
  __$$AttendanceGetAllAllAttendanceEntityImplCopyWithImpl(
      _$AttendanceGetAllAllAttendanceEntityImpl _value,
      $Res Function(_$AttendanceGetAllAllAttendanceEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of AttendanceGetAllAllAttendanceEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? level = null,
    Object? members = null,
    Object? attendance = null,
  }) {
    return _then(_$AttendanceGetAllAllAttendanceEntityImpl(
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
      members: null == members
          ? _value.members
          : members // ignore: cast_nullable_to_non_nullable
              as List<AttendanceGetAllAllAttendanceMembersEntity>,
      attendance: null == attendance
          ? _value.attendance
          : attendance // ignore: cast_nullable_to_non_nullable
              as List<AttendanceGetAllAllAttendanceAttendanceEntity>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AttendanceGetAllAllAttendanceEntityImpl
    implements _AttendanceGetAllAllAttendanceEntity {
  _$AttendanceGetAllAllAttendanceEntityImpl(
      {required this.id,
      required this.name,
      required this.level,
      required this.members,
      required this.attendance});

  factory _$AttendanceGetAllAllAttendanceEntityImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$AttendanceGetAllAllAttendanceEntityImplFromJson(json);

  @override
  int id;
  @override
  String name;
  @override
  int level;
  @override
  List<AttendanceGetAllAllAttendanceMembersEntity> members;
  @override
  List<AttendanceGetAllAllAttendanceAttendanceEntity> attendance;

  @override
  String toString() {
    return 'AttendanceGetAllAllAttendanceEntity(id: $id, name: $name, level: $level, members: $members, attendance: $attendance)';
  }

  /// Create a copy of AttendanceGetAllAllAttendanceEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AttendanceGetAllAllAttendanceEntityImplCopyWith<
          _$AttendanceGetAllAllAttendanceEntityImpl>
      get copyWith => __$$AttendanceGetAllAllAttendanceEntityImplCopyWithImpl<
          _$AttendanceGetAllAllAttendanceEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AttendanceGetAllAllAttendanceEntityImplToJson(
      this,
    );
  }
}

abstract class _AttendanceGetAllAllAttendanceEntity
    implements AttendanceGetAllAllAttendanceEntity {
  factory _AttendanceGetAllAllAttendanceEntity(
      {required int id,
      required String name,
      required int level,
      required List<AttendanceGetAllAllAttendanceMembersEntity> members,
      required List<AttendanceGetAllAllAttendanceAttendanceEntity>
          attendance}) = _$AttendanceGetAllAllAttendanceEntityImpl;

  factory _AttendanceGetAllAllAttendanceEntity.fromJson(
          Map<String, dynamic> json) =
      _$AttendanceGetAllAllAttendanceEntityImpl.fromJson;

  @override
  int get id;
  set id(int value);
  @override
  String get name;
  set name(String value);
  @override
  int get level;
  set level(int value);
  @override
  List<AttendanceGetAllAllAttendanceMembersEntity> get members;
  set members(List<AttendanceGetAllAllAttendanceMembersEntity> value);
  @override
  List<AttendanceGetAllAllAttendanceAttendanceEntity> get attendance;
  set attendance(List<AttendanceGetAllAllAttendanceAttendanceEntity> value);

  /// Create a copy of AttendanceGetAllAllAttendanceEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AttendanceGetAllAllAttendanceEntityImplCopyWith<
          _$AttendanceGetAllAllAttendanceEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}

AttendanceGetAllAllAttendanceMembersEntity
    _$AttendanceGetAllAllAttendanceMembersEntityFromJson(
        Map<String, dynamic> json) {
  return _AttendanceGetAllAllAttendanceMembersEntity.fromJson(json);
}

/// @nodoc
mixin _$AttendanceGetAllAllAttendanceMembersEntity {
  @JsonKey(name: 'GUID')
  String get GUID => throw _privateConstructorUsedError;
  @JsonKey(name: 'GUID')
  set GUID(String value) => throw _privateConstructorUsedError;
  String get createdAt => throw _privateConstructorUsedError;
  set createdAt(String value) => throw _privateConstructorUsedError;
  String get updatedAt => throw _privateConstructorUsedError;
  set updatedAt(String value) => throw _privateConstructorUsedError;
  String get userName => throw _privateConstructorUsedError;
  set userName(String value) => throw _privateConstructorUsedError;
  String get fullName => throw _privateConstructorUsedError;
  set fullName(String value) => throw _privateConstructorUsedError;
  String get snils => throw _privateConstructorUsedError;
  set snils(String value) => throw _privateConstructorUsedError;
  int get roleId => throw _privateConstructorUsedError;
  set roleId(int value) => throw _privateConstructorUsedError;
  int get shiftId => throw _privateConstructorUsedError;
  set shiftId(int value) => throw _privateConstructorUsedError;
  int get divisionId => throw _privateConstructorUsedError;
  set divisionId(int value) => throw _privateConstructorUsedError;
  int get mainOrgId => throw _privateConstructorUsedError;
  set mainOrgId(int value) => throw _privateConstructorUsedError;
  int get positionId => throw _privateConstructorUsedError;
  set positionId(int value) => throw _privateConstructorUsedError;

  /// Serializes this AttendanceGetAllAllAttendanceMembersEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AttendanceGetAllAllAttendanceMembersEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AttendanceGetAllAllAttendanceMembersEntityCopyWith<
          AttendanceGetAllAllAttendanceMembersEntity>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AttendanceGetAllAllAttendanceMembersEntityCopyWith<$Res> {
  factory $AttendanceGetAllAllAttendanceMembersEntityCopyWith(
          AttendanceGetAllAllAttendanceMembersEntity value,
          $Res Function(AttendanceGetAllAllAttendanceMembersEntity) then) =
      _$AttendanceGetAllAllAttendanceMembersEntityCopyWithImpl<$Res,
          AttendanceGetAllAllAttendanceMembersEntity>;
  @useResult
  $Res call(
      {@JsonKey(name: 'GUID') String GUID,
      String createdAt,
      String updatedAt,
      String userName,
      String fullName,
      String snils,
      int roleId,
      int shiftId,
      int divisionId,
      int mainOrgId,
      int positionId});
}

/// @nodoc
class _$AttendanceGetAllAllAttendanceMembersEntityCopyWithImpl<$Res,
        $Val extends AttendanceGetAllAllAttendanceMembersEntity>
    implements $AttendanceGetAllAllAttendanceMembersEntityCopyWith<$Res> {
  _$AttendanceGetAllAllAttendanceMembersEntityCopyWithImpl(
      this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AttendanceGetAllAllAttendanceMembersEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? GUID = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? userName = null,
    Object? fullName = null,
    Object? snils = null,
    Object? roleId = null,
    Object? shiftId = null,
    Object? divisionId = null,
    Object? mainOrgId = null,
    Object? positionId = null,
  }) {
    return _then(_value.copyWith(
      GUID: null == GUID
          ? _value.GUID
          : GUID // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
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
      roleId: null == roleId
          ? _value.roleId
          : roleId // ignore: cast_nullable_to_non_nullable
              as int,
      shiftId: null == shiftId
          ? _value.shiftId
          : shiftId // ignore: cast_nullable_to_non_nullable
              as int,
      divisionId: null == divisionId
          ? _value.divisionId
          : divisionId // ignore: cast_nullable_to_non_nullable
              as int,
      mainOrgId: null == mainOrgId
          ? _value.mainOrgId
          : mainOrgId // ignore: cast_nullable_to_non_nullable
              as int,
      positionId: null == positionId
          ? _value.positionId
          : positionId // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AttendanceGetAllAllAttendanceMembersEntityImplCopyWith<$Res>
    implements $AttendanceGetAllAllAttendanceMembersEntityCopyWith<$Res> {
  factory _$$AttendanceGetAllAllAttendanceMembersEntityImplCopyWith(
          _$AttendanceGetAllAllAttendanceMembersEntityImpl value,
          $Res Function(_$AttendanceGetAllAllAttendanceMembersEntityImpl)
              then) =
      __$$AttendanceGetAllAllAttendanceMembersEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'GUID') String GUID,
      String createdAt,
      String updatedAt,
      String userName,
      String fullName,
      String snils,
      int roleId,
      int shiftId,
      int divisionId,
      int mainOrgId,
      int positionId});
}

/// @nodoc
class __$$AttendanceGetAllAllAttendanceMembersEntityImplCopyWithImpl<$Res>
    extends _$AttendanceGetAllAllAttendanceMembersEntityCopyWithImpl<$Res,
        _$AttendanceGetAllAllAttendanceMembersEntityImpl>
    implements _$$AttendanceGetAllAllAttendanceMembersEntityImplCopyWith<$Res> {
  __$$AttendanceGetAllAllAttendanceMembersEntityImplCopyWithImpl(
      _$AttendanceGetAllAllAttendanceMembersEntityImpl _value,
      $Res Function(_$AttendanceGetAllAllAttendanceMembersEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of AttendanceGetAllAllAttendanceMembersEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? GUID = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? userName = null,
    Object? fullName = null,
    Object? snils = null,
    Object? roleId = null,
    Object? shiftId = null,
    Object? divisionId = null,
    Object? mainOrgId = null,
    Object? positionId = null,
  }) {
    return _then(_$AttendanceGetAllAllAttendanceMembersEntityImpl(
      GUID: null == GUID
          ? _value.GUID
          : GUID // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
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
      roleId: null == roleId
          ? _value.roleId
          : roleId // ignore: cast_nullable_to_non_nullable
              as int,
      shiftId: null == shiftId
          ? _value.shiftId
          : shiftId // ignore: cast_nullable_to_non_nullable
              as int,
      divisionId: null == divisionId
          ? _value.divisionId
          : divisionId // ignore: cast_nullable_to_non_nullable
              as int,
      mainOrgId: null == mainOrgId
          ? _value.mainOrgId
          : mainOrgId // ignore: cast_nullable_to_non_nullable
              as int,
      positionId: null == positionId
          ? _value.positionId
          : positionId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AttendanceGetAllAllAttendanceMembersEntityImpl
    implements _AttendanceGetAllAllAttendanceMembersEntity {
  _$AttendanceGetAllAllAttendanceMembersEntityImpl(
      {@JsonKey(name: 'GUID') required this.GUID,
      required this.createdAt,
      required this.updatedAt,
      required this.userName,
      required this.fullName,
      required this.snils,
      required this.roleId,
      required this.shiftId,
      required this.divisionId,
      required this.mainOrgId,
      required this.positionId});

  factory _$AttendanceGetAllAllAttendanceMembersEntityImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$AttendanceGetAllAllAttendanceMembersEntityImplFromJson(json);

  @override
  @JsonKey(name: 'GUID')
  String GUID;
  @override
  String createdAt;
  @override
  String updatedAt;
  @override
  String userName;
  @override
  String fullName;
  @override
  String snils;
  @override
  int roleId;
  @override
  int shiftId;
  @override
  int divisionId;
  @override
  int mainOrgId;
  @override
  int positionId;

  @override
  String toString() {
    return 'AttendanceGetAllAllAttendanceMembersEntity(GUID: $GUID, createdAt: $createdAt, updatedAt: $updatedAt, userName: $userName, fullName: $fullName, snils: $snils, roleId: $roleId, shiftId: $shiftId, divisionId: $divisionId, mainOrgId: $mainOrgId, positionId: $positionId)';
  }

  /// Create a copy of AttendanceGetAllAllAttendanceMembersEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AttendanceGetAllAllAttendanceMembersEntityImplCopyWith<
          _$AttendanceGetAllAllAttendanceMembersEntityImpl>
      get copyWith =>
          __$$AttendanceGetAllAllAttendanceMembersEntityImplCopyWithImpl<
                  _$AttendanceGetAllAllAttendanceMembersEntityImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AttendanceGetAllAllAttendanceMembersEntityImplToJson(
      this,
    );
  }
}

abstract class _AttendanceGetAllAllAttendanceMembersEntity
    implements AttendanceGetAllAllAttendanceMembersEntity {
  factory _AttendanceGetAllAllAttendanceMembersEntity(
          {@JsonKey(name: 'GUID') required String GUID,
          required String createdAt,
          required String updatedAt,
          required String userName,
          required String fullName,
          required String snils,
          required int roleId,
          required int shiftId,
          required int divisionId,
          required int mainOrgId,
          required int positionId}) =
      _$AttendanceGetAllAllAttendanceMembersEntityImpl;

  factory _AttendanceGetAllAllAttendanceMembersEntity.fromJson(
          Map<String, dynamic> json) =
      _$AttendanceGetAllAllAttendanceMembersEntityImpl.fromJson;

  @override
  @JsonKey(name: 'GUID')
  String get GUID;
  @JsonKey(name: 'GUID')
  set GUID(String value);
  @override
  String get createdAt;
  set createdAt(String value);
  @override
  String get updatedAt;
  set updatedAt(String value);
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
  int get roleId;
  set roleId(int value);
  @override
  int get shiftId;
  set shiftId(int value);
  @override
  int get divisionId;
  set divisionId(int value);
  @override
  int get mainOrgId;
  set mainOrgId(int value);
  @override
  int get positionId;
  set positionId(int value);

  /// Create a copy of AttendanceGetAllAllAttendanceMembersEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AttendanceGetAllAllAttendanceMembersEntityImplCopyWith<
          _$AttendanceGetAllAllAttendanceMembersEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}

AttendanceGetAllAllAttendanceAttendanceEntity
    _$AttendanceGetAllAllAttendanceAttendanceEntityFromJson(
        Map<String, dynamic> json) {
  return _AttendanceGetAllAllAttendanceAttendanceEntity.fromJson(json);
}

/// @nodoc
mixin _$AttendanceGetAllAllAttendanceAttendanceEntity {
  int get id => throw _privateConstructorUsedError;
  set id(int value) => throw _privateConstructorUsedError;
  String get day => throw _privateConstructorUsedError;
  set day(String value) => throw _privateConstructorUsedError;
  int get time => throw _privateConstructorUsedError;
  set time(int value) => throw _privateConstructorUsedError;
  String get userGUID => throw _privateConstructorUsedError;
  set userGUID(String value) => throw _privateConstructorUsedError;
  String get fullName => throw _privateConstructorUsedError;
  set fullName(String value) => throw _privateConstructorUsedError;
  String get userName => throw _privateConstructorUsedError;
  set userName(String value) => throw _privateConstructorUsedError;

  /// Serializes this AttendanceGetAllAllAttendanceAttendanceEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AttendanceGetAllAllAttendanceAttendanceEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AttendanceGetAllAllAttendanceAttendanceEntityCopyWith<
          AttendanceGetAllAllAttendanceAttendanceEntity>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AttendanceGetAllAllAttendanceAttendanceEntityCopyWith<$Res> {
  factory $AttendanceGetAllAllAttendanceAttendanceEntityCopyWith(
          AttendanceGetAllAllAttendanceAttendanceEntity value,
          $Res Function(AttendanceGetAllAllAttendanceAttendanceEntity) then) =
      _$AttendanceGetAllAllAttendanceAttendanceEntityCopyWithImpl<$Res,
          AttendanceGetAllAllAttendanceAttendanceEntity>;
  @useResult
  $Res call(
      {int id,
      String day,
      int time,
      String userGUID,
      String fullName,
      String userName});
}

/// @nodoc
class _$AttendanceGetAllAllAttendanceAttendanceEntityCopyWithImpl<$Res,
        $Val extends AttendanceGetAllAllAttendanceAttendanceEntity>
    implements $AttendanceGetAllAllAttendanceAttendanceEntityCopyWith<$Res> {
  _$AttendanceGetAllAllAttendanceAttendanceEntityCopyWithImpl(
      this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AttendanceGetAllAllAttendanceAttendanceEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? day = null,
    Object? time = null,
    Object? userGUID = null,
    Object? fullName = null,
    Object? userName = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      day: null == day
          ? _value.day
          : day // ignore: cast_nullable_to_non_nullable
              as String,
      time: null == time
          ? _value.time
          : time // ignore: cast_nullable_to_non_nullable
              as int,
      userGUID: null == userGUID
          ? _value.userGUID
          : userGUID // ignore: cast_nullable_to_non_nullable
              as String,
      fullName: null == fullName
          ? _value.fullName
          : fullName // ignore: cast_nullable_to_non_nullable
              as String,
      userName: null == userName
          ? _value.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AttendanceGetAllAllAttendanceAttendanceEntityImplCopyWith<
        $Res>
    implements $AttendanceGetAllAllAttendanceAttendanceEntityCopyWith<$Res> {
  factory _$$AttendanceGetAllAllAttendanceAttendanceEntityImplCopyWith(
          _$AttendanceGetAllAllAttendanceAttendanceEntityImpl value,
          $Res Function(_$AttendanceGetAllAllAttendanceAttendanceEntityImpl)
              then) =
      __$$AttendanceGetAllAllAttendanceAttendanceEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String day,
      int time,
      String userGUID,
      String fullName,
      String userName});
}

/// @nodoc
class __$$AttendanceGetAllAllAttendanceAttendanceEntityImplCopyWithImpl<$Res>
    extends _$AttendanceGetAllAllAttendanceAttendanceEntityCopyWithImpl<$Res,
        _$AttendanceGetAllAllAttendanceAttendanceEntityImpl>
    implements
        _$$AttendanceGetAllAllAttendanceAttendanceEntityImplCopyWith<$Res> {
  __$$AttendanceGetAllAllAttendanceAttendanceEntityImplCopyWithImpl(
      _$AttendanceGetAllAllAttendanceAttendanceEntityImpl _value,
      $Res Function(_$AttendanceGetAllAllAttendanceAttendanceEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of AttendanceGetAllAllAttendanceAttendanceEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? day = null,
    Object? time = null,
    Object? userGUID = null,
    Object? fullName = null,
    Object? userName = null,
  }) {
    return _then(_$AttendanceGetAllAllAttendanceAttendanceEntityImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      day: null == day
          ? _value.day
          : day // ignore: cast_nullable_to_non_nullable
              as String,
      time: null == time
          ? _value.time
          : time // ignore: cast_nullable_to_non_nullable
              as int,
      userGUID: null == userGUID
          ? _value.userGUID
          : userGUID // ignore: cast_nullable_to_non_nullable
              as String,
      fullName: null == fullName
          ? _value.fullName
          : fullName // ignore: cast_nullable_to_non_nullable
              as String,
      userName: null == userName
          ? _value.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AttendanceGetAllAllAttendanceAttendanceEntityImpl
    implements _AttendanceGetAllAllAttendanceAttendanceEntity {
  _$AttendanceGetAllAllAttendanceAttendanceEntityImpl(
      {required this.id,
      required this.day,
      required this.time,
      required this.userGUID,
      required this.fullName,
      required this.userName});

  factory _$AttendanceGetAllAllAttendanceAttendanceEntityImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$AttendanceGetAllAllAttendanceAttendanceEntityImplFromJson(json);

  @override
  int id;
  @override
  String day;
  @override
  int time;
  @override
  String userGUID;
  @override
  String fullName;
  @override
  String userName;

  @override
  String toString() {
    return 'AttendanceGetAllAllAttendanceAttendanceEntity(id: $id, day: $day, time: $time, userGUID: $userGUID, fullName: $fullName, userName: $userName)';
  }

  /// Create a copy of AttendanceGetAllAllAttendanceAttendanceEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AttendanceGetAllAllAttendanceAttendanceEntityImplCopyWith<
          _$AttendanceGetAllAllAttendanceAttendanceEntityImpl>
      get copyWith =>
          __$$AttendanceGetAllAllAttendanceAttendanceEntityImplCopyWithImpl<
                  _$AttendanceGetAllAllAttendanceAttendanceEntityImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AttendanceGetAllAllAttendanceAttendanceEntityImplToJson(
      this,
    );
  }
}

abstract class _AttendanceGetAllAllAttendanceAttendanceEntity
    implements AttendanceGetAllAllAttendanceAttendanceEntity {
  factory _AttendanceGetAllAllAttendanceAttendanceEntity(
          {required int id,
          required String day,
          required int time,
          required String userGUID,
          required String fullName,
          required String userName}) =
      _$AttendanceGetAllAllAttendanceAttendanceEntityImpl;

  factory _AttendanceGetAllAllAttendanceAttendanceEntity.fromJson(
          Map<String, dynamic> json) =
      _$AttendanceGetAllAllAttendanceAttendanceEntityImpl.fromJson;

  @override
  int get id;
  set id(int value);
  @override
  String get day;
  set day(String value);
  @override
  int get time;
  set time(int value);
  @override
  String get userGUID;
  set userGUID(String value);
  @override
  String get fullName;
  set fullName(String value);
  @override
  String get userName;
  set userName(String value);

  /// Create a copy of AttendanceGetAllAllAttendanceAttendanceEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AttendanceGetAllAllAttendanceAttendanceEntityImplCopyWith<
          _$AttendanceGetAllAllAttendanceAttendanceEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}
