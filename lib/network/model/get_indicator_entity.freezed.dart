// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_indicator_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

GetIndicatorEntity _$GetIndicatorEntityFromJson(Map<String, dynamic> json) {
  return _GetIndicatorEntity.fromJson(json);
}

/// @nodoc
mixin _$GetIndicatorEntity {
  List<GetIndicatorAllDivisionEntity>? get allDivision =>
      throw _privateConstructorUsedError;
  set allDivision(List<GetIndicatorAllDivisionEntity>? value) =>
      throw _privateConstructorUsedError;
  List<GetIndicatorPassedSelfAuditEntity>? get passedSelfAudit =>
      throw _privateConstructorUsedError;
  set passedSelfAudit(List<GetIndicatorPassedSelfAuditEntity>? value) =>
      throw _privateConstructorUsedError;

  /// Serializes this GetIndicatorEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GetIndicatorEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GetIndicatorEntityCopyWith<GetIndicatorEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GetIndicatorEntityCopyWith<$Res> {
  factory $GetIndicatorEntityCopyWith(
          GetIndicatorEntity value, $Res Function(GetIndicatorEntity) then) =
      _$GetIndicatorEntityCopyWithImpl<$Res, GetIndicatorEntity>;
  @useResult
  $Res call(
      {List<GetIndicatorAllDivisionEntity>? allDivision,
      List<GetIndicatorPassedSelfAuditEntity>? passedSelfAudit});
}

/// @nodoc
class _$GetIndicatorEntityCopyWithImpl<$Res, $Val extends GetIndicatorEntity>
    implements $GetIndicatorEntityCopyWith<$Res> {
  _$GetIndicatorEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GetIndicatorEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? allDivision = freezed,
    Object? passedSelfAudit = freezed,
  }) {
    return _then(_value.copyWith(
      allDivision: freezed == allDivision
          ? _value.allDivision
          : allDivision // ignore: cast_nullable_to_non_nullable
              as List<GetIndicatorAllDivisionEntity>?,
      passedSelfAudit: freezed == passedSelfAudit
          ? _value.passedSelfAudit
          : passedSelfAudit // ignore: cast_nullable_to_non_nullable
              as List<GetIndicatorPassedSelfAuditEntity>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GetIndicatorEntityImplCopyWith<$Res>
    implements $GetIndicatorEntityCopyWith<$Res> {
  factory _$$GetIndicatorEntityImplCopyWith(_$GetIndicatorEntityImpl value,
          $Res Function(_$GetIndicatorEntityImpl) then) =
      __$$GetIndicatorEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<GetIndicatorAllDivisionEntity>? allDivision,
      List<GetIndicatorPassedSelfAuditEntity>? passedSelfAudit});
}

/// @nodoc
class __$$GetIndicatorEntityImplCopyWithImpl<$Res>
    extends _$GetIndicatorEntityCopyWithImpl<$Res, _$GetIndicatorEntityImpl>
    implements _$$GetIndicatorEntityImplCopyWith<$Res> {
  __$$GetIndicatorEntityImplCopyWithImpl(_$GetIndicatorEntityImpl _value,
      $Res Function(_$GetIndicatorEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of GetIndicatorEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? allDivision = freezed,
    Object? passedSelfAudit = freezed,
  }) {
    return _then(_$GetIndicatorEntityImpl(
      allDivision: freezed == allDivision
          ? _value.allDivision
          : allDivision // ignore: cast_nullable_to_non_nullable
              as List<GetIndicatorAllDivisionEntity>?,
      passedSelfAudit: freezed == passedSelfAudit
          ? _value.passedSelfAudit
          : passedSelfAudit // ignore: cast_nullable_to_non_nullable
              as List<GetIndicatorPassedSelfAuditEntity>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GetIndicatorEntityImpl implements _GetIndicatorEntity {
  _$GetIndicatorEntityImpl(
      {required this.allDivision, required this.passedSelfAudit});

  factory _$GetIndicatorEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$GetIndicatorEntityImplFromJson(json);

  @override
  List<GetIndicatorAllDivisionEntity>? allDivision;
  @override
  List<GetIndicatorPassedSelfAuditEntity>? passedSelfAudit;

  @override
  String toString() {
    return 'GetIndicatorEntity(allDivision: $allDivision, passedSelfAudit: $passedSelfAudit)';
  }

  /// Create a copy of GetIndicatorEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetIndicatorEntityImplCopyWith<_$GetIndicatorEntityImpl> get copyWith =>
      __$$GetIndicatorEntityImplCopyWithImpl<_$GetIndicatorEntityImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GetIndicatorEntityImplToJson(
      this,
    );
  }
}

abstract class _GetIndicatorEntity implements GetIndicatorEntity {
  factory _GetIndicatorEntity(
          {required List<GetIndicatorAllDivisionEntity>? allDivision,
          required List<GetIndicatorPassedSelfAuditEntity>? passedSelfAudit}) =
      _$GetIndicatorEntityImpl;

  factory _GetIndicatorEntity.fromJson(Map<String, dynamic> json) =
      _$GetIndicatorEntityImpl.fromJson;

  @override
  List<GetIndicatorAllDivisionEntity>? get allDivision;
  set allDivision(List<GetIndicatorAllDivisionEntity>? value);
  @override
  List<GetIndicatorPassedSelfAuditEntity>? get passedSelfAudit;
  set passedSelfAudit(List<GetIndicatorPassedSelfAuditEntity>? value);

  /// Create a copy of GetIndicatorEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetIndicatorEntityImplCopyWith<_$GetIndicatorEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

GetIndicatorAllDivisionEntity _$GetIndicatorAllDivisionEntityFromJson(
    Map<String, dynamic> json) {
  return _GetIndicatorAllDivisionEntity.fromJson(json);
}

/// @nodoc
mixin _$GetIndicatorAllDivisionEntity {
  int get id => throw _privateConstructorUsedError;
  set id(int value) => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  set name(String value) => throw _privateConstructorUsedError;
  int get level => throw _privateConstructorUsedError;
  set level(int value) => throw _privateConstructorUsedError;

  /// Serializes this GetIndicatorAllDivisionEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GetIndicatorAllDivisionEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GetIndicatorAllDivisionEntityCopyWith<GetIndicatorAllDivisionEntity>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GetIndicatorAllDivisionEntityCopyWith<$Res> {
  factory $GetIndicatorAllDivisionEntityCopyWith(
          GetIndicatorAllDivisionEntity value,
          $Res Function(GetIndicatorAllDivisionEntity) then) =
      _$GetIndicatorAllDivisionEntityCopyWithImpl<$Res,
          GetIndicatorAllDivisionEntity>;
  @useResult
  $Res call({int id, String name, int level});
}

/// @nodoc
class _$GetIndicatorAllDivisionEntityCopyWithImpl<$Res,
        $Val extends GetIndicatorAllDivisionEntity>
    implements $GetIndicatorAllDivisionEntityCopyWith<$Res> {
  _$GetIndicatorAllDivisionEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GetIndicatorAllDivisionEntity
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
abstract class _$$GetIndicatorAllDivisionEntityImplCopyWith<$Res>
    implements $GetIndicatorAllDivisionEntityCopyWith<$Res> {
  factory _$$GetIndicatorAllDivisionEntityImplCopyWith(
          _$GetIndicatorAllDivisionEntityImpl value,
          $Res Function(_$GetIndicatorAllDivisionEntityImpl) then) =
      __$$GetIndicatorAllDivisionEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String name, int level});
}

/// @nodoc
class __$$GetIndicatorAllDivisionEntityImplCopyWithImpl<$Res>
    extends _$GetIndicatorAllDivisionEntityCopyWithImpl<$Res,
        _$GetIndicatorAllDivisionEntityImpl>
    implements _$$GetIndicatorAllDivisionEntityImplCopyWith<$Res> {
  __$$GetIndicatorAllDivisionEntityImplCopyWithImpl(
      _$GetIndicatorAllDivisionEntityImpl _value,
      $Res Function(_$GetIndicatorAllDivisionEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of GetIndicatorAllDivisionEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? level = null,
  }) {
    return _then(_$GetIndicatorAllDivisionEntityImpl(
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
class _$GetIndicatorAllDivisionEntityImpl
    implements _GetIndicatorAllDivisionEntity {
  _$GetIndicatorAllDivisionEntityImpl(
      {required this.id, required this.name, required this.level});

  factory _$GetIndicatorAllDivisionEntityImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$GetIndicatorAllDivisionEntityImplFromJson(json);

  @override
  int id;
  @override
  String name;
  @override
  int level;

  @override
  String toString() {
    return 'GetIndicatorAllDivisionEntity(id: $id, name: $name, level: $level)';
  }

  /// Create a copy of GetIndicatorAllDivisionEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetIndicatorAllDivisionEntityImplCopyWith<
          _$GetIndicatorAllDivisionEntityImpl>
      get copyWith => __$$GetIndicatorAllDivisionEntityImplCopyWithImpl<
          _$GetIndicatorAllDivisionEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GetIndicatorAllDivisionEntityImplToJson(
      this,
    );
  }
}

abstract class _GetIndicatorAllDivisionEntity
    implements GetIndicatorAllDivisionEntity {
  factory _GetIndicatorAllDivisionEntity(
      {required int id,
      required String name,
      required int level}) = _$GetIndicatorAllDivisionEntityImpl;

  factory _GetIndicatorAllDivisionEntity.fromJson(Map<String, dynamic> json) =
      _$GetIndicatorAllDivisionEntityImpl.fromJson;

  @override
  int get id;
  set id(int value);
  @override
  String get name;
  set name(String value);
  @override
  int get level;
  set level(int value);

  /// Create a copy of GetIndicatorAllDivisionEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetIndicatorAllDivisionEntityImplCopyWith<
          _$GetIndicatorAllDivisionEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}

GetIndicatorPassedSelfAuditEntity _$GetIndicatorPassedSelfAuditEntityFromJson(
    Map<String, dynamic> json) {
  return _GetIndicatorPassedSelfAuditEntity.fromJson(json);
}

/// @nodoc
mixin _$GetIndicatorPassedSelfAuditEntity {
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
  List<GetIndicatorPassedSelfAuditResultDetailsEntity> get resultDetails =>
      throw _privateConstructorUsedError;
  set resultDetails(
          List<GetIndicatorPassedSelfAuditResultDetailsEntity> value) =>
      throw _privateConstructorUsedError;
  String get userName => throw _privateConstructorUsedError;
  set userName(String value) => throw _privateConstructorUsedError;
  String get employeeName => throw _privateConstructorUsedError;
  set employeeName(String value) => throw _privateConstructorUsedError;
  int get testLevel => throw _privateConstructorUsedError;
  set testLevel(int value) => throw _privateConstructorUsedError;
  String get testName => throw _privateConstructorUsedError;
  set testName(String value) => throw _privateConstructorUsedError;
  int get weekNumber => throw _privateConstructorUsedError;
  set weekNumber(int value) => throw _privateConstructorUsedError;

  /// Serializes this GetIndicatorPassedSelfAuditEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GetIndicatorPassedSelfAuditEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GetIndicatorPassedSelfAuditEntityCopyWith<GetIndicatorPassedSelfAuditEntity>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GetIndicatorPassedSelfAuditEntityCopyWith<$Res> {
  factory $GetIndicatorPassedSelfAuditEntityCopyWith(
          GetIndicatorPassedSelfAuditEntity value,
          $Res Function(GetIndicatorPassedSelfAuditEntity) then) =
      _$GetIndicatorPassedSelfAuditEntityCopyWithImpl<$Res,
          GetIndicatorPassedSelfAuditEntity>;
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
      List<GetIndicatorPassedSelfAuditResultDetailsEntity> resultDetails,
      String userName,
      String employeeName,
      int testLevel,
      String testName,
      int weekNumber});
}

/// @nodoc
class _$GetIndicatorPassedSelfAuditEntityCopyWithImpl<$Res,
        $Val extends GetIndicatorPassedSelfAuditEntity>
    implements $GetIndicatorPassedSelfAuditEntityCopyWith<$Res> {
  _$GetIndicatorPassedSelfAuditEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GetIndicatorPassedSelfAuditEntity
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
    Object? employeeName = null,
    Object? testLevel = null,
    Object? testName = null,
    Object? weekNumber = null,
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
              as List<GetIndicatorPassedSelfAuditResultDetailsEntity>,
      userName: null == userName
          ? _value.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String,
      employeeName: null == employeeName
          ? _value.employeeName
          : employeeName // ignore: cast_nullable_to_non_nullable
              as String,
      testLevel: null == testLevel
          ? _value.testLevel
          : testLevel // ignore: cast_nullable_to_non_nullable
              as int,
      testName: null == testName
          ? _value.testName
          : testName // ignore: cast_nullable_to_non_nullable
              as String,
      weekNumber: null == weekNumber
          ? _value.weekNumber
          : weekNumber // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GetIndicatorPassedSelfAuditEntityImplCopyWith<$Res>
    implements $GetIndicatorPassedSelfAuditEntityCopyWith<$Res> {
  factory _$$GetIndicatorPassedSelfAuditEntityImplCopyWith(
          _$GetIndicatorPassedSelfAuditEntityImpl value,
          $Res Function(_$GetIndicatorPassedSelfAuditEntityImpl) then) =
      __$$GetIndicatorPassedSelfAuditEntityImplCopyWithImpl<$Res>;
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
      List<GetIndicatorPassedSelfAuditResultDetailsEntity> resultDetails,
      String userName,
      String employeeName,
      int testLevel,
      String testName,
      int weekNumber});
}

/// @nodoc
class __$$GetIndicatorPassedSelfAuditEntityImplCopyWithImpl<$Res>
    extends _$GetIndicatorPassedSelfAuditEntityCopyWithImpl<$Res,
        _$GetIndicatorPassedSelfAuditEntityImpl>
    implements _$$GetIndicatorPassedSelfAuditEntityImplCopyWith<$Res> {
  __$$GetIndicatorPassedSelfAuditEntityImplCopyWithImpl(
      _$GetIndicatorPassedSelfAuditEntityImpl _value,
      $Res Function(_$GetIndicatorPassedSelfAuditEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of GetIndicatorPassedSelfAuditEntity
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
    Object? employeeName = null,
    Object? testLevel = null,
    Object? testName = null,
    Object? weekNumber = null,
  }) {
    return _then(_$GetIndicatorPassedSelfAuditEntityImpl(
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
              as List<GetIndicatorPassedSelfAuditResultDetailsEntity>,
      userName: null == userName
          ? _value.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String,
      employeeName: null == employeeName
          ? _value.employeeName
          : employeeName // ignore: cast_nullable_to_non_nullable
              as String,
      testLevel: null == testLevel
          ? _value.testLevel
          : testLevel // ignore: cast_nullable_to_non_nullable
              as int,
      testName: null == testName
          ? _value.testName
          : testName // ignore: cast_nullable_to_non_nullable
              as String,
      weekNumber: null == weekNumber
          ? _value.weekNumber
          : weekNumber // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GetIndicatorPassedSelfAuditEntityImpl
    implements _GetIndicatorPassedSelfAuditEntity {
  _$GetIndicatorPassedSelfAuditEntityImpl(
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
      required this.employeeName,
      required this.testLevel,
      required this.testName,
      required this.weekNumber});

  factory _$GetIndicatorPassedSelfAuditEntityImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$GetIndicatorPassedSelfAuditEntityImplFromJson(json);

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
  List<GetIndicatorPassedSelfAuditResultDetailsEntity> resultDetails;
  @override
  String userName;
  @override
  String employeeName;
  @override
  int testLevel;
  @override
  String testName;
  @override
  int weekNumber;

  @override
  String toString() {
    return 'GetIndicatorPassedSelfAuditEntity(id: $id, createdAt: $createdAt, openAt: $openAt, resultValue: $resultValue, passed: $passed, audit: $audit, divisionId: $divisionId, userGUID: $userGUID, employeeGUID: $employeeGUID, testGUID: $testGUID, resultDetails: $resultDetails, userName: $userName, employeeName: $employeeName, testLevel: $testLevel, testName: $testName, weekNumber: $weekNumber)';
  }

  /// Create a copy of GetIndicatorPassedSelfAuditEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetIndicatorPassedSelfAuditEntityImplCopyWith<
          _$GetIndicatorPassedSelfAuditEntityImpl>
      get copyWith => __$$GetIndicatorPassedSelfAuditEntityImplCopyWithImpl<
          _$GetIndicatorPassedSelfAuditEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GetIndicatorPassedSelfAuditEntityImplToJson(
      this,
    );
  }
}

abstract class _GetIndicatorPassedSelfAuditEntity
    implements GetIndicatorPassedSelfAuditEntity {
  factory _GetIndicatorPassedSelfAuditEntity(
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
      required List<GetIndicatorPassedSelfAuditResultDetailsEntity>
          resultDetails,
      required String userName,
      required String employeeName,
      required int testLevel,
      required String testName,
      required int weekNumber}) = _$GetIndicatorPassedSelfAuditEntityImpl;

  factory _GetIndicatorPassedSelfAuditEntity.fromJson(
          Map<String, dynamic> json) =
      _$GetIndicatorPassedSelfAuditEntityImpl.fromJson;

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
  List<GetIndicatorPassedSelfAuditResultDetailsEntity> get resultDetails;
  set resultDetails(List<GetIndicatorPassedSelfAuditResultDetailsEntity> value);
  @override
  String get userName;
  set userName(String value);
  @override
  String get employeeName;
  set employeeName(String value);
  @override
  int get testLevel;
  set testLevel(int value);
  @override
  String get testName;
  set testName(String value);
  @override
  int get weekNumber;
  set weekNumber(int value);

  /// Create a copy of GetIndicatorPassedSelfAuditEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetIndicatorPassedSelfAuditEntityImplCopyWith<
          _$GetIndicatorPassedSelfAuditEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}

GetIndicatorPassedSelfAuditResultDetailsEntity
    _$GetIndicatorPassedSelfAuditResultDetailsEntityFromJson(
        Map<String, dynamic> json) {
  return _GetIndicatorPassedSelfAuditResultDetailsEntity.fromJson(json);
}

/// @nodoc
mixin _$GetIndicatorPassedSelfAuditResultDetailsEntity {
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
  GetIndicatorPassedSelfAuditResultDetailsQuestionEntity get question =>
      throw _privateConstructorUsedError;
  set question(GetIndicatorPassedSelfAuditResultDetailsQuestionEntity value) =>
      throw _privateConstructorUsedError;

  /// Serializes this GetIndicatorPassedSelfAuditResultDetailsEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GetIndicatorPassedSelfAuditResultDetailsEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GetIndicatorPassedSelfAuditResultDetailsEntityCopyWith<
          GetIndicatorPassedSelfAuditResultDetailsEntity>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GetIndicatorPassedSelfAuditResultDetailsEntityCopyWith<$Res> {
  factory $GetIndicatorPassedSelfAuditResultDetailsEntityCopyWith(
          GetIndicatorPassedSelfAuditResultDetailsEntity value,
          $Res Function(GetIndicatorPassedSelfAuditResultDetailsEntity) then) =
      _$GetIndicatorPassedSelfAuditResultDetailsEntityCopyWithImpl<$Res,
          GetIndicatorPassedSelfAuditResultDetailsEntity>;
  @useResult
  $Res call(
      {int id,
      int value,
      String comment,
      int userTestId,
      int questionId,
      GetIndicatorPassedSelfAuditResultDetailsQuestionEntity question});

  $GetIndicatorPassedSelfAuditResultDetailsQuestionEntityCopyWith<$Res>
      get question;
}

/// @nodoc
class _$GetIndicatorPassedSelfAuditResultDetailsEntityCopyWithImpl<$Res,
        $Val extends GetIndicatorPassedSelfAuditResultDetailsEntity>
    implements $GetIndicatorPassedSelfAuditResultDetailsEntityCopyWith<$Res> {
  _$GetIndicatorPassedSelfAuditResultDetailsEntityCopyWithImpl(
      this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GetIndicatorPassedSelfAuditResultDetailsEntity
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
              as GetIndicatorPassedSelfAuditResultDetailsQuestionEntity,
    ) as $Val);
  }

  /// Create a copy of GetIndicatorPassedSelfAuditResultDetailsEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $GetIndicatorPassedSelfAuditResultDetailsQuestionEntityCopyWith<$Res>
      get question {
    return $GetIndicatorPassedSelfAuditResultDetailsQuestionEntityCopyWith<
        $Res>(_value.question, (value) {
      return _then(_value.copyWith(question: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$GetIndicatorPassedSelfAuditResultDetailsEntityImplCopyWith<
        $Res>
    implements $GetIndicatorPassedSelfAuditResultDetailsEntityCopyWith<$Res> {
  factory _$$GetIndicatorPassedSelfAuditResultDetailsEntityImplCopyWith(
          _$GetIndicatorPassedSelfAuditResultDetailsEntityImpl value,
          $Res Function(_$GetIndicatorPassedSelfAuditResultDetailsEntityImpl)
              then) =
      __$$GetIndicatorPassedSelfAuditResultDetailsEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      int value,
      String comment,
      int userTestId,
      int questionId,
      GetIndicatorPassedSelfAuditResultDetailsQuestionEntity question});

  @override
  $GetIndicatorPassedSelfAuditResultDetailsQuestionEntityCopyWith<$Res>
      get question;
}

/// @nodoc
class __$$GetIndicatorPassedSelfAuditResultDetailsEntityImplCopyWithImpl<$Res>
    extends _$GetIndicatorPassedSelfAuditResultDetailsEntityCopyWithImpl<$Res,
        _$GetIndicatorPassedSelfAuditResultDetailsEntityImpl>
    implements
        _$$GetIndicatorPassedSelfAuditResultDetailsEntityImplCopyWith<$Res> {
  __$$GetIndicatorPassedSelfAuditResultDetailsEntityImplCopyWithImpl(
      _$GetIndicatorPassedSelfAuditResultDetailsEntityImpl _value,
      $Res Function(_$GetIndicatorPassedSelfAuditResultDetailsEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of GetIndicatorPassedSelfAuditResultDetailsEntity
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
    return _then(_$GetIndicatorPassedSelfAuditResultDetailsEntityImpl(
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
              as GetIndicatorPassedSelfAuditResultDetailsQuestionEntity,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GetIndicatorPassedSelfAuditResultDetailsEntityImpl
    implements _GetIndicatorPassedSelfAuditResultDetailsEntity {
  _$GetIndicatorPassedSelfAuditResultDetailsEntityImpl(
      {required this.id,
      required this.value,
      required this.comment,
      required this.userTestId,
      required this.questionId,
      required this.question});

  factory _$GetIndicatorPassedSelfAuditResultDetailsEntityImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$GetIndicatorPassedSelfAuditResultDetailsEntityImplFromJson(json);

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
  GetIndicatorPassedSelfAuditResultDetailsQuestionEntity question;

  @override
  String toString() {
    return 'GetIndicatorPassedSelfAuditResultDetailsEntity(id: $id, value: $value, comment: $comment, userTestId: $userTestId, questionId: $questionId, question: $question)';
  }

  /// Create a copy of GetIndicatorPassedSelfAuditResultDetailsEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetIndicatorPassedSelfAuditResultDetailsEntityImplCopyWith<
          _$GetIndicatorPassedSelfAuditResultDetailsEntityImpl>
      get copyWith =>
          __$$GetIndicatorPassedSelfAuditResultDetailsEntityImplCopyWithImpl<
                  _$GetIndicatorPassedSelfAuditResultDetailsEntityImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GetIndicatorPassedSelfAuditResultDetailsEntityImplToJson(
      this,
    );
  }
}

abstract class _GetIndicatorPassedSelfAuditResultDetailsEntity
    implements GetIndicatorPassedSelfAuditResultDetailsEntity {
  factory _GetIndicatorPassedSelfAuditResultDetailsEntity(
      {required int id,
      required int value,
      required String comment,
      required int userTestId,
      required int questionId,
      required GetIndicatorPassedSelfAuditResultDetailsQuestionEntity
          question}) = _$GetIndicatorPassedSelfAuditResultDetailsEntityImpl;

  factory _GetIndicatorPassedSelfAuditResultDetailsEntity.fromJson(
          Map<String, dynamic> json) =
      _$GetIndicatorPassedSelfAuditResultDetailsEntityImpl.fromJson;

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
  GetIndicatorPassedSelfAuditResultDetailsQuestionEntity get question;
  set question(GetIndicatorPassedSelfAuditResultDetailsQuestionEntity value);

  /// Create a copy of GetIndicatorPassedSelfAuditResultDetailsEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetIndicatorPassedSelfAuditResultDetailsEntityImplCopyWith<
          _$GetIndicatorPassedSelfAuditResultDetailsEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}

GetIndicatorPassedSelfAuditResultDetailsQuestionEntity
    _$GetIndicatorPassedSelfAuditResultDetailsQuestionEntityFromJson(
        Map<String, dynamic> json) {
  return _GetIndicatorPassedSelfAuditResultDetailsQuestionEntity.fromJson(json);
}

/// @nodoc
mixin _$GetIndicatorPassedSelfAuditResultDetailsQuestionEntity {
  int get id => throw _privateConstructorUsedError;
  set id(int value) => throw _privateConstructorUsedError;
  String get value => throw _privateConstructorUsedError;
  set value(String value) => throw _privateConstructorUsedError;
  int get type => throw _privateConstructorUsedError;
  set type(int value) => throw _privateConstructorUsedError;
  int get level => throw _privateConstructorUsedError;
  set level(int value) => throw _privateConstructorUsedError;

  /// Serializes this GetIndicatorPassedSelfAuditResultDetailsQuestionEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GetIndicatorPassedSelfAuditResultDetailsQuestionEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GetIndicatorPassedSelfAuditResultDetailsQuestionEntityCopyWith<
          GetIndicatorPassedSelfAuditResultDetailsQuestionEntity>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GetIndicatorPassedSelfAuditResultDetailsQuestionEntityCopyWith<
    $Res> {
  factory $GetIndicatorPassedSelfAuditResultDetailsQuestionEntityCopyWith(
          GetIndicatorPassedSelfAuditResultDetailsQuestionEntity value,
          $Res Function(GetIndicatorPassedSelfAuditResultDetailsQuestionEntity)
              then) =
      _$GetIndicatorPassedSelfAuditResultDetailsQuestionEntityCopyWithImpl<$Res,
          GetIndicatorPassedSelfAuditResultDetailsQuestionEntity>;
  @useResult
  $Res call({int id, String value, int type, int level});
}

/// @nodoc
class _$GetIndicatorPassedSelfAuditResultDetailsQuestionEntityCopyWithImpl<$Res,
        $Val extends GetIndicatorPassedSelfAuditResultDetailsQuestionEntity>
    implements
        $GetIndicatorPassedSelfAuditResultDetailsQuestionEntityCopyWith<$Res> {
  _$GetIndicatorPassedSelfAuditResultDetailsQuestionEntityCopyWithImpl(
      this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GetIndicatorPassedSelfAuditResultDetailsQuestionEntity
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
abstract class _$$GetIndicatorPassedSelfAuditResultDetailsQuestionEntityImplCopyWith<
        $Res>
    implements
        $GetIndicatorPassedSelfAuditResultDetailsQuestionEntityCopyWith<$Res> {
  factory _$$GetIndicatorPassedSelfAuditResultDetailsQuestionEntityImplCopyWith(
          _$GetIndicatorPassedSelfAuditResultDetailsQuestionEntityImpl value,
          $Res Function(
                  _$GetIndicatorPassedSelfAuditResultDetailsQuestionEntityImpl)
              then) =
      __$$GetIndicatorPassedSelfAuditResultDetailsQuestionEntityImplCopyWithImpl<
          $Res>;
  @override
  @useResult
  $Res call({int id, String value, int type, int level});
}

/// @nodoc
class __$$GetIndicatorPassedSelfAuditResultDetailsQuestionEntityImplCopyWithImpl<
        $Res>
    extends _$GetIndicatorPassedSelfAuditResultDetailsQuestionEntityCopyWithImpl<
        $Res, _$GetIndicatorPassedSelfAuditResultDetailsQuestionEntityImpl>
    implements
        _$$GetIndicatorPassedSelfAuditResultDetailsQuestionEntityImplCopyWith<
            $Res> {
  __$$GetIndicatorPassedSelfAuditResultDetailsQuestionEntityImplCopyWithImpl(
      _$GetIndicatorPassedSelfAuditResultDetailsQuestionEntityImpl _value,
      $Res Function(
              _$GetIndicatorPassedSelfAuditResultDetailsQuestionEntityImpl)
          _then)
      : super(_value, _then);

  /// Create a copy of GetIndicatorPassedSelfAuditResultDetailsQuestionEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? value = null,
    Object? type = null,
    Object? level = null,
  }) {
    return _then(_$GetIndicatorPassedSelfAuditResultDetailsQuestionEntityImpl(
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
class _$GetIndicatorPassedSelfAuditResultDetailsQuestionEntityImpl
    implements _GetIndicatorPassedSelfAuditResultDetailsQuestionEntity {
  _$GetIndicatorPassedSelfAuditResultDetailsQuestionEntityImpl(
      {required this.id,
      required this.value,
      required this.type,
      required this.level});

  factory _$GetIndicatorPassedSelfAuditResultDetailsQuestionEntityImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$GetIndicatorPassedSelfAuditResultDetailsQuestionEntityImplFromJson(
          json);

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
    return 'GetIndicatorPassedSelfAuditResultDetailsQuestionEntity(id: $id, value: $value, type: $type, level: $level)';
  }

  /// Create a copy of GetIndicatorPassedSelfAuditResultDetailsQuestionEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetIndicatorPassedSelfAuditResultDetailsQuestionEntityImplCopyWith<
          _$GetIndicatorPassedSelfAuditResultDetailsQuestionEntityImpl>
      get copyWith =>
          __$$GetIndicatorPassedSelfAuditResultDetailsQuestionEntityImplCopyWithImpl<
                  _$GetIndicatorPassedSelfAuditResultDetailsQuestionEntityImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GetIndicatorPassedSelfAuditResultDetailsQuestionEntityImplToJson(
      this,
    );
  }
}

abstract class _GetIndicatorPassedSelfAuditResultDetailsQuestionEntity
    implements GetIndicatorPassedSelfAuditResultDetailsQuestionEntity {
  factory _GetIndicatorPassedSelfAuditResultDetailsQuestionEntity(
          {required int id,
          required String value,
          required int type,
          required int level}) =
      _$GetIndicatorPassedSelfAuditResultDetailsQuestionEntityImpl;

  factory _GetIndicatorPassedSelfAuditResultDetailsQuestionEntity.fromJson(
          Map<String, dynamic> json) =
      _$GetIndicatorPassedSelfAuditResultDetailsQuestionEntityImpl.fromJson;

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

  /// Create a copy of GetIndicatorPassedSelfAuditResultDetailsQuestionEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetIndicatorPassedSelfAuditResultDetailsQuestionEntityImplCopyWith<
          _$GetIndicatorPassedSelfAuditResultDetailsQuestionEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}
