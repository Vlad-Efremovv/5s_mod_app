// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'local_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

LocalEntity _$LocalEntityFromJson(Map<String, dynamic> json) {
  return _LocalEntity.fromJson(json);
}

/// @nodoc
mixin _$LocalEntity {
  LocalArgEntity? get arg => throw _privateConstructorUsedError;
  set arg(LocalArgEntity? value) => throw _privateConstructorUsedError;
  List<LocalTestEntity>? get test => throw _privateConstructorUsedError;
  set test(List<LocalTestEntity>? value) => throw _privateConstructorUsedError;

  /// Serializes this LocalEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LocalEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LocalEntityCopyWith<LocalEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LocalEntityCopyWith<$Res> {
  factory $LocalEntityCopyWith(
          LocalEntity value, $Res Function(LocalEntity) then) =
      _$LocalEntityCopyWithImpl<$Res, LocalEntity>;
  @useResult
  $Res call({LocalArgEntity? arg, List<LocalTestEntity>? test});

  $LocalArgEntityCopyWith<$Res>? get arg;
}

/// @nodoc
class _$LocalEntityCopyWithImpl<$Res, $Val extends LocalEntity>
    implements $LocalEntityCopyWith<$Res> {
  _$LocalEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LocalEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? arg = freezed,
    Object? test = freezed,
  }) {
    return _then(_value.copyWith(
      arg: freezed == arg
          ? _value.arg
          : arg // ignore: cast_nullable_to_non_nullable
              as LocalArgEntity?,
      test: freezed == test
          ? _value.test
          : test // ignore: cast_nullable_to_non_nullable
              as List<LocalTestEntity>?,
    ) as $Val);
  }

  /// Create a copy of LocalEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LocalArgEntityCopyWith<$Res>? get arg {
    if (_value.arg == null) {
      return null;
    }

    return $LocalArgEntityCopyWith<$Res>(_value.arg!, (value) {
      return _then(_value.copyWith(arg: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$LocalEntityImplCopyWith<$Res>
    implements $LocalEntityCopyWith<$Res> {
  factory _$$LocalEntityImplCopyWith(
          _$LocalEntityImpl value, $Res Function(_$LocalEntityImpl) then) =
      __$$LocalEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({LocalArgEntity? arg, List<LocalTestEntity>? test});

  @override
  $LocalArgEntityCopyWith<$Res>? get arg;
}

/// @nodoc
class __$$LocalEntityImplCopyWithImpl<$Res>
    extends _$LocalEntityCopyWithImpl<$Res, _$LocalEntityImpl>
    implements _$$LocalEntityImplCopyWith<$Res> {
  __$$LocalEntityImplCopyWithImpl(
      _$LocalEntityImpl _value, $Res Function(_$LocalEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of LocalEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? arg = freezed,
    Object? test = freezed,
  }) {
    return _then(_$LocalEntityImpl(
      arg: freezed == arg
          ? _value.arg
          : arg // ignore: cast_nullable_to_non_nullable
              as LocalArgEntity?,
      test: freezed == test
          ? _value.test
          : test // ignore: cast_nullable_to_non_nullable
              as List<LocalTestEntity>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LocalEntityImpl implements _LocalEntity {
  _$LocalEntityImpl({required this.arg, required this.test});

  factory _$LocalEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$LocalEntityImplFromJson(json);

  @override
  LocalArgEntity? arg;
  @override
  List<LocalTestEntity>? test;

  @override
  String toString() {
    return 'LocalEntity(arg: $arg, test: $test)';
  }

  /// Create a copy of LocalEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LocalEntityImplCopyWith<_$LocalEntityImpl> get copyWith =>
      __$$LocalEntityImplCopyWithImpl<_$LocalEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LocalEntityImplToJson(
      this,
    );
  }
}

abstract class _LocalEntity implements LocalEntity {
  factory _LocalEntity(
      {required LocalArgEntity? arg,
      required List<LocalTestEntity>? test}) = _$LocalEntityImpl;

  factory _LocalEntity.fromJson(Map<String, dynamic> json) =
      _$LocalEntityImpl.fromJson;

  @override
  LocalArgEntity? get arg;
  set arg(LocalArgEntity? value);
  @override
  List<LocalTestEntity>? get test;
  set test(List<LocalTestEntity>? value);

  /// Create a copy of LocalEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LocalEntityImplCopyWith<_$LocalEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

LocalArgEntity _$LocalArgEntityFromJson(Map<String, dynamic> json) {
  return _LocalArgEntity.fromJson(json);
}

/// @nodoc
mixin _$LocalArgEntity {
  int get type => throw _privateConstructorUsedError;
  set type(int value) => throw _privateConstructorUsedError;
  bool get save => throw _privateConstructorUsedError;
  set save(bool value) => throw _privateConstructorUsedError;
  int get testLevel => throw _privateConstructorUsedError;
  set testLevel(int value) => throw _privateConstructorUsedError;
  int get testId => throw _privateConstructorUsedError;
  set testId(int value) => throw _privateConstructorUsedError;
  int get divisionId => throw _privateConstructorUsedError;
  set divisionId(int value) => throw _privateConstructorUsedError;

  /// Serializes this LocalArgEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LocalArgEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LocalArgEntityCopyWith<LocalArgEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LocalArgEntityCopyWith<$Res> {
  factory $LocalArgEntityCopyWith(
          LocalArgEntity value, $Res Function(LocalArgEntity) then) =
      _$LocalArgEntityCopyWithImpl<$Res, LocalArgEntity>;
  @useResult
  $Res call({int type, bool save, int testLevel, int testId, int divisionId});
}

/// @nodoc
class _$LocalArgEntityCopyWithImpl<$Res, $Val extends LocalArgEntity>
    implements $LocalArgEntityCopyWith<$Res> {
  _$LocalArgEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LocalArgEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? save = null,
    Object? testLevel = null,
    Object? testId = null,
    Object? divisionId = null,
  }) {
    return _then(_value.copyWith(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as int,
      save: null == save
          ? _value.save
          : save // ignore: cast_nullable_to_non_nullable
              as bool,
      testLevel: null == testLevel
          ? _value.testLevel
          : testLevel // ignore: cast_nullable_to_non_nullable
              as int,
      testId: null == testId
          ? _value.testId
          : testId // ignore: cast_nullable_to_non_nullable
              as int,
      divisionId: null == divisionId
          ? _value.divisionId
          : divisionId // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LocalArgEntityImplCopyWith<$Res>
    implements $LocalArgEntityCopyWith<$Res> {
  factory _$$LocalArgEntityImplCopyWith(_$LocalArgEntityImpl value,
          $Res Function(_$LocalArgEntityImpl) then) =
      __$$LocalArgEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int type, bool save, int testLevel, int testId, int divisionId});
}

/// @nodoc
class __$$LocalArgEntityImplCopyWithImpl<$Res>
    extends _$LocalArgEntityCopyWithImpl<$Res, _$LocalArgEntityImpl>
    implements _$$LocalArgEntityImplCopyWith<$Res> {
  __$$LocalArgEntityImplCopyWithImpl(
      _$LocalArgEntityImpl _value, $Res Function(_$LocalArgEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of LocalArgEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? save = null,
    Object? testLevel = null,
    Object? testId = null,
    Object? divisionId = null,
  }) {
    return _then(_$LocalArgEntityImpl(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as int,
      save: null == save
          ? _value.save
          : save // ignore: cast_nullable_to_non_nullable
              as bool,
      testLevel: null == testLevel
          ? _value.testLevel
          : testLevel // ignore: cast_nullable_to_non_nullable
              as int,
      testId: null == testId
          ? _value.testId
          : testId // ignore: cast_nullable_to_non_nullable
              as int,
      divisionId: null == divisionId
          ? _value.divisionId
          : divisionId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LocalArgEntityImpl implements _LocalArgEntity {
  _$LocalArgEntityImpl(
      {required this.type,
      required this.save,
      required this.testLevel,
      required this.testId,
      required this.divisionId});

  factory _$LocalArgEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$LocalArgEntityImplFromJson(json);

  @override
  int type;
  @override
  bool save;
  @override
  int testLevel;
  @override
  int testId;
  @override
  int divisionId;

  @override
  String toString() {
    return 'LocalArgEntity(type: $type, save: $save, testLevel: $testLevel, testId: $testId, divisionId: $divisionId)';
  }

  /// Create a copy of LocalArgEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LocalArgEntityImplCopyWith<_$LocalArgEntityImpl> get copyWith =>
      __$$LocalArgEntityImplCopyWithImpl<_$LocalArgEntityImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LocalArgEntityImplToJson(
      this,
    );
  }
}

abstract class _LocalArgEntity implements LocalArgEntity {
  factory _LocalArgEntity(
      {required int type,
      required bool save,
      required int testLevel,
      required int testId,
      required int divisionId}) = _$LocalArgEntityImpl;

  factory _LocalArgEntity.fromJson(Map<String, dynamic> json) =
      _$LocalArgEntityImpl.fromJson;

  @override
  int get type;
  set type(int value);
  @override
  bool get save;
  set save(bool value);
  @override
  int get testLevel;
  set testLevel(int value);
  @override
  int get testId;
  set testId(int value);
  @override
  int get divisionId;
  set divisionId(int value);

  /// Create a copy of LocalArgEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LocalArgEntityImplCopyWith<_$LocalArgEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

LocalTestEntity _$LocalTestEntityFromJson(Map<String, dynamic> json) {
  return _LocalTestEntity.fromJson(json);
}

/// @nodoc
mixin _$LocalTestEntity {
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
  List<LocalTestQuestionsEntity> get questions =>
      throw _privateConstructorUsedError;
  set questions(List<LocalTestQuestionsEntity> value) =>
      throw _privateConstructorUsedError;

  /// Serializes this LocalTestEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LocalTestEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LocalTestEntityCopyWith<LocalTestEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LocalTestEntityCopyWith<$Res> {
  factory $LocalTestEntityCopyWith(
          LocalTestEntity value, $Res Function(LocalTestEntity) then) =
      _$LocalTestEntityCopyWithImpl<$Res, LocalTestEntity>;
  @useResult
  $Res call(
      {@JsonKey(name: 'GUID') String GUID,
      String name,
      int level,
      int minResult,
      List<LocalTestQuestionsEntity> questions});
}

/// @nodoc
class _$LocalTestEntityCopyWithImpl<$Res, $Val extends LocalTestEntity>
    implements $LocalTestEntityCopyWith<$Res> {
  _$LocalTestEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LocalTestEntity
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
              as List<LocalTestQuestionsEntity>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LocalTestEntityImplCopyWith<$Res>
    implements $LocalTestEntityCopyWith<$Res> {
  factory _$$LocalTestEntityImplCopyWith(_$LocalTestEntityImpl value,
          $Res Function(_$LocalTestEntityImpl) then) =
      __$$LocalTestEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'GUID') String GUID,
      String name,
      int level,
      int minResult,
      List<LocalTestQuestionsEntity> questions});
}

/// @nodoc
class __$$LocalTestEntityImplCopyWithImpl<$Res>
    extends _$LocalTestEntityCopyWithImpl<$Res, _$LocalTestEntityImpl>
    implements _$$LocalTestEntityImplCopyWith<$Res> {
  __$$LocalTestEntityImplCopyWithImpl(
      _$LocalTestEntityImpl _value, $Res Function(_$LocalTestEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of LocalTestEntity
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
    return _then(_$LocalTestEntityImpl(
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
              as List<LocalTestQuestionsEntity>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LocalTestEntityImpl implements _LocalTestEntity {
  _$LocalTestEntityImpl(
      {@JsonKey(name: 'GUID') required this.GUID,
      required this.name,
      required this.level,
      required this.minResult,
      required this.questions});

  factory _$LocalTestEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$LocalTestEntityImplFromJson(json);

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
  List<LocalTestQuestionsEntity> questions;

  @override
  String toString() {
    return 'LocalTestEntity(GUID: $GUID, name: $name, level: $level, minResult: $minResult, questions: $questions)';
  }

  /// Create a copy of LocalTestEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LocalTestEntityImplCopyWith<_$LocalTestEntityImpl> get copyWith =>
      __$$LocalTestEntityImplCopyWithImpl<_$LocalTestEntityImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LocalTestEntityImplToJson(
      this,
    );
  }
}

abstract class _LocalTestEntity implements LocalTestEntity {
  factory _LocalTestEntity(
          {@JsonKey(name: 'GUID') required String GUID,
          required String name,
          required int level,
          required int minResult,
          required List<LocalTestQuestionsEntity> questions}) =
      _$LocalTestEntityImpl;

  factory _LocalTestEntity.fromJson(Map<String, dynamic> json) =
      _$LocalTestEntityImpl.fromJson;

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
  List<LocalTestQuestionsEntity> get questions;
  set questions(List<LocalTestQuestionsEntity> value);

  /// Create a copy of LocalTestEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LocalTestEntityImplCopyWith<_$LocalTestEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

LocalTestQuestionsEntity _$LocalTestQuestionsEntityFromJson(
    Map<String, dynamic> json) {
  return _LocalTestQuestionsEntity.fromJson(json);
}

/// @nodoc
mixin _$LocalTestQuestionsEntity {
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

  /// Serializes this LocalTestQuestionsEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LocalTestQuestionsEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LocalTestQuestionsEntityCopyWith<LocalTestQuestionsEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LocalTestQuestionsEntityCopyWith<$Res> {
  factory $LocalTestQuestionsEntityCopyWith(LocalTestQuestionsEntity value,
          $Res Function(LocalTestQuestionsEntity) then) =
      _$LocalTestQuestionsEntityCopyWithImpl<$Res, LocalTestQuestionsEntity>;
  @useResult
  $Res call({int id, String value, int type, String comment, int evaluation});
}

/// @nodoc
class _$LocalTestQuestionsEntityCopyWithImpl<$Res,
        $Val extends LocalTestQuestionsEntity>
    implements $LocalTestQuestionsEntityCopyWith<$Res> {
  _$LocalTestQuestionsEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LocalTestQuestionsEntity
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
abstract class _$$LocalTestQuestionsEntityImplCopyWith<$Res>
    implements $LocalTestQuestionsEntityCopyWith<$Res> {
  factory _$$LocalTestQuestionsEntityImplCopyWith(
          _$LocalTestQuestionsEntityImpl value,
          $Res Function(_$LocalTestQuestionsEntityImpl) then) =
      __$$LocalTestQuestionsEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String value, int type, String comment, int evaluation});
}

/// @nodoc
class __$$LocalTestQuestionsEntityImplCopyWithImpl<$Res>
    extends _$LocalTestQuestionsEntityCopyWithImpl<$Res,
        _$LocalTestQuestionsEntityImpl>
    implements _$$LocalTestQuestionsEntityImplCopyWith<$Res> {
  __$$LocalTestQuestionsEntityImplCopyWithImpl(
      _$LocalTestQuestionsEntityImpl _value,
      $Res Function(_$LocalTestQuestionsEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of LocalTestQuestionsEntity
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
    return _then(_$LocalTestQuestionsEntityImpl(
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
class _$LocalTestQuestionsEntityImpl implements _LocalTestQuestionsEntity {
  _$LocalTestQuestionsEntityImpl(
      {required this.id,
      required this.value,
      required this.type,
      required this.comment,
      required this.evaluation});

  factory _$LocalTestQuestionsEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$LocalTestQuestionsEntityImplFromJson(json);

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
    return 'LocalTestQuestionsEntity(id: $id, value: $value, type: $type, comment: $comment, evaluation: $evaluation)';
  }

  /// Create a copy of LocalTestQuestionsEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LocalTestQuestionsEntityImplCopyWith<_$LocalTestQuestionsEntityImpl>
      get copyWith => __$$LocalTestQuestionsEntityImplCopyWithImpl<
          _$LocalTestQuestionsEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LocalTestQuestionsEntityImplToJson(
      this,
    );
  }
}

abstract class _LocalTestQuestionsEntity implements LocalTestQuestionsEntity {
  factory _LocalTestQuestionsEntity(
      {required int id,
      required String value,
      required int type,
      required String comment,
      required int evaluation}) = _$LocalTestQuestionsEntityImpl;

  factory _LocalTestQuestionsEntity.fromJson(Map<String, dynamic> json) =
      _$LocalTestQuestionsEntityImpl.fromJson;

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

  /// Create a copy of LocalTestQuestionsEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LocalTestQuestionsEntityImplCopyWith<_$LocalTestQuestionsEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}
