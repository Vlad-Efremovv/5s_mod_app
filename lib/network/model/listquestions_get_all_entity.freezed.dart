// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'listquestions_get_all_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ListquestionsGetAllEntity _$ListquestionsGetAllEntityFromJson(
    Map<String, dynamic> json) {
  return _ListquestionsGetAllEntity.fromJson(json);
}

/// @nodoc
mixin _$ListquestionsGetAllEntity {
  List<ListquestionsGetAllAllQuestionsEntity>? get allQuestions =>
      throw _privateConstructorUsedError;
  set allQuestions(List<ListquestionsGetAllAllQuestionsEntity>? value) =>
      throw _privateConstructorUsedError;
  List<ListquestionsGetAllAllUserEntity>? get allUser =>
      throw _privateConstructorUsedError;
  set allUser(List<ListquestionsGetAllAllUserEntity>? value) =>
      throw _privateConstructorUsedError;

  /// Serializes this ListquestionsGetAllEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ListquestionsGetAllEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ListquestionsGetAllEntityCopyWith<ListquestionsGetAllEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ListquestionsGetAllEntityCopyWith<$Res> {
  factory $ListquestionsGetAllEntityCopyWith(ListquestionsGetAllEntity value,
          $Res Function(ListquestionsGetAllEntity) then) =
      _$ListquestionsGetAllEntityCopyWithImpl<$Res, ListquestionsGetAllEntity>;
  @useResult
  $Res call(
      {List<ListquestionsGetAllAllQuestionsEntity>? allQuestions,
      List<ListquestionsGetAllAllUserEntity>? allUser});
}

/// @nodoc
class _$ListquestionsGetAllEntityCopyWithImpl<$Res,
        $Val extends ListquestionsGetAllEntity>
    implements $ListquestionsGetAllEntityCopyWith<$Res> {
  _$ListquestionsGetAllEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ListquestionsGetAllEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? allQuestions = freezed,
    Object? allUser = freezed,
  }) {
    return _then(_value.copyWith(
      allQuestions: freezed == allQuestions
          ? _value.allQuestions
          : allQuestions // ignore: cast_nullable_to_non_nullable
              as List<ListquestionsGetAllAllQuestionsEntity>?,
      allUser: freezed == allUser
          ? _value.allUser
          : allUser // ignore: cast_nullable_to_non_nullable
              as List<ListquestionsGetAllAllUserEntity>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ListquestionsGetAllEntityImplCopyWith<$Res>
    implements $ListquestionsGetAllEntityCopyWith<$Res> {
  factory _$$ListquestionsGetAllEntityImplCopyWith(
          _$ListquestionsGetAllEntityImpl value,
          $Res Function(_$ListquestionsGetAllEntityImpl) then) =
      __$$ListquestionsGetAllEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<ListquestionsGetAllAllQuestionsEntity>? allQuestions,
      List<ListquestionsGetAllAllUserEntity>? allUser});
}

/// @nodoc
class __$$ListquestionsGetAllEntityImplCopyWithImpl<$Res>
    extends _$ListquestionsGetAllEntityCopyWithImpl<$Res,
        _$ListquestionsGetAllEntityImpl>
    implements _$$ListquestionsGetAllEntityImplCopyWith<$Res> {
  __$$ListquestionsGetAllEntityImplCopyWithImpl(
      _$ListquestionsGetAllEntityImpl _value,
      $Res Function(_$ListquestionsGetAllEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of ListquestionsGetAllEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? allQuestions = freezed,
    Object? allUser = freezed,
  }) {
    return _then(_$ListquestionsGetAllEntityImpl(
      allQuestions: freezed == allQuestions
          ? _value.allQuestions
          : allQuestions // ignore: cast_nullable_to_non_nullable
              as List<ListquestionsGetAllAllQuestionsEntity>?,
      allUser: freezed == allUser
          ? _value.allUser
          : allUser // ignore: cast_nullable_to_non_nullable
              as List<ListquestionsGetAllAllUserEntity>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ListquestionsGetAllEntityImpl implements _ListquestionsGetAllEntity {
  _$ListquestionsGetAllEntityImpl(
      {required this.allQuestions, required this.allUser});

  factory _$ListquestionsGetAllEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$ListquestionsGetAllEntityImplFromJson(json);

  @override
  List<ListquestionsGetAllAllQuestionsEntity>? allQuestions;
  @override
  List<ListquestionsGetAllAllUserEntity>? allUser;

  @override
  String toString() {
    return 'ListquestionsGetAllEntity(allQuestions: $allQuestions, allUser: $allUser)';
  }

  /// Create a copy of ListquestionsGetAllEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ListquestionsGetAllEntityImplCopyWith<_$ListquestionsGetAllEntityImpl>
      get copyWith => __$$ListquestionsGetAllEntityImplCopyWithImpl<
          _$ListquestionsGetAllEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ListquestionsGetAllEntityImplToJson(
      this,
    );
  }
}

abstract class _ListquestionsGetAllEntity implements ListquestionsGetAllEntity {
  factory _ListquestionsGetAllEntity(
          {required List<ListquestionsGetAllAllQuestionsEntity>? allQuestions,
          required List<ListquestionsGetAllAllUserEntity>? allUser}) =
      _$ListquestionsGetAllEntityImpl;

  factory _ListquestionsGetAllEntity.fromJson(Map<String, dynamic> json) =
      _$ListquestionsGetAllEntityImpl.fromJson;

  @override
  List<ListquestionsGetAllAllQuestionsEntity>? get allQuestions;
  set allQuestions(List<ListquestionsGetAllAllQuestionsEntity>? value);
  @override
  List<ListquestionsGetAllAllUserEntity>? get allUser;
  set allUser(List<ListquestionsGetAllAllUserEntity>? value);

  /// Create a copy of ListquestionsGetAllEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ListquestionsGetAllEntityImplCopyWith<_$ListquestionsGetAllEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}

ListquestionsGetAllAllQuestionsEntity
    _$ListquestionsGetAllAllQuestionsEntityFromJson(Map<String, dynamic> json) {
  return _ListquestionsGetAllAllQuestionsEntity.fromJson(json);
}

/// @nodoc
mixin _$ListquestionsGetAllAllQuestionsEntity {
  @JsonKey(name: 'GUID')
  String get GUID => throw _privateConstructorUsedError;
  @JsonKey(name: 'GUID')
  set GUID(String value) => throw _privateConstructorUsedError;
  String get subject => throw _privateConstructorUsedError;
  set subject(String value) => throw _privateConstructorUsedError;
  String get proposal => throw _privateConstructorUsedError;
  set proposal(String value) => throw _privateConstructorUsedError;
  String? get comment => throw _privateConstructorUsedError;
  set comment(String? value) => throw _privateConstructorUsedError;
  String get createdAt => throw _privateConstructorUsedError;
  set createdAt(String value) => throw _privateConstructorUsedError;
  int get status => throw _privateConstructorUsedError;
  set status(int value) => throw _privateConstructorUsedError;
  String get userGUID => throw _privateConstructorUsedError;
  set userGUID(String value) => throw _privateConstructorUsedError;
  String? get employeeGUID => throw _privateConstructorUsedError;
  set employeeGUID(String? value) => throw _privateConstructorUsedError;
  ListquestionsGetAllAllQuestionsUserEntity get user =>
      throw _privateConstructorUsedError;
  set user(ListquestionsGetAllAllQuestionsUserEntity value) =>
      throw _privateConstructorUsedError;
  ListquestionsGetAllAllQuestionsEmployeeEntity? get employee =>
      throw _privateConstructorUsedError;
  set employee(ListquestionsGetAllAllQuestionsEmployeeEntity? value) =>
      throw _privateConstructorUsedError;
  List<String> get files => throw _privateConstructorUsedError;
  set files(List<String> value) => throw _privateConstructorUsedError;

  /// Serializes this ListquestionsGetAllAllQuestionsEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ListquestionsGetAllAllQuestionsEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ListquestionsGetAllAllQuestionsEntityCopyWith<
          ListquestionsGetAllAllQuestionsEntity>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ListquestionsGetAllAllQuestionsEntityCopyWith<$Res> {
  factory $ListquestionsGetAllAllQuestionsEntityCopyWith(
          ListquestionsGetAllAllQuestionsEntity value,
          $Res Function(ListquestionsGetAllAllQuestionsEntity) then) =
      _$ListquestionsGetAllAllQuestionsEntityCopyWithImpl<$Res,
          ListquestionsGetAllAllQuestionsEntity>;
  @useResult
  $Res call(
      {@JsonKey(name: 'GUID') String GUID,
      String subject,
      String proposal,
      String? comment,
      String createdAt,
      int status,
      String userGUID,
      String? employeeGUID,
      ListquestionsGetAllAllQuestionsUserEntity user,
      ListquestionsGetAllAllQuestionsEmployeeEntity? employee,
      List<String> files});

  $ListquestionsGetAllAllQuestionsUserEntityCopyWith<$Res> get user;
  $ListquestionsGetAllAllQuestionsEmployeeEntityCopyWith<$Res>? get employee;
}

/// @nodoc
class _$ListquestionsGetAllAllQuestionsEntityCopyWithImpl<$Res,
        $Val extends ListquestionsGetAllAllQuestionsEntity>
    implements $ListquestionsGetAllAllQuestionsEntityCopyWith<$Res> {
  _$ListquestionsGetAllAllQuestionsEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ListquestionsGetAllAllQuestionsEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? GUID = null,
    Object? subject = null,
    Object? proposal = null,
    Object? comment = freezed,
    Object? createdAt = null,
    Object? status = null,
    Object? userGUID = null,
    Object? employeeGUID = freezed,
    Object? user = null,
    Object? employee = freezed,
    Object? files = null,
  }) {
    return _then(_value.copyWith(
      GUID: null == GUID
          ? _value.GUID
          : GUID // ignore: cast_nullable_to_non_nullable
              as String,
      subject: null == subject
          ? _value.subject
          : subject // ignore: cast_nullable_to_non_nullable
              as String,
      proposal: null == proposal
          ? _value.proposal
          : proposal // ignore: cast_nullable_to_non_nullable
              as String,
      comment: freezed == comment
          ? _value.comment
          : comment // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as int,
      userGUID: null == userGUID
          ? _value.userGUID
          : userGUID // ignore: cast_nullable_to_non_nullable
              as String,
      employeeGUID: freezed == employeeGUID
          ? _value.employeeGUID
          : employeeGUID // ignore: cast_nullable_to_non_nullable
              as String?,
      user: null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as ListquestionsGetAllAllQuestionsUserEntity,
      employee: freezed == employee
          ? _value.employee
          : employee // ignore: cast_nullable_to_non_nullable
              as ListquestionsGetAllAllQuestionsEmployeeEntity?,
      files: null == files
          ? _value.files
          : files // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ) as $Val);
  }

  /// Create a copy of ListquestionsGetAllAllQuestionsEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ListquestionsGetAllAllQuestionsUserEntityCopyWith<$Res> get user {
    return $ListquestionsGetAllAllQuestionsUserEntityCopyWith<$Res>(_value.user,
        (value) {
      return _then(_value.copyWith(user: value) as $Val);
    });
  }

  /// Create a copy of ListquestionsGetAllAllQuestionsEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ListquestionsGetAllAllQuestionsEmployeeEntityCopyWith<$Res>? get employee {
    if (_value.employee == null) {
      return null;
    }

    return $ListquestionsGetAllAllQuestionsEmployeeEntityCopyWith<$Res>(
        _value.employee!, (value) {
      return _then(_value.copyWith(employee: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ListquestionsGetAllAllQuestionsEntityImplCopyWith<$Res>
    implements $ListquestionsGetAllAllQuestionsEntityCopyWith<$Res> {
  factory _$$ListquestionsGetAllAllQuestionsEntityImplCopyWith(
          _$ListquestionsGetAllAllQuestionsEntityImpl value,
          $Res Function(_$ListquestionsGetAllAllQuestionsEntityImpl) then) =
      __$$ListquestionsGetAllAllQuestionsEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'GUID') String GUID,
      String subject,
      String proposal,
      String? comment,
      String createdAt,
      int status,
      String userGUID,
      String? employeeGUID,
      ListquestionsGetAllAllQuestionsUserEntity user,
      ListquestionsGetAllAllQuestionsEmployeeEntity? employee,
      List<String> files});

  @override
  $ListquestionsGetAllAllQuestionsUserEntityCopyWith<$Res> get user;
  @override
  $ListquestionsGetAllAllQuestionsEmployeeEntityCopyWith<$Res>? get employee;
}

/// @nodoc
class __$$ListquestionsGetAllAllQuestionsEntityImplCopyWithImpl<$Res>
    extends _$ListquestionsGetAllAllQuestionsEntityCopyWithImpl<$Res,
        _$ListquestionsGetAllAllQuestionsEntityImpl>
    implements _$$ListquestionsGetAllAllQuestionsEntityImplCopyWith<$Res> {
  __$$ListquestionsGetAllAllQuestionsEntityImplCopyWithImpl(
      _$ListquestionsGetAllAllQuestionsEntityImpl _value,
      $Res Function(_$ListquestionsGetAllAllQuestionsEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of ListquestionsGetAllAllQuestionsEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? GUID = null,
    Object? subject = null,
    Object? proposal = null,
    Object? comment = freezed,
    Object? createdAt = null,
    Object? status = null,
    Object? userGUID = null,
    Object? employeeGUID = freezed,
    Object? user = null,
    Object? employee = freezed,
    Object? files = null,
  }) {
    return _then(_$ListquestionsGetAllAllQuestionsEntityImpl(
      GUID: null == GUID
          ? _value.GUID
          : GUID // ignore: cast_nullable_to_non_nullable
              as String,
      subject: null == subject
          ? _value.subject
          : subject // ignore: cast_nullable_to_non_nullable
              as String,
      proposal: null == proposal
          ? _value.proposal
          : proposal // ignore: cast_nullable_to_non_nullable
              as String,
      comment: freezed == comment
          ? _value.comment
          : comment // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as int,
      userGUID: null == userGUID
          ? _value.userGUID
          : userGUID // ignore: cast_nullable_to_non_nullable
              as String,
      employeeGUID: freezed == employeeGUID
          ? _value.employeeGUID
          : employeeGUID // ignore: cast_nullable_to_non_nullable
              as String?,
      user: null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as ListquestionsGetAllAllQuestionsUserEntity,
      employee: freezed == employee
          ? _value.employee
          : employee // ignore: cast_nullable_to_non_nullable
              as ListquestionsGetAllAllQuestionsEmployeeEntity?,
      files: null == files
          ? _value.files
          : files // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ListquestionsGetAllAllQuestionsEntityImpl
    implements _ListquestionsGetAllAllQuestionsEntity {
  _$ListquestionsGetAllAllQuestionsEntityImpl(
      {@JsonKey(name: 'GUID') required this.GUID,
      required this.subject,
      required this.proposal,
      required this.comment,
      required this.createdAt,
      required this.status,
      required this.userGUID,
      required this.employeeGUID,
      required this.user,
      required this.employee,
      required this.files});

  factory _$ListquestionsGetAllAllQuestionsEntityImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$ListquestionsGetAllAllQuestionsEntityImplFromJson(json);

  @override
  @JsonKey(name: 'GUID')
  String GUID;
  @override
  String subject;
  @override
  String proposal;
  @override
  String? comment;
  @override
  String createdAt;
  @override
  int status;
  @override
  String userGUID;
  @override
  String? employeeGUID;
  @override
  ListquestionsGetAllAllQuestionsUserEntity user;
  @override
  ListquestionsGetAllAllQuestionsEmployeeEntity? employee;
  @override
  List<String> files;

  @override
  String toString() {
    return 'ListquestionsGetAllAllQuestionsEntity(GUID: $GUID, subject: $subject, proposal: $proposal, comment: $comment, createdAt: $createdAt, status: $status, userGUID: $userGUID, employeeGUID: $employeeGUID, user: $user, employee: $employee, files: $files)';
  }

  /// Create a copy of ListquestionsGetAllAllQuestionsEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ListquestionsGetAllAllQuestionsEntityImplCopyWith<
          _$ListquestionsGetAllAllQuestionsEntityImpl>
      get copyWith => __$$ListquestionsGetAllAllQuestionsEntityImplCopyWithImpl<
          _$ListquestionsGetAllAllQuestionsEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ListquestionsGetAllAllQuestionsEntityImplToJson(
      this,
    );
  }
}

abstract class _ListquestionsGetAllAllQuestionsEntity
    implements ListquestionsGetAllAllQuestionsEntity {
  factory _ListquestionsGetAllAllQuestionsEntity(
          {@JsonKey(name: 'GUID') required String GUID,
          required String subject,
          required String proposal,
          required String? comment,
          required String createdAt,
          required int status,
          required String userGUID,
          required String? employeeGUID,
          required ListquestionsGetAllAllQuestionsUserEntity user,
          required ListquestionsGetAllAllQuestionsEmployeeEntity? employee,
          required List<String> files}) =
      _$ListquestionsGetAllAllQuestionsEntityImpl;

  factory _ListquestionsGetAllAllQuestionsEntity.fromJson(
          Map<String, dynamic> json) =
      _$ListquestionsGetAllAllQuestionsEntityImpl.fromJson;

  @override
  @JsonKey(name: 'GUID')
  String get GUID;
  @JsonKey(name: 'GUID')
  set GUID(String value);
  @override
  String get subject;
  set subject(String value);
  @override
  String get proposal;
  set proposal(String value);
  @override
  String? get comment;
  set comment(String? value);
  @override
  String get createdAt;
  set createdAt(String value);
  @override
  int get status;
  set status(int value);
  @override
  String get userGUID;
  set userGUID(String value);
  @override
  String? get employeeGUID;
  set employeeGUID(String? value);
  @override
  ListquestionsGetAllAllQuestionsUserEntity get user;
  set user(ListquestionsGetAllAllQuestionsUserEntity value);
  @override
  ListquestionsGetAllAllQuestionsEmployeeEntity? get employee;
  set employee(ListquestionsGetAllAllQuestionsEmployeeEntity? value);
  @override
  List<String> get files;
  set files(List<String> value);

  /// Create a copy of ListquestionsGetAllAllQuestionsEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ListquestionsGetAllAllQuestionsEntityImplCopyWith<
          _$ListquestionsGetAllAllQuestionsEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}

ListquestionsGetAllAllQuestionsUserEntity
    _$ListquestionsGetAllAllQuestionsUserEntityFromJson(
        Map<String, dynamic> json) {
  return _ListquestionsGetAllAllQuestionsUserEntity.fromJson(json);
}

/// @nodoc
mixin _$ListquestionsGetAllAllQuestionsUserEntity {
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

  /// Serializes this ListquestionsGetAllAllQuestionsUserEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ListquestionsGetAllAllQuestionsUserEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ListquestionsGetAllAllQuestionsUserEntityCopyWith<
          ListquestionsGetAllAllQuestionsUserEntity>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ListquestionsGetAllAllQuestionsUserEntityCopyWith<$Res> {
  factory $ListquestionsGetAllAllQuestionsUserEntityCopyWith(
          ListquestionsGetAllAllQuestionsUserEntity value,
          $Res Function(ListquestionsGetAllAllQuestionsUserEntity) then) =
      _$ListquestionsGetAllAllQuestionsUserEntityCopyWithImpl<$Res,
          ListquestionsGetAllAllQuestionsUserEntity>;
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
class _$ListquestionsGetAllAllQuestionsUserEntityCopyWithImpl<$Res,
        $Val extends ListquestionsGetAllAllQuestionsUserEntity>
    implements $ListquestionsGetAllAllQuestionsUserEntityCopyWith<$Res> {
  _$ListquestionsGetAllAllQuestionsUserEntityCopyWithImpl(
      this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ListquestionsGetAllAllQuestionsUserEntity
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
abstract class _$$ListquestionsGetAllAllQuestionsUserEntityImplCopyWith<$Res>
    implements $ListquestionsGetAllAllQuestionsUserEntityCopyWith<$Res> {
  factory _$$ListquestionsGetAllAllQuestionsUserEntityImplCopyWith(
          _$ListquestionsGetAllAllQuestionsUserEntityImpl value,
          $Res Function(_$ListquestionsGetAllAllQuestionsUserEntityImpl) then) =
      __$$ListquestionsGetAllAllQuestionsUserEntityImplCopyWithImpl<$Res>;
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
class __$$ListquestionsGetAllAllQuestionsUserEntityImplCopyWithImpl<$Res>
    extends _$ListquestionsGetAllAllQuestionsUserEntityCopyWithImpl<$Res,
        _$ListquestionsGetAllAllQuestionsUserEntityImpl>
    implements _$$ListquestionsGetAllAllQuestionsUserEntityImplCopyWith<$Res> {
  __$$ListquestionsGetAllAllQuestionsUserEntityImplCopyWithImpl(
      _$ListquestionsGetAllAllQuestionsUserEntityImpl _value,
      $Res Function(_$ListquestionsGetAllAllQuestionsUserEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of ListquestionsGetAllAllQuestionsUserEntity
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
    return _then(_$ListquestionsGetAllAllQuestionsUserEntityImpl(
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
class _$ListquestionsGetAllAllQuestionsUserEntityImpl
    implements _ListquestionsGetAllAllQuestionsUserEntity {
  _$ListquestionsGetAllAllQuestionsUserEntityImpl(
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

  factory _$ListquestionsGetAllAllQuestionsUserEntityImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$ListquestionsGetAllAllQuestionsUserEntityImplFromJson(json);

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
    return 'ListquestionsGetAllAllQuestionsUserEntity(GUID: $GUID, createdAt: $createdAt, updatedAt: $updatedAt, userName: $userName, fullName: $fullName, snils: $snils, roleId: $roleId, shiftId: $shiftId, divisionId: $divisionId, mainOrgId: $mainOrgId, positionId: $positionId)';
  }

  /// Create a copy of ListquestionsGetAllAllQuestionsUserEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ListquestionsGetAllAllQuestionsUserEntityImplCopyWith<
          _$ListquestionsGetAllAllQuestionsUserEntityImpl>
      get copyWith =>
          __$$ListquestionsGetAllAllQuestionsUserEntityImplCopyWithImpl<
                  _$ListquestionsGetAllAllQuestionsUserEntityImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ListquestionsGetAllAllQuestionsUserEntityImplToJson(
      this,
    );
  }
}

abstract class _ListquestionsGetAllAllQuestionsUserEntity
    implements ListquestionsGetAllAllQuestionsUserEntity {
  factory _ListquestionsGetAllAllQuestionsUserEntity(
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
      _$ListquestionsGetAllAllQuestionsUserEntityImpl;

  factory _ListquestionsGetAllAllQuestionsUserEntity.fromJson(
          Map<String, dynamic> json) =
      _$ListquestionsGetAllAllQuestionsUserEntityImpl.fromJson;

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

  /// Create a copy of ListquestionsGetAllAllQuestionsUserEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ListquestionsGetAllAllQuestionsUserEntityImplCopyWith<
          _$ListquestionsGetAllAllQuestionsUserEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}

ListquestionsGetAllAllQuestionsEmployeeEntity
    _$ListquestionsGetAllAllQuestionsEmployeeEntityFromJson(
        Map<String, dynamic> json) {
  return _ListquestionsGetAllAllQuestionsEmployeeEntity.fromJson(json);
}

/// @nodoc
mixin _$ListquestionsGetAllAllQuestionsEmployeeEntity {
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

  /// Serializes this ListquestionsGetAllAllQuestionsEmployeeEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ListquestionsGetAllAllQuestionsEmployeeEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ListquestionsGetAllAllQuestionsEmployeeEntityCopyWith<
          ListquestionsGetAllAllQuestionsEmployeeEntity>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ListquestionsGetAllAllQuestionsEmployeeEntityCopyWith<$Res> {
  factory $ListquestionsGetAllAllQuestionsEmployeeEntityCopyWith(
          ListquestionsGetAllAllQuestionsEmployeeEntity value,
          $Res Function(ListquestionsGetAllAllQuestionsEmployeeEntity) then) =
      _$ListquestionsGetAllAllQuestionsEmployeeEntityCopyWithImpl<$Res,
          ListquestionsGetAllAllQuestionsEmployeeEntity>;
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
class _$ListquestionsGetAllAllQuestionsEmployeeEntityCopyWithImpl<$Res,
        $Val extends ListquestionsGetAllAllQuestionsEmployeeEntity>
    implements $ListquestionsGetAllAllQuestionsEmployeeEntityCopyWith<$Res> {
  _$ListquestionsGetAllAllQuestionsEmployeeEntityCopyWithImpl(
      this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ListquestionsGetAllAllQuestionsEmployeeEntity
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
abstract class _$$ListquestionsGetAllAllQuestionsEmployeeEntityImplCopyWith<
        $Res>
    implements $ListquestionsGetAllAllQuestionsEmployeeEntityCopyWith<$Res> {
  factory _$$ListquestionsGetAllAllQuestionsEmployeeEntityImplCopyWith(
          _$ListquestionsGetAllAllQuestionsEmployeeEntityImpl value,
          $Res Function(_$ListquestionsGetAllAllQuestionsEmployeeEntityImpl)
              then) =
      __$$ListquestionsGetAllAllQuestionsEmployeeEntityImplCopyWithImpl<$Res>;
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
class __$$ListquestionsGetAllAllQuestionsEmployeeEntityImplCopyWithImpl<$Res>
    extends _$ListquestionsGetAllAllQuestionsEmployeeEntityCopyWithImpl<$Res,
        _$ListquestionsGetAllAllQuestionsEmployeeEntityImpl>
    implements
        _$$ListquestionsGetAllAllQuestionsEmployeeEntityImplCopyWith<$Res> {
  __$$ListquestionsGetAllAllQuestionsEmployeeEntityImplCopyWithImpl(
      _$ListquestionsGetAllAllQuestionsEmployeeEntityImpl _value,
      $Res Function(_$ListquestionsGetAllAllQuestionsEmployeeEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of ListquestionsGetAllAllQuestionsEmployeeEntity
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
    return _then(_$ListquestionsGetAllAllQuestionsEmployeeEntityImpl(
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
class _$ListquestionsGetAllAllQuestionsEmployeeEntityImpl
    implements _ListquestionsGetAllAllQuestionsEmployeeEntity {
  _$ListquestionsGetAllAllQuestionsEmployeeEntityImpl(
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

  factory _$ListquestionsGetAllAllQuestionsEmployeeEntityImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$ListquestionsGetAllAllQuestionsEmployeeEntityImplFromJson(json);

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
    return 'ListquestionsGetAllAllQuestionsEmployeeEntity(GUID: $GUID, createdAt: $createdAt, updatedAt: $updatedAt, userName: $userName, fullName: $fullName, snils: $snils, roleId: $roleId, shiftId: $shiftId, divisionId: $divisionId, mainOrgId: $mainOrgId, positionId: $positionId)';
  }

  /// Create a copy of ListquestionsGetAllAllQuestionsEmployeeEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ListquestionsGetAllAllQuestionsEmployeeEntityImplCopyWith<
          _$ListquestionsGetAllAllQuestionsEmployeeEntityImpl>
      get copyWith =>
          __$$ListquestionsGetAllAllQuestionsEmployeeEntityImplCopyWithImpl<
                  _$ListquestionsGetAllAllQuestionsEmployeeEntityImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ListquestionsGetAllAllQuestionsEmployeeEntityImplToJson(
      this,
    );
  }
}

abstract class _ListquestionsGetAllAllQuestionsEmployeeEntity
    implements ListquestionsGetAllAllQuestionsEmployeeEntity {
  factory _ListquestionsGetAllAllQuestionsEmployeeEntity(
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
      _$ListquestionsGetAllAllQuestionsEmployeeEntityImpl;

  factory _ListquestionsGetAllAllQuestionsEmployeeEntity.fromJson(
          Map<String, dynamic> json) =
      _$ListquestionsGetAllAllQuestionsEmployeeEntityImpl.fromJson;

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

  /// Create a copy of ListquestionsGetAllAllQuestionsEmployeeEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ListquestionsGetAllAllQuestionsEmployeeEntityImplCopyWith<
          _$ListquestionsGetAllAllQuestionsEmployeeEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}

ListquestionsGetAllAllUserEntity _$ListquestionsGetAllAllUserEntityFromJson(
    Map<String, dynamic> json) {
  return _ListquestionsGetAllAllUserEntity.fromJson(json);
}

/// @nodoc
mixin _$ListquestionsGetAllAllUserEntity {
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
  ListquestionsGetAllAllUserDivisionEntity get division =>
      throw _privateConstructorUsedError;
  set division(ListquestionsGetAllAllUserDivisionEntity value) =>
      throw _privateConstructorUsedError;
  ListquestionsGetAllAllUserShiftEntity get shift =>
      throw _privateConstructorUsedError;
  set shift(ListquestionsGetAllAllUserShiftEntity value) =>
      throw _privateConstructorUsedError;

  /// Serializes this ListquestionsGetAllAllUserEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ListquestionsGetAllAllUserEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ListquestionsGetAllAllUserEntityCopyWith<ListquestionsGetAllAllUserEntity>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ListquestionsGetAllAllUserEntityCopyWith<$Res> {
  factory $ListquestionsGetAllAllUserEntityCopyWith(
          ListquestionsGetAllAllUserEntity value,
          $Res Function(ListquestionsGetAllAllUserEntity) then) =
      _$ListquestionsGetAllAllUserEntityCopyWithImpl<$Res,
          ListquestionsGetAllAllUserEntity>;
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
      int positionId,
      ListquestionsGetAllAllUserDivisionEntity division,
      ListquestionsGetAllAllUserShiftEntity shift});

  $ListquestionsGetAllAllUserDivisionEntityCopyWith<$Res> get division;
  $ListquestionsGetAllAllUserShiftEntityCopyWith<$Res> get shift;
}

/// @nodoc
class _$ListquestionsGetAllAllUserEntityCopyWithImpl<$Res,
        $Val extends ListquestionsGetAllAllUserEntity>
    implements $ListquestionsGetAllAllUserEntityCopyWith<$Res> {
  _$ListquestionsGetAllAllUserEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ListquestionsGetAllAllUserEntity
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
    Object? division = null,
    Object? shift = null,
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
      division: null == division
          ? _value.division
          : division // ignore: cast_nullable_to_non_nullable
              as ListquestionsGetAllAllUserDivisionEntity,
      shift: null == shift
          ? _value.shift
          : shift // ignore: cast_nullable_to_non_nullable
              as ListquestionsGetAllAllUserShiftEntity,
    ) as $Val);
  }

  /// Create a copy of ListquestionsGetAllAllUserEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ListquestionsGetAllAllUserDivisionEntityCopyWith<$Res> get division {
    return $ListquestionsGetAllAllUserDivisionEntityCopyWith<$Res>(
        _value.division, (value) {
      return _then(_value.copyWith(division: value) as $Val);
    });
  }

  /// Create a copy of ListquestionsGetAllAllUserEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ListquestionsGetAllAllUserShiftEntityCopyWith<$Res> get shift {
    return $ListquestionsGetAllAllUserShiftEntityCopyWith<$Res>(_value.shift,
        (value) {
      return _then(_value.copyWith(shift: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ListquestionsGetAllAllUserEntityImplCopyWith<$Res>
    implements $ListquestionsGetAllAllUserEntityCopyWith<$Res> {
  factory _$$ListquestionsGetAllAllUserEntityImplCopyWith(
          _$ListquestionsGetAllAllUserEntityImpl value,
          $Res Function(_$ListquestionsGetAllAllUserEntityImpl) then) =
      __$$ListquestionsGetAllAllUserEntityImplCopyWithImpl<$Res>;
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
      int positionId,
      ListquestionsGetAllAllUserDivisionEntity division,
      ListquestionsGetAllAllUserShiftEntity shift});

  @override
  $ListquestionsGetAllAllUserDivisionEntityCopyWith<$Res> get division;
  @override
  $ListquestionsGetAllAllUserShiftEntityCopyWith<$Res> get shift;
}

/// @nodoc
class __$$ListquestionsGetAllAllUserEntityImplCopyWithImpl<$Res>
    extends _$ListquestionsGetAllAllUserEntityCopyWithImpl<$Res,
        _$ListquestionsGetAllAllUserEntityImpl>
    implements _$$ListquestionsGetAllAllUserEntityImplCopyWith<$Res> {
  __$$ListquestionsGetAllAllUserEntityImplCopyWithImpl(
      _$ListquestionsGetAllAllUserEntityImpl _value,
      $Res Function(_$ListquestionsGetAllAllUserEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of ListquestionsGetAllAllUserEntity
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
    Object? division = null,
    Object? shift = null,
  }) {
    return _then(_$ListquestionsGetAllAllUserEntityImpl(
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
      division: null == division
          ? _value.division
          : division // ignore: cast_nullable_to_non_nullable
              as ListquestionsGetAllAllUserDivisionEntity,
      shift: null == shift
          ? _value.shift
          : shift // ignore: cast_nullable_to_non_nullable
              as ListquestionsGetAllAllUserShiftEntity,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ListquestionsGetAllAllUserEntityImpl
    implements _ListquestionsGetAllAllUserEntity {
  _$ListquestionsGetAllAllUserEntityImpl(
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
      required this.positionId,
      required this.division,
      required this.shift});

  factory _$ListquestionsGetAllAllUserEntityImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$ListquestionsGetAllAllUserEntityImplFromJson(json);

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
  ListquestionsGetAllAllUserDivisionEntity division;
  @override
  ListquestionsGetAllAllUserShiftEntity shift;

  @override
  String toString() {
    return 'ListquestionsGetAllAllUserEntity(GUID: $GUID, createdAt: $createdAt, updatedAt: $updatedAt, userName: $userName, fullName: $fullName, snils: $snils, roleId: $roleId, shiftId: $shiftId, divisionId: $divisionId, mainOrgId: $mainOrgId, positionId: $positionId, division: $division, shift: $shift)';
  }

  /// Create a copy of ListquestionsGetAllAllUserEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ListquestionsGetAllAllUserEntityImplCopyWith<
          _$ListquestionsGetAllAllUserEntityImpl>
      get copyWith => __$$ListquestionsGetAllAllUserEntityImplCopyWithImpl<
          _$ListquestionsGetAllAllUserEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ListquestionsGetAllAllUserEntityImplToJson(
      this,
    );
  }
}

abstract class _ListquestionsGetAllAllUserEntity
    implements ListquestionsGetAllAllUserEntity {
  factory _ListquestionsGetAllAllUserEntity(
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
          required int positionId,
          required ListquestionsGetAllAllUserDivisionEntity division,
          required ListquestionsGetAllAllUserShiftEntity shift}) =
      _$ListquestionsGetAllAllUserEntityImpl;

  factory _ListquestionsGetAllAllUserEntity.fromJson(
          Map<String, dynamic> json) =
      _$ListquestionsGetAllAllUserEntityImpl.fromJson;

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
  @override
  ListquestionsGetAllAllUserDivisionEntity get division;
  set division(ListquestionsGetAllAllUserDivisionEntity value);
  @override
  ListquestionsGetAllAllUserShiftEntity get shift;
  set shift(ListquestionsGetAllAllUserShiftEntity value);

  /// Create a copy of ListquestionsGetAllAllUserEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ListquestionsGetAllAllUserEntityImplCopyWith<
          _$ListquestionsGetAllAllUserEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}

ListquestionsGetAllAllUserDivisionEntity
    _$ListquestionsGetAllAllUserDivisionEntityFromJson(
        Map<String, dynamic> json) {
  return _ListquestionsGetAllAllUserDivisionEntity.fromJson(json);
}

/// @nodoc
mixin _$ListquestionsGetAllAllUserDivisionEntity {
  int get id => throw _privateConstructorUsedError;
  set id(int value) => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  set name(String value) => throw _privateConstructorUsedError;
  int get level => throw _privateConstructorUsedError;
  set level(int value) => throw _privateConstructorUsedError;

  /// Serializes this ListquestionsGetAllAllUserDivisionEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ListquestionsGetAllAllUserDivisionEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ListquestionsGetAllAllUserDivisionEntityCopyWith<
          ListquestionsGetAllAllUserDivisionEntity>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ListquestionsGetAllAllUserDivisionEntityCopyWith<$Res> {
  factory $ListquestionsGetAllAllUserDivisionEntityCopyWith(
          ListquestionsGetAllAllUserDivisionEntity value,
          $Res Function(ListquestionsGetAllAllUserDivisionEntity) then) =
      _$ListquestionsGetAllAllUserDivisionEntityCopyWithImpl<$Res,
          ListquestionsGetAllAllUserDivisionEntity>;
  @useResult
  $Res call({int id, String name, int level});
}

/// @nodoc
class _$ListquestionsGetAllAllUserDivisionEntityCopyWithImpl<$Res,
        $Val extends ListquestionsGetAllAllUserDivisionEntity>
    implements $ListquestionsGetAllAllUserDivisionEntityCopyWith<$Res> {
  _$ListquestionsGetAllAllUserDivisionEntityCopyWithImpl(
      this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ListquestionsGetAllAllUserDivisionEntity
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
abstract class _$$ListquestionsGetAllAllUserDivisionEntityImplCopyWith<$Res>
    implements $ListquestionsGetAllAllUserDivisionEntityCopyWith<$Res> {
  factory _$$ListquestionsGetAllAllUserDivisionEntityImplCopyWith(
          _$ListquestionsGetAllAllUserDivisionEntityImpl value,
          $Res Function(_$ListquestionsGetAllAllUserDivisionEntityImpl) then) =
      __$$ListquestionsGetAllAllUserDivisionEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String name, int level});
}

/// @nodoc
class __$$ListquestionsGetAllAllUserDivisionEntityImplCopyWithImpl<$Res>
    extends _$ListquestionsGetAllAllUserDivisionEntityCopyWithImpl<$Res,
        _$ListquestionsGetAllAllUserDivisionEntityImpl>
    implements _$$ListquestionsGetAllAllUserDivisionEntityImplCopyWith<$Res> {
  __$$ListquestionsGetAllAllUserDivisionEntityImplCopyWithImpl(
      _$ListquestionsGetAllAllUserDivisionEntityImpl _value,
      $Res Function(_$ListquestionsGetAllAllUserDivisionEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of ListquestionsGetAllAllUserDivisionEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? level = null,
  }) {
    return _then(_$ListquestionsGetAllAllUserDivisionEntityImpl(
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
class _$ListquestionsGetAllAllUserDivisionEntityImpl
    implements _ListquestionsGetAllAllUserDivisionEntity {
  _$ListquestionsGetAllAllUserDivisionEntityImpl(
      {required this.id, required this.name, required this.level});

  factory _$ListquestionsGetAllAllUserDivisionEntityImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$ListquestionsGetAllAllUserDivisionEntityImplFromJson(json);

  @override
  int id;
  @override
  String name;
  @override
  int level;

  @override
  String toString() {
    return 'ListquestionsGetAllAllUserDivisionEntity(id: $id, name: $name, level: $level)';
  }

  /// Create a copy of ListquestionsGetAllAllUserDivisionEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ListquestionsGetAllAllUserDivisionEntityImplCopyWith<
          _$ListquestionsGetAllAllUserDivisionEntityImpl>
      get copyWith =>
          __$$ListquestionsGetAllAllUserDivisionEntityImplCopyWithImpl<
              _$ListquestionsGetAllAllUserDivisionEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ListquestionsGetAllAllUserDivisionEntityImplToJson(
      this,
    );
  }
}

abstract class _ListquestionsGetAllAllUserDivisionEntity
    implements ListquestionsGetAllAllUserDivisionEntity {
  factory _ListquestionsGetAllAllUserDivisionEntity(
      {required int id,
      required String name,
      required int level}) = _$ListquestionsGetAllAllUserDivisionEntityImpl;

  factory _ListquestionsGetAllAllUserDivisionEntity.fromJson(
          Map<String, dynamic> json) =
      _$ListquestionsGetAllAllUserDivisionEntityImpl.fromJson;

  @override
  int get id;
  set id(int value);
  @override
  String get name;
  set name(String value);
  @override
  int get level;
  set level(int value);

  /// Create a copy of ListquestionsGetAllAllUserDivisionEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ListquestionsGetAllAllUserDivisionEntityImplCopyWith<
          _$ListquestionsGetAllAllUserDivisionEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}

ListquestionsGetAllAllUserShiftEntity
    _$ListquestionsGetAllAllUserShiftEntityFromJson(Map<String, dynamic> json) {
  return _ListquestionsGetAllAllUserShiftEntity.fromJson(json);
}

/// @nodoc
mixin _$ListquestionsGetAllAllUserShiftEntity {
  int get id => throw _privateConstructorUsedError;
  set id(int value) => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  set name(String value) => throw _privateConstructorUsedError;

  /// Serializes this ListquestionsGetAllAllUserShiftEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ListquestionsGetAllAllUserShiftEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ListquestionsGetAllAllUserShiftEntityCopyWith<
          ListquestionsGetAllAllUserShiftEntity>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ListquestionsGetAllAllUserShiftEntityCopyWith<$Res> {
  factory $ListquestionsGetAllAllUserShiftEntityCopyWith(
          ListquestionsGetAllAllUserShiftEntity value,
          $Res Function(ListquestionsGetAllAllUserShiftEntity) then) =
      _$ListquestionsGetAllAllUserShiftEntityCopyWithImpl<$Res,
          ListquestionsGetAllAllUserShiftEntity>;
  @useResult
  $Res call({int id, String name});
}

/// @nodoc
class _$ListquestionsGetAllAllUserShiftEntityCopyWithImpl<$Res,
        $Val extends ListquestionsGetAllAllUserShiftEntity>
    implements $ListquestionsGetAllAllUserShiftEntityCopyWith<$Res> {
  _$ListquestionsGetAllAllUserShiftEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ListquestionsGetAllAllUserShiftEntity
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
abstract class _$$ListquestionsGetAllAllUserShiftEntityImplCopyWith<$Res>
    implements $ListquestionsGetAllAllUserShiftEntityCopyWith<$Res> {
  factory _$$ListquestionsGetAllAllUserShiftEntityImplCopyWith(
          _$ListquestionsGetAllAllUserShiftEntityImpl value,
          $Res Function(_$ListquestionsGetAllAllUserShiftEntityImpl) then) =
      __$$ListquestionsGetAllAllUserShiftEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String name});
}

/// @nodoc
class __$$ListquestionsGetAllAllUserShiftEntityImplCopyWithImpl<$Res>
    extends _$ListquestionsGetAllAllUserShiftEntityCopyWithImpl<$Res,
        _$ListquestionsGetAllAllUserShiftEntityImpl>
    implements _$$ListquestionsGetAllAllUserShiftEntityImplCopyWith<$Res> {
  __$$ListquestionsGetAllAllUserShiftEntityImplCopyWithImpl(
      _$ListquestionsGetAllAllUserShiftEntityImpl _value,
      $Res Function(_$ListquestionsGetAllAllUserShiftEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of ListquestionsGetAllAllUserShiftEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
  }) {
    return _then(_$ListquestionsGetAllAllUserShiftEntityImpl(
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
class _$ListquestionsGetAllAllUserShiftEntityImpl
    implements _ListquestionsGetAllAllUserShiftEntity {
  _$ListquestionsGetAllAllUserShiftEntityImpl(
      {required this.id, required this.name});

  factory _$ListquestionsGetAllAllUserShiftEntityImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$ListquestionsGetAllAllUserShiftEntityImplFromJson(json);

  @override
  int id;
  @override
  String name;

  @override
  String toString() {
    return 'ListquestionsGetAllAllUserShiftEntity(id: $id, name: $name)';
  }

  /// Create a copy of ListquestionsGetAllAllUserShiftEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ListquestionsGetAllAllUserShiftEntityImplCopyWith<
          _$ListquestionsGetAllAllUserShiftEntityImpl>
      get copyWith => __$$ListquestionsGetAllAllUserShiftEntityImplCopyWithImpl<
          _$ListquestionsGetAllAllUserShiftEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ListquestionsGetAllAllUserShiftEntityImplToJson(
      this,
    );
  }
}

abstract class _ListquestionsGetAllAllUserShiftEntity
    implements ListquestionsGetAllAllUserShiftEntity {
  factory _ListquestionsGetAllAllUserShiftEntity(
      {required int id,
      required String name}) = _$ListquestionsGetAllAllUserShiftEntityImpl;

  factory _ListquestionsGetAllAllUserShiftEntity.fromJson(
          Map<String, dynamic> json) =
      _$ListquestionsGetAllAllUserShiftEntityImpl.fromJson;

  @override
  int get id;
  set id(int value);
  @override
  String get name;
  set name(String value);

  /// Create a copy of ListquestionsGetAllAllUserShiftEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ListquestionsGetAllAllUserShiftEntityImplCopyWith<
          _$ListquestionsGetAllAllUserShiftEntityImpl>
      get copyWith => throw _privateConstructorUsedError;
}
