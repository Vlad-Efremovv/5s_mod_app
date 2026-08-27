// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'audit_get_test_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AuditGetTestEntity _$AuditGetTestEntityFromJson(Map<String, dynamic> json) {
  return _AuditGetTestEntity.fromJson(json);
}

/// @nodoc
mixin _$AuditGetTestEntity {
  List<AuditGetTestTestEntity>? get test => throw _privateConstructorUsedError;
  set test(List<AuditGetTestTestEntity>? value) =>
      throw _privateConstructorUsedError;

  /// Serializes this AuditGetTestEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AuditGetTestEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AuditGetTestEntityCopyWith<AuditGetTestEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuditGetTestEntityCopyWith<$Res> {
  factory $AuditGetTestEntityCopyWith(
          AuditGetTestEntity value, $Res Function(AuditGetTestEntity) then) =
      _$AuditGetTestEntityCopyWithImpl<$Res, AuditGetTestEntity>;
  @useResult
  $Res call({List<AuditGetTestTestEntity>? test});
}

/// @nodoc
class _$AuditGetTestEntityCopyWithImpl<$Res, $Val extends AuditGetTestEntity>
    implements $AuditGetTestEntityCopyWith<$Res> {
  _$AuditGetTestEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AuditGetTestEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? test = freezed,
  }) {
    return _then(_value.copyWith(
      test: freezed == test
          ? _value.test
          : test // ignore: cast_nullable_to_non_nullable
              as List<AuditGetTestTestEntity>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AuditGetTestEntityImplCopyWith<$Res>
    implements $AuditGetTestEntityCopyWith<$Res> {
  factory _$$AuditGetTestEntityImplCopyWith(_$AuditGetTestEntityImpl value,
          $Res Function(_$AuditGetTestEntityImpl) then) =
      __$$AuditGetTestEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<AuditGetTestTestEntity>? test});
}

/// @nodoc
class __$$AuditGetTestEntityImplCopyWithImpl<$Res>
    extends _$AuditGetTestEntityCopyWithImpl<$Res, _$AuditGetTestEntityImpl>
    implements _$$AuditGetTestEntityImplCopyWith<$Res> {
  __$$AuditGetTestEntityImplCopyWithImpl(_$AuditGetTestEntityImpl _value,
      $Res Function(_$AuditGetTestEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuditGetTestEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? test = freezed,
  }) {
    return _then(_$AuditGetTestEntityImpl(
      test: freezed == test
          ? _value.test
          : test // ignore: cast_nullable_to_non_nullable
              as List<AuditGetTestTestEntity>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AuditGetTestEntityImpl implements _AuditGetTestEntity {
  _$AuditGetTestEntityImpl({required this.test});

  factory _$AuditGetTestEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$AuditGetTestEntityImplFromJson(json);

  @override
  List<AuditGetTestTestEntity>? test;

  @override
  String toString() {
    return 'AuditGetTestEntity(test: $test)';
  }

  /// Create a copy of AuditGetTestEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AuditGetTestEntityImplCopyWith<_$AuditGetTestEntityImpl> get copyWith =>
      __$$AuditGetTestEntityImplCopyWithImpl<_$AuditGetTestEntityImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AuditGetTestEntityImplToJson(
      this,
    );
  }
}

abstract class _AuditGetTestEntity implements AuditGetTestEntity {
  factory _AuditGetTestEntity({required List<AuditGetTestTestEntity>? test}) =
      _$AuditGetTestEntityImpl;

  factory _AuditGetTestEntity.fromJson(Map<String, dynamic> json) =
      _$AuditGetTestEntityImpl.fromJson;

  @override
  List<AuditGetTestTestEntity>? get test;
  set test(List<AuditGetTestTestEntity>? value);

  /// Create a copy of AuditGetTestEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AuditGetTestEntityImplCopyWith<_$AuditGetTestEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AuditGetTestTestEntity _$AuditGetTestTestEntityFromJson(
    Map<String, dynamic> json) {
  return _AuditGetTestTestEntity.fromJson(json);
}

/// @nodoc
mixin _$AuditGetTestTestEntity {
  @JsonKey(name: 'GUID')
  String get GUID => throw _privateConstructorUsedError;
  @JsonKey(name: 'GUID')
  set GUID(String value) => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  set name(String value) => throw _privateConstructorUsedError;
  int get level => throw _privateConstructorUsedError;
  set level(int value) => throw _privateConstructorUsedError;
  int get minResult => throw _privateConstructorUsedError;
  set minResult(int value) => throw _privateConstructorUsedError;
  List<AuditGetTestTestQuestionsEntity> get questions =>
      throw _privateConstructorUsedError;
  set questions(List<AuditGetTestTestQuestionsEntity> value) =>
      throw _privateConstructorUsedError;

  /// Serializes this AuditGetTestTestEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AuditGetTestTestEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AuditGetTestTestEntityCopyWith<AuditGetTestTestEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuditGetTestTestEntityCopyWith<$Res> {
  factory $AuditGetTestTestEntityCopyWith(AuditGetTestTestEntity value,
          $Res Function(AuditGetTestTestEntity) then) =
      _$AuditGetTestTestEntityCopyWithImpl<$Res, AuditGetTestTestEntity>;
  @useResult
  $Res call(
      {@JsonKey(name: 'GUID') String GUID,
      String name,
      int level,
      int minResult,
      List<AuditGetTestTestQuestionsEntity> questions});
}

/// @nodoc
class _$AuditGetTestTestEntityCopyWithImpl<$Res,
        $Val extends AuditGetTestTestEntity>
    implements $AuditGetTestTestEntityCopyWith<$Res> {
  _$AuditGetTestTestEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AuditGetTestTestEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? GUID = null,
    Object? name = null,
    Object? level = null,
    Object? minResult = null,
    Object? questions = null,
  }) {
    return _then(_value.copyWith(
      GUID: null == GUID
          ? _value.GUID
          : GUID // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      level: null == level
          ? _value.level
          : level // ignore: cast_nullable_to_non_nullable
              as int,
      minResult: null == minResult
          ? _value.minResult
          : minResult // ignore: cast_nullable_to_non_nullable
              as int,
      questions: null == questions
          ? _value.questions
          : questions // ignore: cast_nullable_to_non_nullable
              as List<AuditGetTestTestQuestionsEntity>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AuditGetTestTestEntityImplCopyWith<$Res>
    implements $AuditGetTestTestEntityCopyWith<$Res> {
  factory _$$AuditGetTestTestEntityImplCopyWith(
          _$AuditGetTestTestEntityImpl value,
          $Res Function(_$AuditGetTestTestEntityImpl) then) =
      __$$AuditGetTestTestEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'GUID') String GUID,
      String name,
      int level,
      int minResult,
      List<AuditGetTestTestQuestionsEntity> questions});
}

/// @nodoc
class __$$AuditGetTestTestEntityImplCopyWithImpl<$Res>
    extends _$AuditGetTestTestEntityCopyWithImpl<$Res,
        _$AuditGetTestTestEntityImpl>
    implements _$$AuditGetTestTestEntityImplCopyWith<$Res> {
  __$$AuditGetTestTestEntityImplCopyWithImpl(
      _$AuditGetTestTestEntityImpl _value,
      $Res Function(_$AuditGetTestTestEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuditGetTestTestEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? GUID = null,
    Object? name = null,
    Object? level = null,
    Object? minResult = null,
    Object? questions = null,
  }) {
    return _then(_$AuditGetTestTestEntityImpl(
      GUID: null == GUID
          ? _value.GUID
          : GUID // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      level: null == level
          ? _value.level
          : level // ignore: cast_nullable_to_non_nullable
              as int,
      minResult: null == minResult
          ? _value.minResult
          : minResult // ignore: cast_nullable_to_non_nullable
              as int,
      questions: null == questions
          ? _value.questions
          : questions // ignore: cast_nullable_to_non_nullable
              as List<AuditGetTestTestQuestionsEntity>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AuditGetTestTestEntityImpl implements _AuditGetTestTestEntity {
  _$AuditGetTestTestEntityImpl(
      {@JsonKey(name: 'GUID') required this.GUID,
      required this.name,
      required this.level,
      required this.minResult,
      required this.questions});

  factory _$AuditGetTestTestEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$AuditGetTestTestEntityImplFromJson(json);

  @override
  @JsonKey(name: 'GUID')
  String GUID;
  @override
  String name;
  @override
  int level;
  @override
  int minResult;
  @override
  List<AuditGetTestTestQuestionsEntity> questions;

  @override
  String toString() {
    return 'AuditGetTestTestEntity(GUID: $GUID, name: $name, level: $level, minResult: $minResult, questions: $questions)';
  }

  /// Create a copy of AuditGetTestTestEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AuditGetTestTestEntityImplCopyWith<_$AuditGetTestTestEntityImpl>
      get copyWith => __$$AuditGetTestTestEntityImplCopyWithImpl<
          _$AuditGetTestTestEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AuditGetTestTestEntityImplToJson(
      this,
    );
  }
}

abstract class _AuditGetTestTestEntity implements AuditGetTestTestEntity {
  factory _AuditGetTestTestEntity(
          {@JsonKey(name: 'GUID') required String GUID,
          required String name,
          required int level,
          required int minResult,
          required List<AuditGetTestTestQuestionsEntity> questions}) =
      _$AuditGetTestTestEntityImpl;

  factory _AuditGetTestTestEntity.fromJson(Map<String, dynamic> json) =
      _$AuditGetTestTestEntityImpl.fromJson;

  @override
  @JsonKey(name: 'GUID')
  String get GUID;
  @JsonKey(name: 'GUID')
  set GUID(String value);
  @override
  String get name;
  set name(String value);
  @override
  int get level;
  set level(int value);
  @override
  int get minResult;
  set minResult(int value);
  @override
  List<AuditGetTestTestQuestionsEntity> get questions;
  set questions(List<AuditGetTestTestQuestionsEntity> value);

  /// Create a copy of AuditGetTestTestEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AuditGetTestTestEntityImplCopyWith<_$AuditGetTestTestEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}

AuditGetTestTestQuestionsEntity _$AuditGetTestTestQuestionsEntityFromJson(
    Map<String, dynamic> json) {
  return _AuditGetTestTestQuestionsEntity.fromJson(json);
}

/// @nodoc
mixin _$AuditGetTestTestQuestionsEntity {
  int get id => throw _privateConstructorUsedError;
  set id(int value) => throw _privateConstructorUsedError;
  String get value => throw _privateConstructorUsedError;
  set value(String value) => throw _privateConstructorUsedError;
  int get type => throw _privateConstructorUsedError;
  set type(int value) => throw _privateConstructorUsedError;
  String get comment => throw _privateConstructorUsedError;
  set comment(String value) => throw _privateConstructorUsedError;
  int get evaluation => throw _privateConstructorUsedError;
  set evaluation(int value) => throw _privateConstructorUsedError;

  /// Serializes this AuditGetTestTestQuestionsEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AuditGetTestTestQuestionsEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AuditGetTestTestQuestionsEntityCopyWith<AuditGetTestTestQuestionsEntity>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuditGetTestTestQuestionsEntityCopyWith<$Res> {
  factory $AuditGetTestTestQuestionsEntityCopyWith(
          AuditGetTestTestQuestionsEntity value,
          $Res Function(AuditGetTestTestQuestionsEntity) then) =
      _$AuditGetTestTestQuestionsEntityCopyWithImpl<$Res,
          AuditGetTestTestQuestionsEntity>;
  @useResult
  $Res call({int id, String value, int type, String comment, int evaluation});
}

/// @nodoc
class _$AuditGetTestTestQuestionsEntityCopyWithImpl<$Res,
        $Val extends AuditGetTestTestQuestionsEntity>
    implements $AuditGetTestTestQuestionsEntityCopyWith<$Res> {
  _$AuditGetTestTestQuestionsEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AuditGetTestTestQuestionsEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? value = null,
    Object? type = null,
    Object? comment = null,
    Object? evaluation = null,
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
      comment: null == comment
          ? _value.comment
          : comment // ignore: cast_nullable_to_non_nullable
              as String,
      evaluation: null == evaluation
          ? _value.evaluation
          : evaluation // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AuditGetTestTestQuestionsEntityImplCopyWith<$Res>
    implements $AuditGetTestTestQuestionsEntityCopyWith<$Res> {
  factory _$$AuditGetTestTestQuestionsEntityImplCopyWith(
          _$AuditGetTestTestQuestionsEntityImpl value,
          $Res Function(_$AuditGetTestTestQuestionsEntityImpl) then) =
      __$$AuditGetTestTestQuestionsEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String value, int type, String comment, int evaluation});
}

/// @nodoc
class __$$AuditGetTestTestQuestionsEntityImplCopyWithImpl<$Res>
    extends _$AuditGetTestTestQuestionsEntityCopyWithImpl<$Res,
        _$AuditGetTestTestQuestionsEntityImpl>
    implements _$$AuditGetTestTestQuestionsEntityImplCopyWith<$Res> {
  __$$AuditGetTestTestQuestionsEntityImplCopyWithImpl(
      _$AuditGetTestTestQuestionsEntityImpl _value,
      $Res Function(_$AuditGetTestTestQuestionsEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuditGetTestTestQuestionsEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? value = null,
    Object? type = null,
    Object? comment = null,
    Object? evaluation = null,
  }) {
    return _then(_$AuditGetTestTestQuestionsEntityImpl(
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
      comment: null == comment
          ? _value.comment
          : comment // ignore: cast_nullable_to_non_nullable
              as String,
      evaluation: null == evaluation
          ? _value.evaluation
          : evaluation // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AuditGetTestTestQuestionsEntityImpl
    implements _AuditGetTestTestQuestionsEntity {
  _$AuditGetTestTestQuestionsEntityImpl(
      {required this.id,
      required this.value,
      required this.type,
      required this.comment,
      required this.evaluation});

  factory _$AuditGetTestTestQuestionsEntityImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$AuditGetTestTestQuestionsEntityImplFromJson(json);

  @override
  int id;
  @override
  String value;
  @override
  int type;
  @override
  String comment;
  @override
  int evaluation;

  @override
  String toString() {
    return 'AuditGetTestTestQuestionsEntity(id: $id, value: $value, type: $type, comment: $comment, evaluation: $evaluation)';
  }

  /// Create a copy of AuditGetTestTestQuestionsEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AuditGetTestTestQuestionsEntityImplCopyWith<
          _$AuditGetTestTestQuestionsEntityImpl>
      get copyWith => __$$AuditGetTestTestQuestionsEntityImplCopyWithImpl<
          _$AuditGetTestTestQuestionsEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AuditGetTestTestQuestionsEntityImplToJson(
      this,
    );
  }
}

abstract class _AuditGetTestTestQuestionsEntity
    implements AuditGetTestTestQuestionsEntity {
  factory _AuditGetTestTestQuestionsEntity(
      {required int id,
      required String value,
      required int type,
      required String comment,
      required int evaluation}) = _$AuditGetTestTestQuestionsEntityImpl;

  factory _AuditGetTestTestQuestionsEntity.fromJson(Map<String, dynamic> json) =
      _$AuditGetTestTestQuestionsEntityImpl.fromJson;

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
  String get comment;
  set comment(String value);
  @override
  int get evaluation;
  set evaluation(int value);

  /// Create a copy of AuditGetTestTestQuestionsEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AuditGetTestTestQuestionsEntityImplCopyWith<
          _$AuditGetTestTestQuestionsEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}
