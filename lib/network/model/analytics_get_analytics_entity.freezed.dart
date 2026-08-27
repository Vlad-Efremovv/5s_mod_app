// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'analytics_get_analytics_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AnalyticsGetAnalyticsEntity _$AnalyticsGetAnalyticsEntityFromJson(
    Map<String, dynamic> json) {
  return _AnalyticsGetAnalyticsEntity.fromJson(json);
}

/// @nodoc
mixin _$AnalyticsGetAnalyticsEntity {
  List<AnalyticsGetAnalyticsAnalyticsEntity> get analytics =>
      throw _privateConstructorUsedError;
  set analytics(List<AnalyticsGetAnalyticsAnalyticsEntity> value) =>
      throw _privateConstructorUsedError;

  /// Serializes this AnalyticsGetAnalyticsEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AnalyticsGetAnalyticsEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AnalyticsGetAnalyticsEntityCopyWith<AnalyticsGetAnalyticsEntity>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AnalyticsGetAnalyticsEntityCopyWith<$Res> {
  factory $AnalyticsGetAnalyticsEntityCopyWith(
          AnalyticsGetAnalyticsEntity value,
          $Res Function(AnalyticsGetAnalyticsEntity) then) =
      _$AnalyticsGetAnalyticsEntityCopyWithImpl<$Res,
          AnalyticsGetAnalyticsEntity>;
  @useResult
  $Res call({List<AnalyticsGetAnalyticsAnalyticsEntity> analytics});
}

/// @nodoc
class _$AnalyticsGetAnalyticsEntityCopyWithImpl<$Res,
        $Val extends AnalyticsGetAnalyticsEntity>
    implements $AnalyticsGetAnalyticsEntityCopyWith<$Res> {
  _$AnalyticsGetAnalyticsEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AnalyticsGetAnalyticsEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? analytics = null,
  }) {
    return _then(_value.copyWith(
      analytics: null == analytics
          ? _value.analytics
          : analytics // ignore: cast_nullable_to_non_nullable
              as List<AnalyticsGetAnalyticsAnalyticsEntity>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AnalyticsGetAnalyticsEntityImplCopyWith<$Res>
    implements $AnalyticsGetAnalyticsEntityCopyWith<$Res> {
  factory _$$AnalyticsGetAnalyticsEntityImplCopyWith(
          _$AnalyticsGetAnalyticsEntityImpl value,
          $Res Function(_$AnalyticsGetAnalyticsEntityImpl) then) =
      __$$AnalyticsGetAnalyticsEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<AnalyticsGetAnalyticsAnalyticsEntity> analytics});
}

/// @nodoc
class __$$AnalyticsGetAnalyticsEntityImplCopyWithImpl<$Res>
    extends _$AnalyticsGetAnalyticsEntityCopyWithImpl<$Res,
        _$AnalyticsGetAnalyticsEntityImpl>
    implements _$$AnalyticsGetAnalyticsEntityImplCopyWith<$Res> {
  __$$AnalyticsGetAnalyticsEntityImplCopyWithImpl(
      _$AnalyticsGetAnalyticsEntityImpl _value,
      $Res Function(_$AnalyticsGetAnalyticsEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of AnalyticsGetAnalyticsEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? analytics = null,
  }) {
    return _then(_$AnalyticsGetAnalyticsEntityImpl(
      analytics: null == analytics
          ? _value.analytics
          : analytics // ignore: cast_nullable_to_non_nullable
              as List<AnalyticsGetAnalyticsAnalyticsEntity>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AnalyticsGetAnalyticsEntityImpl
    implements _AnalyticsGetAnalyticsEntity {
  _$AnalyticsGetAnalyticsEntityImpl({required this.analytics});

  factory _$AnalyticsGetAnalyticsEntityImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$AnalyticsGetAnalyticsEntityImplFromJson(json);

  @override
  List<AnalyticsGetAnalyticsAnalyticsEntity> analytics;

  @override
  String toString() {
    return 'AnalyticsGetAnalyticsEntity(analytics: $analytics)';
  }

  /// Create a copy of AnalyticsGetAnalyticsEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AnalyticsGetAnalyticsEntityImplCopyWith<_$AnalyticsGetAnalyticsEntityImpl>
      get copyWith => __$$AnalyticsGetAnalyticsEntityImplCopyWithImpl<
          _$AnalyticsGetAnalyticsEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AnalyticsGetAnalyticsEntityImplToJson(
      this,
    );
  }
}

abstract class _AnalyticsGetAnalyticsEntity
    implements AnalyticsGetAnalyticsEntity {
  factory _AnalyticsGetAnalyticsEntity(
          {required List<AnalyticsGetAnalyticsAnalyticsEntity> analytics}) =
      _$AnalyticsGetAnalyticsEntityImpl;

  factory _AnalyticsGetAnalyticsEntity.fromJson(Map<String, dynamic> json) =
      _$AnalyticsGetAnalyticsEntityImpl.fromJson;

  @override
  List<AnalyticsGetAnalyticsAnalyticsEntity> get analytics;
  set analytics(List<AnalyticsGetAnalyticsAnalyticsEntity> value);

  /// Create a copy of AnalyticsGetAnalyticsEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AnalyticsGetAnalyticsEntityImplCopyWith<_$AnalyticsGetAnalyticsEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}

AnalyticsGetAnalyticsAnalyticsEntity
    _$AnalyticsGetAnalyticsAnalyticsEntityFromJson(Map<String, dynamic> json) {
  return _AnalyticsGetAnalyticsAnalyticsEntity.fromJson(json);
}

/// @nodoc
mixin _$AnalyticsGetAnalyticsAnalyticsEntity {
  int get id => throw _privateConstructorUsedError;
  set id(int value) => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  set name(String value) => throw _privateConstructorUsedError;
  int get level => throw _privateConstructorUsedError;
  set level(int value) => throw _privateConstructorUsedError;
  int get countOp => throw _privateConstructorUsedError;
  set countOp(int value) => throw _privateConstructorUsedError;
  int get countMas => throw _privateConstructorUsedError;
  set countMas(int value) => throw _privateConstructorUsedError;
  int get countEx => throw _privateConstructorUsedError;
  set countEx(int value) => throw _privateConstructorUsedError;
  int get countShift => throw _privateConstructorUsedError;
  set countShift(int value) => throw _privateConstructorUsedError;
  String get lastAudit => throw _privateConstructorUsedError;
  set lastAudit(String value) => throw _privateConstructorUsedError;
  List<AnalyticsGetAnalyticsAnalyticsAuditHistoryEntity> get auditHistory =>
      throw _privateConstructorUsedError;
  set auditHistory(
          List<AnalyticsGetAnalyticsAnalyticsAuditHistoryEntity> value) =>
      throw _privateConstructorUsedError;

  /// Serializes this AnalyticsGetAnalyticsAnalyticsEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AnalyticsGetAnalyticsAnalyticsEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AnalyticsGetAnalyticsAnalyticsEntityCopyWith<
          AnalyticsGetAnalyticsAnalyticsEntity>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AnalyticsGetAnalyticsAnalyticsEntityCopyWith<$Res> {
  factory $AnalyticsGetAnalyticsAnalyticsEntityCopyWith(
          AnalyticsGetAnalyticsAnalyticsEntity value,
          $Res Function(AnalyticsGetAnalyticsAnalyticsEntity) then) =
      _$AnalyticsGetAnalyticsAnalyticsEntityCopyWithImpl<$Res,
          AnalyticsGetAnalyticsAnalyticsEntity>;
  @useResult
  $Res call(
      {int id,
      String name,
      int level,
      int countOp,
      int countMas,
      int countEx,
      int countShift,
      String lastAudit,
      List<AnalyticsGetAnalyticsAnalyticsAuditHistoryEntity> auditHistory});
}

/// @nodoc
class _$AnalyticsGetAnalyticsAnalyticsEntityCopyWithImpl<$Res,
        $Val extends AnalyticsGetAnalyticsAnalyticsEntity>
    implements $AnalyticsGetAnalyticsAnalyticsEntityCopyWith<$Res> {
  _$AnalyticsGetAnalyticsAnalyticsEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AnalyticsGetAnalyticsAnalyticsEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? level = null,
    Object? countOp = null,
    Object? countMas = null,
    Object? countEx = null,
    Object? countShift = null,
    Object? lastAudit = null,
    Object? auditHistory = null,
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
      countOp: null == countOp
          ? _value.countOp
          : countOp // ignore: cast_nullable_to_non_nullable
              as int,
      countMas: null == countMas
          ? _value.countMas
          : countMas // ignore: cast_nullable_to_non_nullable
              as int,
      countEx: null == countEx
          ? _value.countEx
          : countEx // ignore: cast_nullable_to_non_nullable
              as int,
      countShift: null == countShift
          ? _value.countShift
          : countShift // ignore: cast_nullable_to_non_nullable
              as int,
      lastAudit: null == lastAudit
          ? _value.lastAudit
          : lastAudit // ignore: cast_nullable_to_non_nullable
              as String,
      auditHistory: null == auditHistory
          ? _value.auditHistory
          : auditHistory // ignore: cast_nullable_to_non_nullable
              as List<AnalyticsGetAnalyticsAnalyticsAuditHistoryEntity>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AnalyticsGetAnalyticsAnalyticsEntityImplCopyWith<$Res>
    implements $AnalyticsGetAnalyticsAnalyticsEntityCopyWith<$Res> {
  factory _$$AnalyticsGetAnalyticsAnalyticsEntityImplCopyWith(
          _$AnalyticsGetAnalyticsAnalyticsEntityImpl value,
          $Res Function(_$AnalyticsGetAnalyticsAnalyticsEntityImpl) then) =
      __$$AnalyticsGetAnalyticsAnalyticsEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String name,
      int level,
      int countOp,
      int countMas,
      int countEx,
      int countShift,
      String lastAudit,
      List<AnalyticsGetAnalyticsAnalyticsAuditHistoryEntity> auditHistory});
}

/// @nodoc
class __$$AnalyticsGetAnalyticsAnalyticsEntityImplCopyWithImpl<$Res>
    extends _$AnalyticsGetAnalyticsAnalyticsEntityCopyWithImpl<$Res,
        _$AnalyticsGetAnalyticsAnalyticsEntityImpl>
    implements _$$AnalyticsGetAnalyticsAnalyticsEntityImplCopyWith<$Res> {
  __$$AnalyticsGetAnalyticsAnalyticsEntityImplCopyWithImpl(
      _$AnalyticsGetAnalyticsAnalyticsEntityImpl _value,
      $Res Function(_$AnalyticsGetAnalyticsAnalyticsEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of AnalyticsGetAnalyticsAnalyticsEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? level = null,
    Object? countOp = null,
    Object? countMas = null,
    Object? countEx = null,
    Object? countShift = null,
    Object? lastAudit = null,
    Object? auditHistory = null,
  }) {
    return _then(_$AnalyticsGetAnalyticsAnalyticsEntityImpl(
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
      countOp: null == countOp
          ? _value.countOp
          : countOp // ignore: cast_nullable_to_non_nullable
              as int,
      countMas: null == countMas
          ? _value.countMas
          : countMas // ignore: cast_nullable_to_non_nullable
              as int,
      countEx: null == countEx
          ? _value.countEx
          : countEx // ignore: cast_nullable_to_non_nullable
              as int,
      countShift: null == countShift
          ? _value.countShift
          : countShift // ignore: cast_nullable_to_non_nullable
              as int,
      lastAudit: null == lastAudit
          ? _value.lastAudit
          : lastAudit // ignore: cast_nullable_to_non_nullable
              as String,
      auditHistory: null == auditHistory
          ? _value.auditHistory
          : auditHistory // ignore: cast_nullable_to_non_nullable
              as List<AnalyticsGetAnalyticsAnalyticsAuditHistoryEntity>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AnalyticsGetAnalyticsAnalyticsEntityImpl
    implements _AnalyticsGetAnalyticsAnalyticsEntity {
  _$AnalyticsGetAnalyticsAnalyticsEntityImpl(
      {required this.id,
      required this.name,
      required this.level,
      required this.countOp,
      required this.countMas,
      required this.countEx,
      required this.countShift,
      required this.lastAudit,
      required this.auditHistory});

  factory _$AnalyticsGetAnalyticsAnalyticsEntityImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$AnalyticsGetAnalyticsAnalyticsEntityImplFromJson(json);

  @override
  int id;
  @override
  String name;
  @override
  int level;
  @override
  int countOp;
  @override
  int countMas;
  @override
  int countEx;
  @override
  int countShift;
  @override
  String lastAudit;
  @override
  List<AnalyticsGetAnalyticsAnalyticsAuditHistoryEntity> auditHistory;

  @override
  String toString() {
    return 'AnalyticsGetAnalyticsAnalyticsEntity(id: $id, name: $name, level: $level, countOp: $countOp, countMas: $countMas, countEx: $countEx, countShift: $countShift, lastAudit: $lastAudit, auditHistory: $auditHistory)';
  }

  /// Create a copy of AnalyticsGetAnalyticsAnalyticsEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AnalyticsGetAnalyticsAnalyticsEntityImplCopyWith<
          _$AnalyticsGetAnalyticsAnalyticsEntityImpl>
      get copyWith => __$$AnalyticsGetAnalyticsAnalyticsEntityImplCopyWithImpl<
          _$AnalyticsGetAnalyticsAnalyticsEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AnalyticsGetAnalyticsAnalyticsEntityImplToJson(
      this,
    );
  }
}

abstract class _AnalyticsGetAnalyticsAnalyticsEntity
    implements AnalyticsGetAnalyticsAnalyticsEntity {
  factory _AnalyticsGetAnalyticsAnalyticsEntity(
      {required int id,
      required String name,
      required int level,
      required int countOp,
      required int countMas,
      required int countEx,
      required int countShift,
      required String lastAudit,
      required List<AnalyticsGetAnalyticsAnalyticsAuditHistoryEntity>
          auditHistory}) = _$AnalyticsGetAnalyticsAnalyticsEntityImpl;

  factory _AnalyticsGetAnalyticsAnalyticsEntity.fromJson(
          Map<String, dynamic> json) =
      _$AnalyticsGetAnalyticsAnalyticsEntityImpl.fromJson;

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
  int get countOp;
  set countOp(int value);
  @override
  int get countMas;
  set countMas(int value);
  @override
  int get countEx;
  set countEx(int value);
  @override
  int get countShift;
  set countShift(int value);
  @override
  String get lastAudit;
  set lastAudit(String value);
  @override
  List<AnalyticsGetAnalyticsAnalyticsAuditHistoryEntity> get auditHistory;
  set auditHistory(
      List<AnalyticsGetAnalyticsAnalyticsAuditHistoryEntity> value);

  /// Create a copy of AnalyticsGetAnalyticsAnalyticsEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AnalyticsGetAnalyticsAnalyticsEntityImplCopyWith<
          _$AnalyticsGetAnalyticsAnalyticsEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}

AnalyticsGetAnalyticsAnalyticsAuditHistoryEntity
    _$AnalyticsGetAnalyticsAnalyticsAuditHistoryEntityFromJson(
        Map<String, dynamic> json) {
  return _AnalyticsGetAnalyticsAnalyticsAuditHistoryEntity.fromJson(json);
}

/// @nodoc
mixin _$AnalyticsGetAnalyticsAnalyticsAuditHistoryEntity {
  int get id => throw _privateConstructorUsedError;
  set id(int value) => throw _privateConstructorUsedError;
  String get createdAt => throw _privateConstructorUsedError;
  set createdAt(String value) => throw _privateConstructorUsedError;
  dynamic get openAt => throw _privateConstructorUsedError;
  set openAt(dynamic value) => throw _privateConstructorUsedError;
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
  List<AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntity>
      get resultDetails => throw _privateConstructorUsedError;
  set resultDetails(
          List<AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntity>
              value) =>
      throw _privateConstructorUsedError;
  String get userName => throw _privateConstructorUsedError;
  set userName(String value) => throw _privateConstructorUsedError;
  int get testLevel => throw _privateConstructorUsedError;
  set testLevel(int value) => throw _privateConstructorUsedError;
  String get testName => throw _privateConstructorUsedError;
  set testName(String value) => throw _privateConstructorUsedError;

  /// Serializes this AnalyticsGetAnalyticsAnalyticsAuditHistoryEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AnalyticsGetAnalyticsAnalyticsAuditHistoryEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AnalyticsGetAnalyticsAnalyticsAuditHistoryEntityCopyWith<
          AnalyticsGetAnalyticsAnalyticsAuditHistoryEntity>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AnalyticsGetAnalyticsAnalyticsAuditHistoryEntityCopyWith<$Res> {
  factory $AnalyticsGetAnalyticsAnalyticsAuditHistoryEntityCopyWith(
          AnalyticsGetAnalyticsAnalyticsAuditHistoryEntity value,
          $Res Function(AnalyticsGetAnalyticsAnalyticsAuditHistoryEntity)
              then) =
      _$AnalyticsGetAnalyticsAnalyticsAuditHistoryEntityCopyWithImpl<$Res,
          AnalyticsGetAnalyticsAnalyticsAuditHistoryEntity>;
  @useResult
  $Res call(
      {int id,
      String createdAt,
      dynamic openAt,
      int resultValue,
      bool passed,
      bool audit,
      int divisionId,
      int shiftId,
      String userGUID,
      String employeeGUID,
      String testGUID,
      List<AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntity>
          resultDetails,
      String userName,
      int testLevel,
      String testName});
}

/// @nodoc
class _$AnalyticsGetAnalyticsAnalyticsAuditHistoryEntityCopyWithImpl<$Res,
        $Val extends AnalyticsGetAnalyticsAnalyticsAuditHistoryEntity>
    implements $AnalyticsGetAnalyticsAnalyticsAuditHistoryEntityCopyWith<$Res> {
  _$AnalyticsGetAnalyticsAnalyticsAuditHistoryEntityCopyWithImpl(
      this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AnalyticsGetAnalyticsAnalyticsAuditHistoryEntity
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
    Object? shiftId = null,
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
              as dynamic,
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
      resultDetails: null == resultDetails
          ? _value.resultDetails
          : resultDetails // ignore: cast_nullable_to_non_nullable
              as List<
                  AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntity>,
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
abstract class _$$AnalyticsGetAnalyticsAnalyticsAuditHistoryEntityImplCopyWith<
        $Res>
    implements $AnalyticsGetAnalyticsAnalyticsAuditHistoryEntityCopyWith<$Res> {
  factory _$$AnalyticsGetAnalyticsAnalyticsAuditHistoryEntityImplCopyWith(
          _$AnalyticsGetAnalyticsAnalyticsAuditHistoryEntityImpl value,
          $Res Function(_$AnalyticsGetAnalyticsAnalyticsAuditHistoryEntityImpl)
              then) =
      __$$AnalyticsGetAnalyticsAnalyticsAuditHistoryEntityImplCopyWithImpl<
          $Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String createdAt,
      dynamic openAt,
      int resultValue,
      bool passed,
      bool audit,
      int divisionId,
      int shiftId,
      String userGUID,
      String employeeGUID,
      String testGUID,
      List<AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntity>
          resultDetails,
      String userName,
      int testLevel,
      String testName});
}

/// @nodoc
class __$$AnalyticsGetAnalyticsAnalyticsAuditHistoryEntityImplCopyWithImpl<$Res>
    extends _$AnalyticsGetAnalyticsAnalyticsAuditHistoryEntityCopyWithImpl<$Res,
        _$AnalyticsGetAnalyticsAnalyticsAuditHistoryEntityImpl>
    implements
        _$$AnalyticsGetAnalyticsAnalyticsAuditHistoryEntityImplCopyWith<$Res> {
  __$$AnalyticsGetAnalyticsAnalyticsAuditHistoryEntityImplCopyWithImpl(
      _$AnalyticsGetAnalyticsAnalyticsAuditHistoryEntityImpl _value,
      $Res Function(_$AnalyticsGetAnalyticsAnalyticsAuditHistoryEntityImpl)
          _then)
      : super(_value, _then);

  /// Create a copy of AnalyticsGetAnalyticsAnalyticsAuditHistoryEntity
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
    Object? shiftId = null,
    Object? userGUID = null,
    Object? employeeGUID = null,
    Object? testGUID = null,
    Object? resultDetails = null,
    Object? userName = null,
    Object? testLevel = null,
    Object? testName = null,
  }) {
    return _then(_$AnalyticsGetAnalyticsAnalyticsAuditHistoryEntityImpl(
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
              as dynamic,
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
      resultDetails: null == resultDetails
          ? _value.resultDetails
          : resultDetails // ignore: cast_nullable_to_non_nullable
              as List<
                  AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntity>,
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
class _$AnalyticsGetAnalyticsAnalyticsAuditHistoryEntityImpl
    implements _AnalyticsGetAnalyticsAnalyticsAuditHistoryEntity {
  _$AnalyticsGetAnalyticsAnalyticsAuditHistoryEntityImpl(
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
      required this.resultDetails,
      required this.userName,
      required this.testLevel,
      required this.testName});

  factory _$AnalyticsGetAnalyticsAnalyticsAuditHistoryEntityImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$AnalyticsGetAnalyticsAnalyticsAuditHistoryEntityImplFromJson(json);

  @override
  int id;
  @override
  String createdAt;
  @override
  dynamic openAt;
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
  List<AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntity>
      resultDetails;
  @override
  String userName;
  @override
  int testLevel;
  @override
  String testName;

  @override
  String toString() {
    return 'AnalyticsGetAnalyticsAnalyticsAuditHistoryEntity(id: $id, createdAt: $createdAt, openAt: $openAt, resultValue: $resultValue, passed: $passed, audit: $audit, divisionId: $divisionId, shiftId: $shiftId, userGUID: $userGUID, employeeGUID: $employeeGUID, testGUID: $testGUID, resultDetails: $resultDetails, userName: $userName, testLevel: $testLevel, testName: $testName)';
  }

  /// Create a copy of AnalyticsGetAnalyticsAnalyticsAuditHistoryEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AnalyticsGetAnalyticsAnalyticsAuditHistoryEntityImplCopyWith<
          _$AnalyticsGetAnalyticsAnalyticsAuditHistoryEntityImpl>
      get copyWith =>
          __$$AnalyticsGetAnalyticsAnalyticsAuditHistoryEntityImplCopyWithImpl<
                  _$AnalyticsGetAnalyticsAnalyticsAuditHistoryEntityImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AnalyticsGetAnalyticsAnalyticsAuditHistoryEntityImplToJson(
      this,
    );
  }
}

abstract class _AnalyticsGetAnalyticsAnalyticsAuditHistoryEntity
    implements AnalyticsGetAnalyticsAnalyticsAuditHistoryEntity {
  factory _AnalyticsGetAnalyticsAnalyticsAuditHistoryEntity(
          {required int id,
          required String createdAt,
          required dynamic openAt,
          required int resultValue,
          required bool passed,
          required bool audit,
          required int divisionId,
          required int shiftId,
          required String userGUID,
          required String employeeGUID,
          required String testGUID,
          required List<
                  AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntity>
              resultDetails,
          required String userName,
          required int testLevel,
          required String testName}) =
      _$AnalyticsGetAnalyticsAnalyticsAuditHistoryEntityImpl;

  factory _AnalyticsGetAnalyticsAnalyticsAuditHistoryEntity.fromJson(
          Map<String, dynamic> json) =
      _$AnalyticsGetAnalyticsAnalyticsAuditHistoryEntityImpl.fromJson;

  @override
  int get id;
  set id(int value);
  @override
  String get createdAt;
  set createdAt(String value);
  @override
  dynamic get openAt;
  set openAt(dynamic value);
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
  List<AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntity>
      get resultDetails;
  set resultDetails(
      List<AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntity>
          value);
  @override
  String get userName;
  set userName(String value);
  @override
  int get testLevel;
  set testLevel(int value);
  @override
  String get testName;
  set testName(String value);

  /// Create a copy of AnalyticsGetAnalyticsAnalyticsAuditHistoryEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AnalyticsGetAnalyticsAnalyticsAuditHistoryEntityImplCopyWith<
          _$AnalyticsGetAnalyticsAnalyticsAuditHistoryEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}

AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntity
    _$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntityFromJson(
        Map<String, dynamic> json) {
  return _AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntity
      .fromJson(json);
}

/// @nodoc
mixin _$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntity {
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
  AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntity
      get question => throw _privateConstructorUsedError;
  set question(
          AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntity
              value) =>
      throw _privateConstructorUsedError;

  /// Serializes this AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntityCopyWith<
          AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntity>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntityCopyWith<
    $Res> {
  factory $AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntityCopyWith(
          AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntity value,
          $Res Function(
                  AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntity)
              then) =
      _$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntityCopyWithImpl<
          $Res, AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntity>;
  @useResult
  $Res call(
      {int id,
      int value,
      String comment,
      int userTestId,
      int questionId,
      AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntity
          question});

  $AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntityCopyWith<
      $Res> get question;
}

/// @nodoc
class _$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntityCopyWithImpl<
        $Res,
        $Val extends AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntity>
    implements
        $AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntityCopyWith<
            $Res> {
  _$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntityCopyWithImpl(
      this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntity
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
              as AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntity,
    ) as $Val);
  }

  /// Create a copy of AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntityCopyWith<
      $Res> get question {
    return $AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntityCopyWith<
        $Res>(_value.question, (value) {
      return _then(_value.copyWith(question: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntityImplCopyWith<
        $Res>
    implements
        $AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntityCopyWith<
            $Res> {
  factory _$$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntityImplCopyWith(
          _$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntityImpl value,
          $Res Function(
                  _$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntityImpl)
              then) =
      __$$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntityImplCopyWithImpl<
          $Res>;
  @override
  @useResult
  $Res call(
      {int id,
      int value,
      String comment,
      int userTestId,
      int questionId,
      AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntity
          question});

  @override
  $AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntityCopyWith<
      $Res> get question;
}

/// @nodoc
class __$$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntityImplCopyWithImpl<
        $Res>
    extends _$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntityCopyWithImpl<
        $Res,
        _$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntityImpl>
    implements
        _$$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntityImplCopyWith<
            $Res> {
  __$$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntityImplCopyWithImpl(
      _$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntityImpl
          _value,
      $Res Function(
              _$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntityImpl)
          _then)
      : super(_value, _then);

  /// Create a copy of AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntity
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
    return _then(
        _$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntityImpl(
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
              as AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntity,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntityImpl
    implements _AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntity {
  _$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntityImpl(
      {required this.id,
      required this.value,
      required this.comment,
      required this.userTestId,
      required this.questionId,
      required this.question});

  factory _$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntityImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntityImplFromJson(
          json);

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
  AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntity
      question;

  @override
  String toString() {
    return 'AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntity(id: $id, value: $value, comment: $comment, userTestId: $userTestId, questionId: $questionId, question: $question)';
  }

  /// Create a copy of AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntityImplCopyWith<
          _$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntityImpl>
      get copyWith =>
          __$$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntityImplCopyWithImpl<
                  _$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntityImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntityImplToJson(
      this,
    );
  }
}

abstract class _AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntity
    implements AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntity {
  factory _AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntity(
          {required int id,
          required int value,
          required String comment,
          required int userTestId,
          required int questionId,
          required AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntity
              question}) =
      _$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntityImpl;

  factory _AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntity.fromJson(
          Map<String, dynamic> json) =
      _$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntityImpl
      .fromJson;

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
  AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntity
      get question;
  set question(
      AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntity
          value);

  /// Create a copy of AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntityImplCopyWith<
          _$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}

AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntity
    _$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntityFromJson(
        Map<String, dynamic> json) {
  return _AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntity
      .fromJson(json);
}

/// @nodoc
mixin _$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntity {
  int get id => throw _privateConstructorUsedError;
  set id(int value) => throw _privateConstructorUsedError;
  String get value => throw _privateConstructorUsedError;
  set value(String value) => throw _privateConstructorUsedError;
  int get type => throw _privateConstructorUsedError;
  set type(int value) => throw _privateConstructorUsedError;
  int get level => throw _privateConstructorUsedError;
  set level(int value) => throw _privateConstructorUsedError;

  /// Serializes this AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntityCopyWith<
          AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntity>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntityCopyWith<
    $Res> {
  factory $AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntityCopyWith(
          AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntity
              value,
          $Res Function(
                  AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntity)
              then) =
      _$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntityCopyWithImpl<
          $Res,
          AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntity>;
  @useResult
  $Res call({int id, String value, int type, int level});
}

/// @nodoc
class _$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntityCopyWithImpl<
        $Res,
        $Val extends AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntity>
    implements
        $AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntityCopyWith<
            $Res> {
  _$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntityCopyWithImpl(
      this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntity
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
abstract class _$$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntityImplCopyWith<
        $Res>
    implements
        $AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntityCopyWith<
            $Res> {
  factory _$$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntityImplCopyWith(
          _$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntityImpl
              value,
          $Res Function(
                  _$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntityImpl)
              then) =
      __$$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntityImplCopyWithImpl<
          $Res>;
  @override
  @useResult
  $Res call({int id, String value, int type, int level});
}

/// @nodoc
class __$$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntityImplCopyWithImpl<
        $Res>
    extends _$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntityCopyWithImpl<
        $Res,
        _$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntityImpl>
    implements
        _$$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntityImplCopyWith<
            $Res> {
  __$$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntityImplCopyWithImpl(
      _$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntityImpl
          _value,
      $Res Function(
              _$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntityImpl)
          _then)
      : super(_value, _then);

  /// Create a copy of AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? value = null,
    Object? type = null,
    Object? level = null,
  }) {
    return _then(
        _$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntityImpl(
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
class _$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntityImpl
    implements
        _AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntity {
  _$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntityImpl(
      {required this.id,
      required this.value,
      required this.type,
      required this.level});

  factory _$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntityImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntityImplFromJson(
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
    return 'AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntity(id: $id, value: $value, type: $type, level: $level)';
  }

  /// Create a copy of AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntityImplCopyWith<
          _$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntityImpl>
      get copyWith =>
          __$$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntityImplCopyWithImpl<
                  _$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntityImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntityImplToJson(
      this,
    );
  }
}

abstract class _AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntity
    implements
        AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntity {
  factory _AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntity(
          {required int id,
          required String value,
          required int type,
          required int level}) =
      _$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntityImpl;

  factory _AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntity.fromJson(
          Map<String, dynamic> json) =
      _$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntityImpl
      .fromJson;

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

  /// Create a copy of AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntityImplCopyWith<
          _$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}
