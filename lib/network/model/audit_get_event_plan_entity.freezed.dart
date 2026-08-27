// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'audit_get_event_plan_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AuditGetEventPlanEntity _$AuditGetEventPlanEntityFromJson(
    Map<String, dynamic> json) {
  return _AuditGetEventPlanEntity.fromJson(json);
}

/// @nodoc
mixin _$AuditGetEventPlanEntity {
  List<AuditGetEventPlanAssignedEntity>? get assigned =>
      throw _privateConstructorUsedError;
  set assigned(List<AuditGetEventPlanAssignedEntity>? value) =>
      throw _privateConstructorUsedError;
  List<AuditGetEventPlanPassedEntity>? get passed =>
      throw _privateConstructorUsedError;
  set passed(List<AuditGetEventPlanPassedEntity>? value) =>
      throw _privateConstructorUsedError;

  /// Serializes this AuditGetEventPlanEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AuditGetEventPlanEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AuditGetEventPlanEntityCopyWith<AuditGetEventPlanEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuditGetEventPlanEntityCopyWith<$Res> {
  factory $AuditGetEventPlanEntityCopyWith(AuditGetEventPlanEntity value,
          $Res Function(AuditGetEventPlanEntity) then) =
      _$AuditGetEventPlanEntityCopyWithImpl<$Res, AuditGetEventPlanEntity>;
  @useResult
  $Res call(
      {List<AuditGetEventPlanAssignedEntity>? assigned,
      List<AuditGetEventPlanPassedEntity>? passed});
}

/// @nodoc
class _$AuditGetEventPlanEntityCopyWithImpl<$Res,
        $Val extends AuditGetEventPlanEntity>
    implements $AuditGetEventPlanEntityCopyWith<$Res> {
  _$AuditGetEventPlanEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AuditGetEventPlanEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? assigned = freezed,
    Object? passed = freezed,
  }) {
    return _then(_value.copyWith(
      assigned: freezed == assigned
          ? _value.assigned
          : assigned // ignore: cast_nullable_to_non_nullable
              as List<AuditGetEventPlanAssignedEntity>?,
      passed: freezed == passed
          ? _value.passed
          : passed // ignore: cast_nullable_to_non_nullable
              as List<AuditGetEventPlanPassedEntity>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AuditGetEventPlanEntityImplCopyWith<$Res>
    implements $AuditGetEventPlanEntityCopyWith<$Res> {
  factory _$$AuditGetEventPlanEntityImplCopyWith(
          _$AuditGetEventPlanEntityImpl value,
          $Res Function(_$AuditGetEventPlanEntityImpl) then) =
      __$$AuditGetEventPlanEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<AuditGetEventPlanAssignedEntity>? assigned,
      List<AuditGetEventPlanPassedEntity>? passed});
}

/// @nodoc
class __$$AuditGetEventPlanEntityImplCopyWithImpl<$Res>
    extends _$AuditGetEventPlanEntityCopyWithImpl<$Res,
        _$AuditGetEventPlanEntityImpl>
    implements _$$AuditGetEventPlanEntityImplCopyWith<$Res> {
  __$$AuditGetEventPlanEntityImplCopyWithImpl(
      _$AuditGetEventPlanEntityImpl _value,
      $Res Function(_$AuditGetEventPlanEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuditGetEventPlanEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? assigned = freezed,
    Object? passed = freezed,
  }) {
    return _then(_$AuditGetEventPlanEntityImpl(
      assigned: freezed == assigned
          ? _value.assigned
          : assigned // ignore: cast_nullable_to_non_nullable
              as List<AuditGetEventPlanAssignedEntity>?,
      passed: freezed == passed
          ? _value.passed
          : passed // ignore: cast_nullable_to_non_nullable
              as List<AuditGetEventPlanPassedEntity>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AuditGetEventPlanEntityImpl implements _AuditGetEventPlanEntity {
  _$AuditGetEventPlanEntityImpl({required this.assigned, required this.passed});

  factory _$AuditGetEventPlanEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$AuditGetEventPlanEntityImplFromJson(json);

  @override
  List<AuditGetEventPlanAssignedEntity>? assigned;
  @override
  List<AuditGetEventPlanPassedEntity>? passed;

  @override
  String toString() {
    return 'AuditGetEventPlanEntity(assigned: $assigned, passed: $passed)';
  }

  /// Create a copy of AuditGetEventPlanEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AuditGetEventPlanEntityImplCopyWith<_$AuditGetEventPlanEntityImpl>
      get copyWith => __$$AuditGetEventPlanEntityImplCopyWithImpl<
          _$AuditGetEventPlanEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AuditGetEventPlanEntityImplToJson(
      this,
    );
  }
}

abstract class _AuditGetEventPlanEntity implements AuditGetEventPlanEntity {
  factory _AuditGetEventPlanEntity(
          {required List<AuditGetEventPlanAssignedEntity>? assigned,
          required List<AuditGetEventPlanPassedEntity>? passed}) =
      _$AuditGetEventPlanEntityImpl;

  factory _AuditGetEventPlanEntity.fromJson(Map<String, dynamic> json) =
      _$AuditGetEventPlanEntityImpl.fromJson;

  @override
  List<AuditGetEventPlanAssignedEntity>? get assigned;
  set assigned(List<AuditGetEventPlanAssignedEntity>? value);
  @override
  List<AuditGetEventPlanPassedEntity>? get passed;
  set passed(List<AuditGetEventPlanPassedEntity>? value);

  /// Create a copy of AuditGetEventPlanEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AuditGetEventPlanEntityImplCopyWith<_$AuditGetEventPlanEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}

AuditGetEventPlanAssignedEntity _$AuditGetEventPlanAssignedEntityFromJson(
    Map<String, dynamic> json) {
  return _AuditGetEventPlanAssignedEntity.fromJson(json);
}

/// @nodoc
mixin _$AuditGetEventPlanAssignedEntity {
  int get id => throw _privateConstructorUsedError;
  set id(int value) => throw _privateConstructorUsedError;
  String get createdAt => throw _privateConstructorUsedError;
  set createdAt(String value) => throw _privateConstructorUsedError;
  String get openAt => throw _privateConstructorUsedError;
  set openAt(String value) => throw _privateConstructorUsedError;
  int get resultValue => throw _privateConstructorUsedError;
  set resultValue(int value) => throw _privateConstructorUsedError;
  bool get passed => throw _privateConstructorUsedError;
  set passed(bool value) => throw _privateConstructorUsedError;
  bool get audit => throw _privateConstructorUsedError;
  set audit(bool value) => throw _privateConstructorUsedError;
  int get divisionId => throw _privateConstructorUsedError;
  set divisionId(int value) => throw _privateConstructorUsedError;
  int get shiftId => throw _privateConstructorUsedError;
  set shiftId(int value) => throw _privateConstructorUsedError;
  String get userGUID => throw _privateConstructorUsedError;
  set userGUID(String value) => throw _privateConstructorUsedError;
  String get employeeGUID => throw _privateConstructorUsedError;
  set employeeGUID(String value) => throw _privateConstructorUsedError;
  String get testGUID => throw _privateConstructorUsedError;
  set testGUID(String value) => throw _privateConstructorUsedError;
  String get userName => throw _privateConstructorUsedError;
  set userName(String value) => throw _privateConstructorUsedError;
  String get employeeName => throw _privateConstructorUsedError;
  set employeeName(String value) => throw _privateConstructorUsedError;
  String get testName => throw _privateConstructorUsedError;
  set testName(String value) => throw _privateConstructorUsedError;
  int get testLevel => throw _privateConstructorUsedError;
  set testLevel(int value) => throw _privateConstructorUsedError;
  dynamic get testPassed => throw _privateConstructorUsedError;
  set testPassed(dynamic value) => throw _privateConstructorUsedError;

  /// Serializes this AuditGetEventPlanAssignedEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AuditGetEventPlanAssignedEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AuditGetEventPlanAssignedEntityCopyWith<AuditGetEventPlanAssignedEntity>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuditGetEventPlanAssignedEntityCopyWith<$Res> {
  factory $AuditGetEventPlanAssignedEntityCopyWith(
          AuditGetEventPlanAssignedEntity value,
          $Res Function(AuditGetEventPlanAssignedEntity) then) =
      _$AuditGetEventPlanAssignedEntityCopyWithImpl<$Res,
          AuditGetEventPlanAssignedEntity>;
  @useResult
  $Res call(
      {int id,
      String createdAt,
      String openAt,
      int resultValue,
      bool passed,
      bool audit,
      int divisionId,
      int shiftId,
      String userGUID,
      String employeeGUID,
      String testGUID,
      String userName,
      String employeeName,
      String testName,
      int testLevel,
      dynamic testPassed});
}

/// @nodoc
class _$AuditGetEventPlanAssignedEntityCopyWithImpl<$Res,
        $Val extends AuditGetEventPlanAssignedEntity>
    implements $AuditGetEventPlanAssignedEntityCopyWith<$Res> {
  _$AuditGetEventPlanAssignedEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AuditGetEventPlanAssignedEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? createdAt = null,
    Object? openAt = null,
    Object? resultValue = null,
    Object? passed = null,
    Object? audit = null,
    Object? divisionId = null,
    Object? shiftId = null,
    Object? userGUID = null,
    Object? employeeGUID = null,
    Object? testGUID = null,
    Object? userName = null,
    Object? employeeName = null,
    Object? testName = null,
    Object? testLevel = null,
    Object? testPassed = freezed,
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
      openAt: null == openAt
          ? _value.openAt
          : openAt // ignore: cast_nullable_to_non_nullable
              as String,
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
      shiftId: null == shiftId
          ? _value.shiftId
          : shiftId // ignore: cast_nullable_to_non_nullable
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
      userName: null == userName
          ? _value.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String,
      employeeName: null == employeeName
          ? _value.employeeName
          : employeeName // ignore: cast_nullable_to_non_nullable
              as String,
      testName: null == testName
          ? _value.testName
          : testName // ignore: cast_nullable_to_non_nullable
              as String,
      testLevel: null == testLevel
          ? _value.testLevel
          : testLevel // ignore: cast_nullable_to_non_nullable
              as int,
      testPassed: freezed == testPassed
          ? _value.testPassed
          : testPassed // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AuditGetEventPlanAssignedEntityImplCopyWith<$Res>
    implements $AuditGetEventPlanAssignedEntityCopyWith<$Res> {
  factory _$$AuditGetEventPlanAssignedEntityImplCopyWith(
          _$AuditGetEventPlanAssignedEntityImpl value,
          $Res Function(_$AuditGetEventPlanAssignedEntityImpl) then) =
      __$$AuditGetEventPlanAssignedEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String createdAt,
      String openAt,
      int resultValue,
      bool passed,
      bool audit,
      int divisionId,
      int shiftId,
      String userGUID,
      String employeeGUID,
      String testGUID,
      String userName,
      String employeeName,
      String testName,
      int testLevel,
      dynamic testPassed});
}

/// @nodoc
class __$$AuditGetEventPlanAssignedEntityImplCopyWithImpl<$Res>
    extends _$AuditGetEventPlanAssignedEntityCopyWithImpl<$Res,
        _$AuditGetEventPlanAssignedEntityImpl>
    implements _$$AuditGetEventPlanAssignedEntityImplCopyWith<$Res> {
  __$$AuditGetEventPlanAssignedEntityImplCopyWithImpl(
      _$AuditGetEventPlanAssignedEntityImpl _value,
      $Res Function(_$AuditGetEventPlanAssignedEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuditGetEventPlanAssignedEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? createdAt = null,
    Object? openAt = null,
    Object? resultValue = null,
    Object? passed = null,
    Object? audit = null,
    Object? divisionId = null,
    Object? shiftId = null,
    Object? userGUID = null,
    Object? employeeGUID = null,
    Object? testGUID = null,
    Object? userName = null,
    Object? employeeName = null,
    Object? testName = null,
    Object? testLevel = null,
    Object? testPassed = freezed,
  }) {
    return _then(_$AuditGetEventPlanAssignedEntityImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
      openAt: null == openAt
          ? _value.openAt
          : openAt // ignore: cast_nullable_to_non_nullable
              as String,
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
      shiftId: null == shiftId
          ? _value.shiftId
          : shiftId // ignore: cast_nullable_to_non_nullable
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
      userName: null == userName
          ? _value.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String,
      employeeName: null == employeeName
          ? _value.employeeName
          : employeeName // ignore: cast_nullable_to_non_nullable
              as String,
      testName: null == testName
          ? _value.testName
          : testName // ignore: cast_nullable_to_non_nullable
              as String,
      testLevel: null == testLevel
          ? _value.testLevel
          : testLevel // ignore: cast_nullable_to_non_nullable
              as int,
      testPassed: freezed == testPassed
          ? _value.testPassed
          : testPassed // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AuditGetEventPlanAssignedEntityImpl
    implements _AuditGetEventPlanAssignedEntity {
  _$AuditGetEventPlanAssignedEntityImpl(
      {required this.id,
      required this.createdAt,
      required this.openAt,
      required this.resultValue,
      required this.passed,
      required this.audit,
      required this.divisionId,
      required this.shiftId,
      required this.userGUID,
      required this.employeeGUID,
      required this.testGUID,
      required this.userName,
      required this.employeeName,
      required this.testName,
      required this.testLevel,
      required this.testPassed});

  factory _$AuditGetEventPlanAssignedEntityImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$AuditGetEventPlanAssignedEntityImplFromJson(json);

  @override
  int id;
  @override
  String createdAt;
  @override
  String openAt;
  @override
  int resultValue;
  @override
  bool passed;
  @override
  bool audit;
  @override
  int divisionId;
  @override
  int shiftId;
  @override
  String userGUID;
  @override
  String employeeGUID;
  @override
  String testGUID;
  @override
  String userName;
  @override
  String employeeName;
  @override
  String testName;
  @override
  int testLevel;
  @override
  dynamic testPassed;

  @override
  String toString() {
    return 'AuditGetEventPlanAssignedEntity(id: $id, createdAt: $createdAt, openAt: $openAt, resultValue: $resultValue, passed: $passed, audit: $audit, divisionId: $divisionId, shiftId: $shiftId, userGUID: $userGUID, employeeGUID: $employeeGUID, testGUID: $testGUID, userName: $userName, employeeName: $employeeName, testName: $testName, testLevel: $testLevel, testPassed: $testPassed)';
  }

  /// Create a copy of AuditGetEventPlanAssignedEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AuditGetEventPlanAssignedEntityImplCopyWith<
          _$AuditGetEventPlanAssignedEntityImpl>
      get copyWith => __$$AuditGetEventPlanAssignedEntityImplCopyWithImpl<
          _$AuditGetEventPlanAssignedEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AuditGetEventPlanAssignedEntityImplToJson(
      this,
    );
  }
}

abstract class _AuditGetEventPlanAssignedEntity
    implements AuditGetEventPlanAssignedEntity {
  factory _AuditGetEventPlanAssignedEntity(
      {required int id,
      required String createdAt,
      required String openAt,
      required int resultValue,
      required bool passed,
      required bool audit,
      required int divisionId,
      required int shiftId,
      required String userGUID,
      required String employeeGUID,
      required String testGUID,
      required String userName,
      required String employeeName,
      required String testName,
      required int testLevel,
      required dynamic testPassed}) = _$AuditGetEventPlanAssignedEntityImpl;

  factory _AuditGetEventPlanAssignedEntity.fromJson(Map<String, dynamic> json) =
      _$AuditGetEventPlanAssignedEntityImpl.fromJson;

  @override
  int get id;
  set id(int value);
  @override
  String get createdAt;
  set createdAt(String value);
  @override
  String get openAt;
  set openAt(String value);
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
  int get shiftId;
  set shiftId(int value);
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
  String get userName;
  set userName(String value);
  @override
  String get employeeName;
  set employeeName(String value);
  @override
  String get testName;
  set testName(String value);
  @override
  int get testLevel;
  set testLevel(int value);
  @override
  dynamic get testPassed;
  set testPassed(dynamic value);

  /// Create a copy of AuditGetEventPlanAssignedEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AuditGetEventPlanAssignedEntityImplCopyWith<
          _$AuditGetEventPlanAssignedEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}

AuditGetEventPlanPassedEntity _$AuditGetEventPlanPassedEntityFromJson(
    Map<String, dynamic> json) {
  return _AuditGetEventPlanPassedEntity.fromJson(json);
}

/// @nodoc
mixin _$AuditGetEventPlanPassedEntity {
  int get id => throw _privateConstructorUsedError;
  set id(int value) => throw _privateConstructorUsedError;
  String get createdAt => throw _privateConstructorUsedError;
  set createdAt(String value) => throw _privateConstructorUsedError;
  String get openAt => throw _privateConstructorUsedError;
  set openAt(String value) => throw _privateConstructorUsedError;
  int get resultValue => throw _privateConstructorUsedError;
  set resultValue(int value) => throw _privateConstructorUsedError;
  bool get passed => throw _privateConstructorUsedError;
  set passed(bool value) => throw _privateConstructorUsedError;
  bool get audit => throw _privateConstructorUsedError;
  set audit(bool value) => throw _privateConstructorUsedError;
  int get divisionId => throw _privateConstructorUsedError;
  set divisionId(int value) => throw _privateConstructorUsedError;
  int get shiftId => throw _privateConstructorUsedError;
  set shiftId(int value) => throw _privateConstructorUsedError;
  String get userGUID => throw _privateConstructorUsedError;
  set userGUID(String value) => throw _privateConstructorUsedError;
  String get employeeGUID => throw _privateConstructorUsedError;
  set employeeGUID(String value) => throw _privateConstructorUsedError;
  String get testGUID => throw _privateConstructorUsedError;
  set testGUID(String value) => throw _privateConstructorUsedError;
  String get userName => throw _privateConstructorUsedError;
  set userName(String value) => throw _privateConstructorUsedError;
  String get employeeName => throw _privateConstructorUsedError;
  set employeeName(String value) => throw _privateConstructorUsedError;
  String get testName => throw _privateConstructorUsedError;
  set testName(String value) => throw _privateConstructorUsedError;
  int get testLevel => throw _privateConstructorUsedError;
  set testLevel(int value) => throw _privateConstructorUsedError;
  List<AuditGetEventPlanPassedTestPassedEntity> get testPassed =>
      throw _privateConstructorUsedError;
  set testPassed(List<AuditGetEventPlanPassedTestPassedEntity> value) =>
      throw _privateConstructorUsedError;

  /// Serializes this AuditGetEventPlanPassedEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AuditGetEventPlanPassedEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AuditGetEventPlanPassedEntityCopyWith<AuditGetEventPlanPassedEntity>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuditGetEventPlanPassedEntityCopyWith<$Res> {
  factory $AuditGetEventPlanPassedEntityCopyWith(
          AuditGetEventPlanPassedEntity value,
          $Res Function(AuditGetEventPlanPassedEntity) then) =
      _$AuditGetEventPlanPassedEntityCopyWithImpl<$Res,
          AuditGetEventPlanPassedEntity>;
  @useResult
  $Res call(
      {int id,
      String createdAt,
      String openAt,
      int resultValue,
      bool passed,
      bool audit,
      int divisionId,
      int shiftId,
      String userGUID,
      String employeeGUID,
      String testGUID,
      String userName,
      String employeeName,
      String testName,
      int testLevel,
      List<AuditGetEventPlanPassedTestPassedEntity> testPassed});
}

/// @nodoc
class _$AuditGetEventPlanPassedEntityCopyWithImpl<$Res,
        $Val extends AuditGetEventPlanPassedEntity>
    implements $AuditGetEventPlanPassedEntityCopyWith<$Res> {
  _$AuditGetEventPlanPassedEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AuditGetEventPlanPassedEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? createdAt = null,
    Object? openAt = null,
    Object? resultValue = null,
    Object? passed = null,
    Object? audit = null,
    Object? divisionId = null,
    Object? shiftId = null,
    Object? userGUID = null,
    Object? employeeGUID = null,
    Object? testGUID = null,
    Object? userName = null,
    Object? employeeName = null,
    Object? testName = null,
    Object? testLevel = null,
    Object? testPassed = null,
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
      openAt: null == openAt
          ? _value.openAt
          : openAt // ignore: cast_nullable_to_non_nullable
              as String,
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
      shiftId: null == shiftId
          ? _value.shiftId
          : shiftId // ignore: cast_nullable_to_non_nullable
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
      userName: null == userName
          ? _value.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String,
      employeeName: null == employeeName
          ? _value.employeeName
          : employeeName // ignore: cast_nullable_to_non_nullable
              as String,
      testName: null == testName
          ? _value.testName
          : testName // ignore: cast_nullable_to_non_nullable
              as String,
      testLevel: null == testLevel
          ? _value.testLevel
          : testLevel // ignore: cast_nullable_to_non_nullable
              as int,
      testPassed: null == testPassed
          ? _value.testPassed
          : testPassed // ignore: cast_nullable_to_non_nullable
              as List<AuditGetEventPlanPassedTestPassedEntity>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AuditGetEventPlanPassedEntityImplCopyWith<$Res>
    implements $AuditGetEventPlanPassedEntityCopyWith<$Res> {
  factory _$$AuditGetEventPlanPassedEntityImplCopyWith(
          _$AuditGetEventPlanPassedEntityImpl value,
          $Res Function(_$AuditGetEventPlanPassedEntityImpl) then) =
      __$$AuditGetEventPlanPassedEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String createdAt,
      String openAt,
      int resultValue,
      bool passed,
      bool audit,
      int divisionId,
      int shiftId,
      String userGUID,
      String employeeGUID,
      String testGUID,
      String userName,
      String employeeName,
      String testName,
      int testLevel,
      List<AuditGetEventPlanPassedTestPassedEntity> testPassed});
}

/// @nodoc
class __$$AuditGetEventPlanPassedEntityImplCopyWithImpl<$Res>
    extends _$AuditGetEventPlanPassedEntityCopyWithImpl<$Res,
        _$AuditGetEventPlanPassedEntityImpl>
    implements _$$AuditGetEventPlanPassedEntityImplCopyWith<$Res> {
  __$$AuditGetEventPlanPassedEntityImplCopyWithImpl(
      _$AuditGetEventPlanPassedEntityImpl _value,
      $Res Function(_$AuditGetEventPlanPassedEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuditGetEventPlanPassedEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? createdAt = null,
    Object? openAt = null,
    Object? resultValue = null,
    Object? passed = null,
    Object? audit = null,
    Object? divisionId = null,
    Object? shiftId = null,
    Object? userGUID = null,
    Object? employeeGUID = null,
    Object? testGUID = null,
    Object? userName = null,
    Object? employeeName = null,
    Object? testName = null,
    Object? testLevel = null,
    Object? testPassed = null,
  }) {
    return _then(_$AuditGetEventPlanPassedEntityImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
      openAt: null == openAt
          ? _value.openAt
          : openAt // ignore: cast_nullable_to_non_nullable
              as String,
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
      shiftId: null == shiftId
          ? _value.shiftId
          : shiftId // ignore: cast_nullable_to_non_nullable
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
      userName: null == userName
          ? _value.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String,
      employeeName: null == employeeName
          ? _value.employeeName
          : employeeName // ignore: cast_nullable_to_non_nullable
              as String,
      testName: null == testName
          ? _value.testName
          : testName // ignore: cast_nullable_to_non_nullable
              as String,
      testLevel: null == testLevel
          ? _value.testLevel
          : testLevel // ignore: cast_nullable_to_non_nullable
              as int,
      testPassed: null == testPassed
          ? _value.testPassed
          : testPassed // ignore: cast_nullable_to_non_nullable
              as List<AuditGetEventPlanPassedTestPassedEntity>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AuditGetEventPlanPassedEntityImpl
    implements _AuditGetEventPlanPassedEntity {
  _$AuditGetEventPlanPassedEntityImpl(
      {required this.id,
      required this.createdAt,
      required this.openAt,
      required this.resultValue,
      required this.passed,
      required this.audit,
      required this.divisionId,
      required this.shiftId,
      required this.userGUID,
      required this.employeeGUID,
      required this.testGUID,
      required this.userName,
      required this.employeeName,
      required this.testName,
      required this.testLevel,
      required this.testPassed});

  factory _$AuditGetEventPlanPassedEntityImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$AuditGetEventPlanPassedEntityImplFromJson(json);

  @override
  int id;
  @override
  String createdAt;
  @override
  String openAt;
  @override
  int resultValue;
  @override
  bool passed;
  @override
  bool audit;
  @override
  int divisionId;
  @override
  int shiftId;
  @override
  String userGUID;
  @override
  String employeeGUID;
  @override
  String testGUID;
  @override
  String userName;
  @override
  String employeeName;
  @override
  String testName;
  @override
  int testLevel;
  @override
  List<AuditGetEventPlanPassedTestPassedEntity> testPassed;

  @override
  String toString() {
    return 'AuditGetEventPlanPassedEntity(id: $id, createdAt: $createdAt, openAt: $openAt, resultValue: $resultValue, passed: $passed, audit: $audit, divisionId: $divisionId, shiftId: $shiftId, userGUID: $userGUID, employeeGUID: $employeeGUID, testGUID: $testGUID, userName: $userName, employeeName: $employeeName, testName: $testName, testLevel: $testLevel, testPassed: $testPassed)';
  }

  /// Create a copy of AuditGetEventPlanPassedEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AuditGetEventPlanPassedEntityImplCopyWith<
          _$AuditGetEventPlanPassedEntityImpl>
      get copyWith => __$$AuditGetEventPlanPassedEntityImplCopyWithImpl<
          _$AuditGetEventPlanPassedEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AuditGetEventPlanPassedEntityImplToJson(
      this,
    );
  }
}

abstract class _AuditGetEventPlanPassedEntity
    implements AuditGetEventPlanPassedEntity {
  factory _AuditGetEventPlanPassedEntity(
          {required int id,
          required String createdAt,
          required String openAt,
          required int resultValue,
          required bool passed,
          required bool audit,
          required int divisionId,
          required int shiftId,
          required String userGUID,
          required String employeeGUID,
          required String testGUID,
          required String userName,
          required String employeeName,
          required String testName,
          required int testLevel,
          required List<AuditGetEventPlanPassedTestPassedEntity> testPassed}) =
      _$AuditGetEventPlanPassedEntityImpl;

  factory _AuditGetEventPlanPassedEntity.fromJson(Map<String, dynamic> json) =
      _$AuditGetEventPlanPassedEntityImpl.fromJson;

  @override
  int get id;
  set id(int value);
  @override
  String get createdAt;
  set createdAt(String value);
  @override
  String get openAt;
  set openAt(String value);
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
  int get shiftId;
  set shiftId(int value);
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
  String get userName;
  set userName(String value);
  @override
  String get employeeName;
  set employeeName(String value);
  @override
  String get testName;
  set testName(String value);
  @override
  int get testLevel;
  set testLevel(int value);
  @override
  List<AuditGetEventPlanPassedTestPassedEntity> get testPassed;
  set testPassed(List<AuditGetEventPlanPassedTestPassedEntity> value);

  /// Create a copy of AuditGetEventPlanPassedEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AuditGetEventPlanPassedEntityImplCopyWith<
          _$AuditGetEventPlanPassedEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}

AuditGetEventPlanPassedTestPassedEntity
    _$AuditGetEventPlanPassedTestPassedEntityFromJson(
        Map<String, dynamic> json) {
  return _AuditGetEventPlanPassedTestPassedEntity.fromJson(json);
}

/// @nodoc
mixin _$AuditGetEventPlanPassedTestPassedEntity {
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
  AuditGetEventPlanPassedTestPassedQuestionEntity get question =>
      throw _privateConstructorUsedError;
  set question(AuditGetEventPlanPassedTestPassedQuestionEntity value) =>
      throw _privateConstructorUsedError;

  /// Serializes this AuditGetEventPlanPassedTestPassedEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AuditGetEventPlanPassedTestPassedEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AuditGetEventPlanPassedTestPassedEntityCopyWith<
          AuditGetEventPlanPassedTestPassedEntity>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuditGetEventPlanPassedTestPassedEntityCopyWith<$Res> {
  factory $AuditGetEventPlanPassedTestPassedEntityCopyWith(
          AuditGetEventPlanPassedTestPassedEntity value,
          $Res Function(AuditGetEventPlanPassedTestPassedEntity) then) =
      _$AuditGetEventPlanPassedTestPassedEntityCopyWithImpl<$Res,
          AuditGetEventPlanPassedTestPassedEntity>;
  @useResult
  $Res call(
      {int id,
      int value,
      String comment,
      int userTestId,
      int questionId,
      AuditGetEventPlanPassedTestPassedQuestionEntity question});

  $AuditGetEventPlanPassedTestPassedQuestionEntityCopyWith<$Res> get question;
}

/// @nodoc
class _$AuditGetEventPlanPassedTestPassedEntityCopyWithImpl<$Res,
        $Val extends AuditGetEventPlanPassedTestPassedEntity>
    implements $AuditGetEventPlanPassedTestPassedEntityCopyWith<$Res> {
  _$AuditGetEventPlanPassedTestPassedEntityCopyWithImpl(
      this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AuditGetEventPlanPassedTestPassedEntity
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
              as AuditGetEventPlanPassedTestPassedQuestionEntity,
    ) as $Val);
  }

  /// Create a copy of AuditGetEventPlanPassedTestPassedEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AuditGetEventPlanPassedTestPassedQuestionEntityCopyWith<$Res> get question {
    return $AuditGetEventPlanPassedTestPassedQuestionEntityCopyWith<$Res>(
        _value.question, (value) {
      return _then(_value.copyWith(question: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$AuditGetEventPlanPassedTestPassedEntityImplCopyWith<$Res>
    implements $AuditGetEventPlanPassedTestPassedEntityCopyWith<$Res> {
  factory _$$AuditGetEventPlanPassedTestPassedEntityImplCopyWith(
          _$AuditGetEventPlanPassedTestPassedEntityImpl value,
          $Res Function(_$AuditGetEventPlanPassedTestPassedEntityImpl) then) =
      __$$AuditGetEventPlanPassedTestPassedEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      int value,
      String comment,
      int userTestId,
      int questionId,
      AuditGetEventPlanPassedTestPassedQuestionEntity question});

  @override
  $AuditGetEventPlanPassedTestPassedQuestionEntityCopyWith<$Res> get question;
}

/// @nodoc
class __$$AuditGetEventPlanPassedTestPassedEntityImplCopyWithImpl<$Res>
    extends _$AuditGetEventPlanPassedTestPassedEntityCopyWithImpl<$Res,
        _$AuditGetEventPlanPassedTestPassedEntityImpl>
    implements _$$AuditGetEventPlanPassedTestPassedEntityImplCopyWith<$Res> {
  __$$AuditGetEventPlanPassedTestPassedEntityImplCopyWithImpl(
      _$AuditGetEventPlanPassedTestPassedEntityImpl _value,
      $Res Function(_$AuditGetEventPlanPassedTestPassedEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuditGetEventPlanPassedTestPassedEntity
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
    return _then(_$AuditGetEventPlanPassedTestPassedEntityImpl(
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
              as AuditGetEventPlanPassedTestPassedQuestionEntity,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AuditGetEventPlanPassedTestPassedEntityImpl
    implements _AuditGetEventPlanPassedTestPassedEntity {
  _$AuditGetEventPlanPassedTestPassedEntityImpl(
      {required this.id,
      required this.value,
      required this.comment,
      required this.userTestId,
      required this.questionId,
      required this.question});

  factory _$AuditGetEventPlanPassedTestPassedEntityImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$AuditGetEventPlanPassedTestPassedEntityImplFromJson(json);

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
  AuditGetEventPlanPassedTestPassedQuestionEntity question;

  @override
  String toString() {
    return 'AuditGetEventPlanPassedTestPassedEntity(id: $id, value: $value, comment: $comment, userTestId: $userTestId, questionId: $questionId, question: $question)';
  }

  /// Create a copy of AuditGetEventPlanPassedTestPassedEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AuditGetEventPlanPassedTestPassedEntityImplCopyWith<
          _$AuditGetEventPlanPassedTestPassedEntityImpl>
      get copyWith =>
          __$$AuditGetEventPlanPassedTestPassedEntityImplCopyWithImpl<
              _$AuditGetEventPlanPassedTestPassedEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AuditGetEventPlanPassedTestPassedEntityImplToJson(
      this,
    );
  }
}

abstract class _AuditGetEventPlanPassedTestPassedEntity
    implements AuditGetEventPlanPassedTestPassedEntity {
  factory _AuditGetEventPlanPassedTestPassedEntity(
          {required int id,
          required int value,
          required String comment,
          required int userTestId,
          required int questionId,
          required AuditGetEventPlanPassedTestPassedQuestionEntity question}) =
      _$AuditGetEventPlanPassedTestPassedEntityImpl;

  factory _AuditGetEventPlanPassedTestPassedEntity.fromJson(
          Map<String, dynamic> json) =
      _$AuditGetEventPlanPassedTestPassedEntityImpl.fromJson;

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
  AuditGetEventPlanPassedTestPassedQuestionEntity get question;
  set question(AuditGetEventPlanPassedTestPassedQuestionEntity value);

  /// Create a copy of AuditGetEventPlanPassedTestPassedEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AuditGetEventPlanPassedTestPassedEntityImplCopyWith<
          _$AuditGetEventPlanPassedTestPassedEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}

AuditGetEventPlanPassedTestPassedQuestionEntity
    _$AuditGetEventPlanPassedTestPassedQuestionEntityFromJson(
        Map<String, dynamic> json) {
  return _AuditGetEventPlanPassedTestPassedQuestionEntity.fromJson(json);
}

/// @nodoc
mixin _$AuditGetEventPlanPassedTestPassedQuestionEntity {
  int get id => throw _privateConstructorUsedError;
  set id(int value) => throw _privateConstructorUsedError;
  String get value => throw _privateConstructorUsedError;
  set value(String value) => throw _privateConstructorUsedError;
  int get type => throw _privateConstructorUsedError;
  set type(int value) => throw _privateConstructorUsedError;
  int get level => throw _privateConstructorUsedError;
  set level(int value) => throw _privateConstructorUsedError;

  /// Serializes this AuditGetEventPlanPassedTestPassedQuestionEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AuditGetEventPlanPassedTestPassedQuestionEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AuditGetEventPlanPassedTestPassedQuestionEntityCopyWith<
          AuditGetEventPlanPassedTestPassedQuestionEntity>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuditGetEventPlanPassedTestPassedQuestionEntityCopyWith<$Res> {
  factory $AuditGetEventPlanPassedTestPassedQuestionEntityCopyWith(
          AuditGetEventPlanPassedTestPassedQuestionEntity value,
          $Res Function(AuditGetEventPlanPassedTestPassedQuestionEntity) then) =
      _$AuditGetEventPlanPassedTestPassedQuestionEntityCopyWithImpl<$Res,
          AuditGetEventPlanPassedTestPassedQuestionEntity>;
  @useResult
  $Res call({int id, String value, int type, int level});
}

/// @nodoc
class _$AuditGetEventPlanPassedTestPassedQuestionEntityCopyWithImpl<$Res,
        $Val extends AuditGetEventPlanPassedTestPassedQuestionEntity>
    implements $AuditGetEventPlanPassedTestPassedQuestionEntityCopyWith<$Res> {
  _$AuditGetEventPlanPassedTestPassedQuestionEntityCopyWithImpl(
      this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AuditGetEventPlanPassedTestPassedQuestionEntity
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
abstract class _$$AuditGetEventPlanPassedTestPassedQuestionEntityImplCopyWith<
        $Res>
    implements $AuditGetEventPlanPassedTestPassedQuestionEntityCopyWith<$Res> {
  factory _$$AuditGetEventPlanPassedTestPassedQuestionEntityImplCopyWith(
          _$AuditGetEventPlanPassedTestPassedQuestionEntityImpl value,
          $Res Function(_$AuditGetEventPlanPassedTestPassedQuestionEntityImpl)
              then) =
      __$$AuditGetEventPlanPassedTestPassedQuestionEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String value, int type, int level});
}

/// @nodoc
class __$$AuditGetEventPlanPassedTestPassedQuestionEntityImplCopyWithImpl<$Res>
    extends _$AuditGetEventPlanPassedTestPassedQuestionEntityCopyWithImpl<$Res,
        _$AuditGetEventPlanPassedTestPassedQuestionEntityImpl>
    implements
        _$$AuditGetEventPlanPassedTestPassedQuestionEntityImplCopyWith<$Res> {
  __$$AuditGetEventPlanPassedTestPassedQuestionEntityImplCopyWithImpl(
      _$AuditGetEventPlanPassedTestPassedQuestionEntityImpl _value,
      $Res Function(_$AuditGetEventPlanPassedTestPassedQuestionEntityImpl)
          _then)
      : super(_value, _then);

  /// Create a copy of AuditGetEventPlanPassedTestPassedQuestionEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? value = null,
    Object? type = null,
    Object? level = null,
  }) {
    return _then(_$AuditGetEventPlanPassedTestPassedQuestionEntityImpl(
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
class _$AuditGetEventPlanPassedTestPassedQuestionEntityImpl
    implements _AuditGetEventPlanPassedTestPassedQuestionEntity {
  _$AuditGetEventPlanPassedTestPassedQuestionEntityImpl(
      {required this.id,
      required this.value,
      required this.type,
      required this.level});

  factory _$AuditGetEventPlanPassedTestPassedQuestionEntityImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$AuditGetEventPlanPassedTestPassedQuestionEntityImplFromJson(json);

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
    return 'AuditGetEventPlanPassedTestPassedQuestionEntity(id: $id, value: $value, type: $type, level: $level)';
  }

  /// Create a copy of AuditGetEventPlanPassedTestPassedQuestionEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AuditGetEventPlanPassedTestPassedQuestionEntityImplCopyWith<
          _$AuditGetEventPlanPassedTestPassedQuestionEntityImpl>
      get copyWith =>
          __$$AuditGetEventPlanPassedTestPassedQuestionEntityImplCopyWithImpl<
                  _$AuditGetEventPlanPassedTestPassedQuestionEntityImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AuditGetEventPlanPassedTestPassedQuestionEntityImplToJson(
      this,
    );
  }
}

abstract class _AuditGetEventPlanPassedTestPassedQuestionEntity
    implements AuditGetEventPlanPassedTestPassedQuestionEntity {
  factory _AuditGetEventPlanPassedTestPassedQuestionEntity(
          {required int id,
          required String value,
          required int type,
          required int level}) =
      _$AuditGetEventPlanPassedTestPassedQuestionEntityImpl;

  factory _AuditGetEventPlanPassedTestPassedQuestionEntity.fromJson(
          Map<String, dynamic> json) =
      _$AuditGetEventPlanPassedTestPassedQuestionEntityImpl.fromJson;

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

  /// Create a copy of AuditGetEventPlanPassedTestPassedQuestionEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AuditGetEventPlanPassedTestPassedQuestionEntityImplCopyWith<
          _$AuditGetEventPlanPassedTestPassedQuestionEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}
