// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_test_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

GetTestEntity _$GetTestEntityFromJson(Map<String, dynamic> json) {
  return _GetTestEntity.fromJson(json);
}

/// @nodoc
mixin _$GetTestEntity {
  List<GetTestTestEntity>? get test => throw _privateConstructorUsedError;
  set test(List<GetTestTestEntity>? value) =>
      throw _privateConstructorUsedError;

  /// Serializes this GetTestEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GetTestEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GetTestEntityCopyWith<GetTestEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GetTestEntityCopyWith<$Res> {
  factory $GetTestEntityCopyWith(
          GetTestEntity value, $Res Function(GetTestEntity) then) =
      _$GetTestEntityCopyWithImpl<$Res, GetTestEntity>;
  @useResult
  $Res call({List<GetTestTestEntity>? test});
}

/// @nodoc
class _$GetTestEntityCopyWithImpl<$Res, $Val extends GetTestEntity>
    implements $GetTestEntityCopyWith<$Res> {
  _$GetTestEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GetTestEntity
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
              as List<GetTestTestEntity>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GetTestEntityImplCopyWith<$Res>
    implements $GetTestEntityCopyWith<$Res> {
  factory _$$GetTestEntityImplCopyWith(
          _$GetTestEntityImpl value, $Res Function(_$GetTestEntityImpl) then) =
      __$$GetTestEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<GetTestTestEntity>? test});
}

/// @nodoc
class __$$GetTestEntityImplCopyWithImpl<$Res>
    extends _$GetTestEntityCopyWithImpl<$Res, _$GetTestEntityImpl>
    implements _$$GetTestEntityImplCopyWith<$Res> {
  __$$GetTestEntityImplCopyWithImpl(
      _$GetTestEntityImpl _value, $Res Function(_$GetTestEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of GetTestEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? test = freezed,
  }) {
    return _then(_$GetTestEntityImpl(
      test: freezed == test
          ? _value.test
          : test // ignore: cast_nullable_to_non_nullable
              as List<GetTestTestEntity>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GetTestEntityImpl implements _GetTestEntity {
  _$GetTestEntityImpl({required this.test});

  factory _$GetTestEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$GetTestEntityImplFromJson(json);

  @override
  List<GetTestTestEntity>? test;

  @override
  String toString() {
    return 'GetTestEntity(test: $test)';
  }

  /// Create a copy of GetTestEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetTestEntityImplCopyWith<_$GetTestEntityImpl> get copyWith =>
      __$$GetTestEntityImplCopyWithImpl<_$GetTestEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GetTestEntityImplToJson(
      this,
    );
  }
}

abstract class _GetTestEntity implements GetTestEntity {
  factory _GetTestEntity({required List<GetTestTestEntity>? test}) =
      _$GetTestEntityImpl;

  factory _GetTestEntity.fromJson(Map<String, dynamic> json) =
      _$GetTestEntityImpl.fromJson;

  @override
  List<GetTestTestEntity>? get test;
  set test(List<GetTestTestEntity>? value);

  /// Create a copy of GetTestEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetTestEntityImplCopyWith<_$GetTestEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

GetTestTestEntity _$GetTestTestEntityFromJson(Map<String, dynamic> json) {
  return _GetTestTestEntity.fromJson(json);
}

/// @nodoc
mixin _$GetTestTestEntity {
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
  List<GetTestTestQuestionsEntity> get questions =>
      throw _privateConstructorUsedError;
  set questions(List<GetTestTestQuestionsEntity> value) =>
      throw _privateConstructorUsedError;

  /// Serializes this GetTestTestEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GetTestTestEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GetTestTestEntityCopyWith<GetTestTestEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GetTestTestEntityCopyWith<$Res> {
  factory $GetTestTestEntityCopyWith(
          GetTestTestEntity value, $Res Function(GetTestTestEntity) then) =
      _$GetTestTestEntityCopyWithImpl<$Res, GetTestTestEntity>;
  @useResult
  $Res call(
      {@JsonKey(name: 'GUID') String GUID,
      String name,
      int level,
      int minResult,
      List<GetTestTestQuestionsEntity> questions});
}

/// @nodoc
class _$GetTestTestEntityCopyWithImpl<$Res, $Val extends GetTestTestEntity>
    implements $GetTestTestEntityCopyWith<$Res> {
  _$GetTestTestEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GetTestTestEntity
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
              as List<GetTestTestQuestionsEntity>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GetTestTestEntityImplCopyWith<$Res>
    implements $GetTestTestEntityCopyWith<$Res> {
  factory _$$GetTestTestEntityImplCopyWith(_$GetTestTestEntityImpl value,
          $Res Function(_$GetTestTestEntityImpl) then) =
      __$$GetTestTestEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'GUID') String GUID,
      String name,
      int level,
      int minResult,
      List<GetTestTestQuestionsEntity> questions});
}

/// @nodoc
class __$$GetTestTestEntityImplCopyWithImpl<$Res>
    extends _$GetTestTestEntityCopyWithImpl<$Res, _$GetTestTestEntityImpl>
    implements _$$GetTestTestEntityImplCopyWith<$Res> {
  __$$GetTestTestEntityImplCopyWithImpl(_$GetTestTestEntityImpl _value,
      $Res Function(_$GetTestTestEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of GetTestTestEntity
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
    return _then(_$GetTestTestEntityImpl(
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
              as List<GetTestTestQuestionsEntity>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GetTestTestEntityImpl implements _GetTestTestEntity {
  _$GetTestTestEntityImpl(
      {@JsonKey(name: 'GUID') required this.GUID,
      required this.name,
      required this.level,
      required this.minResult,
      required this.questions});

  factory _$GetTestTestEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$GetTestTestEntityImplFromJson(json);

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
  List<GetTestTestQuestionsEntity> questions;

  @override
  String toString() {
    return 'GetTestTestEntity(GUID: $GUID, name: $name, level: $level, minResult: $minResult, questions: $questions)';
  }

  /// Create a copy of GetTestTestEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetTestTestEntityImplCopyWith<_$GetTestTestEntityImpl> get copyWith =>
      __$$GetTestTestEntityImplCopyWithImpl<_$GetTestTestEntityImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GetTestTestEntityImplToJson(
      this,
    );
  }
}

abstract class _GetTestTestEntity implements GetTestTestEntity {
  factory _GetTestTestEntity(
          {@JsonKey(name: 'GUID') required String GUID,
          required String name,
          required int level,
          required int minResult,
          required List<GetTestTestQuestionsEntity> questions}) =
      _$GetTestTestEntityImpl;

  factory _GetTestTestEntity.fromJson(Map<String, dynamic> json) =
      _$GetTestTestEntityImpl.fromJson;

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
  List<GetTestTestQuestionsEntity> get questions;
  set questions(List<GetTestTestQuestionsEntity> value);

  /// Create a copy of GetTestTestEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetTestTestEntityImplCopyWith<_$GetTestTestEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

GetTestTestQuestionsEntity _$GetTestTestQuestionsEntityFromJson(
    Map<String, dynamic> json) {
  return _GetTestTestQuestionsEntity.fromJson(json);
}

/// @nodoc
mixin _$GetTestTestQuestionsEntity {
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

  /// Serializes this GetTestTestQuestionsEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GetTestTestQuestionsEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GetTestTestQuestionsEntityCopyWith<GetTestTestQuestionsEntity>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GetTestTestQuestionsEntityCopyWith<$Res> {
  factory $GetTestTestQuestionsEntityCopyWith(GetTestTestQuestionsEntity value,
          $Res Function(GetTestTestQuestionsEntity) then) =
      _$GetTestTestQuestionsEntityCopyWithImpl<$Res,
          GetTestTestQuestionsEntity>;
  @useResult
  $Res call({int id, String value, int type, String comment, int evaluation});
}

/// @nodoc
class _$GetTestTestQuestionsEntityCopyWithImpl<$Res,
        $Val extends GetTestTestQuestionsEntity>
    implements $GetTestTestQuestionsEntityCopyWith<$Res> {
  _$GetTestTestQuestionsEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GetTestTestQuestionsEntity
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
abstract class _$$GetTestTestQuestionsEntityImplCopyWith<$Res>
    implements $GetTestTestQuestionsEntityCopyWith<$Res> {
  factory _$$GetTestTestQuestionsEntityImplCopyWith(
          _$GetTestTestQuestionsEntityImpl value,
          $Res Function(_$GetTestTestQuestionsEntityImpl) then) =
      __$$GetTestTestQuestionsEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String value, int type, String comment, int evaluation});
}

/// @nodoc
class __$$GetTestTestQuestionsEntityImplCopyWithImpl<$Res>
    extends _$GetTestTestQuestionsEntityCopyWithImpl<$Res,
        _$GetTestTestQuestionsEntityImpl>
    implements _$$GetTestTestQuestionsEntityImplCopyWith<$Res> {
  __$$GetTestTestQuestionsEntityImplCopyWithImpl(
      _$GetTestTestQuestionsEntityImpl _value,
      $Res Function(_$GetTestTestQuestionsEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of GetTestTestQuestionsEntity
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
    return _then(_$GetTestTestQuestionsEntityImpl(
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
class _$GetTestTestQuestionsEntityImpl implements _GetTestTestQuestionsEntity {
  _$GetTestTestQuestionsEntityImpl(
      {required this.id,
      required this.value,
      required this.type,
      required this.comment,
      required this.evaluation});

  factory _$GetTestTestQuestionsEntityImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$GetTestTestQuestionsEntityImplFromJson(json);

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
    return 'GetTestTestQuestionsEntity(id: $id, value: $value, type: $type, comment: $comment, evaluation: $evaluation)';
  }

  /// Create a copy of GetTestTestQuestionsEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetTestTestQuestionsEntityImplCopyWith<_$GetTestTestQuestionsEntityImpl>
      get copyWith => __$$GetTestTestQuestionsEntityImplCopyWithImpl<
          _$GetTestTestQuestionsEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GetTestTestQuestionsEntityImplToJson(
      this,
    );
  }
}

abstract class _GetTestTestQuestionsEntity
    implements GetTestTestQuestionsEntity {
  factory _GetTestTestQuestionsEntity(
      {required int id,
      required String value,
      required int type,
      required String comment,
      required int evaluation}) = _$GetTestTestQuestionsEntityImpl;

  factory _GetTestTestQuestionsEntity.fromJson(Map<String, dynamic> json) =
      _$GetTestTestQuestionsEntityImpl.fromJson;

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

  /// Create a copy of GetTestTestQuestionsEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetTestTestQuestionsEntityImplCopyWith<_$GetTestTestQuestionsEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}
