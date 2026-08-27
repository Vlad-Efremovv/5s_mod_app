// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'support_my_report_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SupportMyReportEntity _$SupportMyReportEntityFromJson(
    Map<String, dynamic> json) {
  return _SupportMyReportEntity.fromJson(json);
}

/// @nodoc
mixin _$SupportMyReportEntity {
  List<SupportMyReportAllReportEntity> get allReport =>
      throw _privateConstructorUsedError;
  set allReport(List<SupportMyReportAllReportEntity> value) =>
      throw _privateConstructorUsedError;

  /// Serializes this SupportMyReportEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SupportMyReportEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SupportMyReportEntityCopyWith<SupportMyReportEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SupportMyReportEntityCopyWith<$Res> {
  factory $SupportMyReportEntityCopyWith(SupportMyReportEntity value,
          $Res Function(SupportMyReportEntity) then) =
      _$SupportMyReportEntityCopyWithImpl<$Res, SupportMyReportEntity>;
  @useResult
  $Res call({List<SupportMyReportAllReportEntity> allReport});
}

/// @nodoc
class _$SupportMyReportEntityCopyWithImpl<$Res,
        $Val extends SupportMyReportEntity>
    implements $SupportMyReportEntityCopyWith<$Res> {
  _$SupportMyReportEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SupportMyReportEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? allReport = null,
  }) {
    return _then(_value.copyWith(
      allReport: null == allReport
          ? _value.allReport
          : allReport // ignore: cast_nullable_to_non_nullable
              as List<SupportMyReportAllReportEntity>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SupportMyReportEntityImplCopyWith<$Res>
    implements $SupportMyReportEntityCopyWith<$Res> {
  factory _$$SupportMyReportEntityImplCopyWith(
          _$SupportMyReportEntityImpl value,
          $Res Function(_$SupportMyReportEntityImpl) then) =
      __$$SupportMyReportEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<SupportMyReportAllReportEntity> allReport});
}

/// @nodoc
class __$$SupportMyReportEntityImplCopyWithImpl<$Res>
    extends _$SupportMyReportEntityCopyWithImpl<$Res,
        _$SupportMyReportEntityImpl>
    implements _$$SupportMyReportEntityImplCopyWith<$Res> {
  __$$SupportMyReportEntityImplCopyWithImpl(_$SupportMyReportEntityImpl _value,
      $Res Function(_$SupportMyReportEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of SupportMyReportEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? allReport = null,
  }) {
    return _then(_$SupportMyReportEntityImpl(
      allReport: null == allReport
          ? _value.allReport
          : allReport // ignore: cast_nullable_to_non_nullable
              as List<SupportMyReportAllReportEntity>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SupportMyReportEntityImpl implements _SupportMyReportEntity {
  _$SupportMyReportEntityImpl({required this.allReport});

  factory _$SupportMyReportEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$SupportMyReportEntityImplFromJson(json);

  @override
  List<SupportMyReportAllReportEntity> allReport;

  @override
  String toString() {
    return 'SupportMyReportEntity(allReport: $allReport)';
  }

  /// Create a copy of SupportMyReportEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SupportMyReportEntityImplCopyWith<_$SupportMyReportEntityImpl>
      get copyWith => __$$SupportMyReportEntityImplCopyWithImpl<
          _$SupportMyReportEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SupportMyReportEntityImplToJson(
      this,
    );
  }
}

abstract class _SupportMyReportEntity implements SupportMyReportEntity {
  factory _SupportMyReportEntity(
          {required List<SupportMyReportAllReportEntity> allReport}) =
      _$SupportMyReportEntityImpl;

  factory _SupportMyReportEntity.fromJson(Map<String, dynamic> json) =
      _$SupportMyReportEntityImpl.fromJson;

  @override
  List<SupportMyReportAllReportEntity> get allReport;
  set allReport(List<SupportMyReportAllReportEntity> value);

  /// Create a copy of SupportMyReportEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SupportMyReportEntityImplCopyWith<_$SupportMyReportEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}

SupportMyReportAllReportEntity _$SupportMyReportAllReportEntityFromJson(
    Map<String, dynamic> json) {
  return _SupportMyReportAllReportEntity.fromJson(json);
}

/// @nodoc
mixin _$SupportMyReportAllReportEntity {
  int get id => throw _privateConstructorUsedError;
  set id(int value) => throw _privateConstructorUsedError;
  String get createdAt => throw _privateConstructorUsedError;
  set createdAt(String value) => throw _privateConstructorUsedError;
  String? get feedbackAt => throw _privateConstructorUsedError;
  set feedbackAt(String? value) => throw _privateConstructorUsedError;
  String get report => throw _privateConstructorUsedError;
  set report(String value) => throw _privateConstructorUsedError;
  String? get feedback => throw _privateConstructorUsedError;
  set feedback(String? value) => throw _privateConstructorUsedError;
  String get usersGUID => throw _privateConstructorUsedError;
  set usersGUID(String value) => throw _privateConstructorUsedError;

  /// Serializes this SupportMyReportAllReportEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SupportMyReportAllReportEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SupportMyReportAllReportEntityCopyWith<SupportMyReportAllReportEntity>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SupportMyReportAllReportEntityCopyWith<$Res> {
  factory $SupportMyReportAllReportEntityCopyWith(
          SupportMyReportAllReportEntity value,
          $Res Function(SupportMyReportAllReportEntity) then) =
      _$SupportMyReportAllReportEntityCopyWithImpl<$Res,
          SupportMyReportAllReportEntity>;
  @useResult
  $Res call(
      {int id,
      String createdAt,
      String? feedbackAt,
      String report,
      String? feedback,
      String usersGUID});
}

/// @nodoc
class _$SupportMyReportAllReportEntityCopyWithImpl<$Res,
        $Val extends SupportMyReportAllReportEntity>
    implements $SupportMyReportAllReportEntityCopyWith<$Res> {
  _$SupportMyReportAllReportEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SupportMyReportAllReportEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? createdAt = null,
    Object? feedbackAt = freezed,
    Object? report = null,
    Object? feedback = freezed,
    Object? usersGUID = null,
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
      feedbackAt: freezed == feedbackAt
          ? _value.feedbackAt
          : feedbackAt // ignore: cast_nullable_to_non_nullable
              as String?,
      report: null == report
          ? _value.report
          : report // ignore: cast_nullable_to_non_nullable
              as String,
      feedback: freezed == feedback
          ? _value.feedback
          : feedback // ignore: cast_nullable_to_non_nullable
              as String?,
      usersGUID: null == usersGUID
          ? _value.usersGUID
          : usersGUID // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SupportMyReportAllReportEntityImplCopyWith<$Res>
    implements $SupportMyReportAllReportEntityCopyWith<$Res> {
  factory _$$SupportMyReportAllReportEntityImplCopyWith(
          _$SupportMyReportAllReportEntityImpl value,
          $Res Function(_$SupportMyReportAllReportEntityImpl) then) =
      __$$SupportMyReportAllReportEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String createdAt,
      String? feedbackAt,
      String report,
      String? feedback,
      String usersGUID});
}

/// @nodoc
class __$$SupportMyReportAllReportEntityImplCopyWithImpl<$Res>
    extends _$SupportMyReportAllReportEntityCopyWithImpl<$Res,
        _$SupportMyReportAllReportEntityImpl>
    implements _$$SupportMyReportAllReportEntityImplCopyWith<$Res> {
  __$$SupportMyReportAllReportEntityImplCopyWithImpl(
      _$SupportMyReportAllReportEntityImpl _value,
      $Res Function(_$SupportMyReportAllReportEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of SupportMyReportAllReportEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? createdAt = null,
    Object? feedbackAt = freezed,
    Object? report = null,
    Object? feedback = freezed,
    Object? usersGUID = null,
  }) {
    return _then(_$SupportMyReportAllReportEntityImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
      feedbackAt: freezed == feedbackAt
          ? _value.feedbackAt
          : feedbackAt // ignore: cast_nullable_to_non_nullable
              as String?,
      report: null == report
          ? _value.report
          : report // ignore: cast_nullable_to_non_nullable
              as String,
      feedback: freezed == feedback
          ? _value.feedback
          : feedback // ignore: cast_nullable_to_non_nullable
              as String?,
      usersGUID: null == usersGUID
          ? _value.usersGUID
          : usersGUID // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SupportMyReportAllReportEntityImpl
    implements _SupportMyReportAllReportEntity {
  _$SupportMyReportAllReportEntityImpl(
      {required this.id,
      required this.createdAt,
      required this.feedbackAt,
      required this.report,
      required this.feedback,
      required this.usersGUID});

  factory _$SupportMyReportAllReportEntityImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$SupportMyReportAllReportEntityImplFromJson(json);

  @override
  int id;
  @override
  String createdAt;
  @override
  String? feedbackAt;
  @override
  String report;
  @override
  String? feedback;
  @override
  String usersGUID;

  @override
  String toString() {
    return 'SupportMyReportAllReportEntity(id: $id, createdAt: $createdAt, feedbackAt: $feedbackAt, report: $report, feedback: $feedback, usersGUID: $usersGUID)';
  }

  /// Create a copy of SupportMyReportAllReportEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SupportMyReportAllReportEntityImplCopyWith<
          _$SupportMyReportAllReportEntityImpl>
      get copyWith => __$$SupportMyReportAllReportEntityImplCopyWithImpl<
          _$SupportMyReportAllReportEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SupportMyReportAllReportEntityImplToJson(
      this,
    );
  }
}

abstract class _SupportMyReportAllReportEntity
    implements SupportMyReportAllReportEntity {
  factory _SupportMyReportAllReportEntity(
      {required int id,
      required String createdAt,
      required String? feedbackAt,
      required String report,
      required String? feedback,
      required String usersGUID}) = _$SupportMyReportAllReportEntityImpl;

  factory _SupportMyReportAllReportEntity.fromJson(Map<String, dynamic> json) =
      _$SupportMyReportAllReportEntityImpl.fromJson;

  @override
  int get id;
  set id(int value);
  @override
  String get createdAt;
  set createdAt(String value);
  @override
  String? get feedbackAt;
  set feedbackAt(String? value);
  @override
  String get report;
  set report(String value);
  @override
  String? get feedback;
  set feedback(String? value);
  @override
  String get usersGUID;
  set usersGUID(String value);

  /// Create a copy of SupportMyReportAllReportEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SupportMyReportAllReportEntityImplCopyWith<
          _$SupportMyReportAllReportEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}
