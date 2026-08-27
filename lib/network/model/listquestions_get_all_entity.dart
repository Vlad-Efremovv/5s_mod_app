import 'package:freezed_annotation/freezed_annotation.dart';

part 'listquestions_get_all_entity.freezed.dart';
part 'listquestions_get_all_entity.g.dart';

@unfreezed
class ListquestionsGetAllEntity with _$ListquestionsGetAllEntity {
  factory ListquestionsGetAllEntity({
    required List<ListquestionsGetAllAllQuestionsEntity>? allQuestions,
    required List<ListquestionsGetAllAllUserEntity>? allUser,
  }) = _ListquestionsGetAllEntity;

  factory ListquestionsGetAllEntity.fromJson(Map<String, dynamic> json) =>
      _$ListquestionsGetAllEntityFromJson(json);
}

@unfreezed
class ListquestionsGetAllAllQuestionsEntity
    with _$ListquestionsGetAllAllQuestionsEntity {
  factory ListquestionsGetAllAllQuestionsEntity({
    @JsonKey(name: 'GUID') required String GUID,
    required String subject,
    required String proposal,
    required String? comment,
    required String createdAt,
    required int status,
    required String userGUID,
    required String? employeeGUID,
    required ListquestionsGetAllAllQuestionsUserEntity user,
    required ListquestionsGetAllAllQuestionsEmployeeEntity? employee,
    required List<String> files,
  }) = _ListquestionsGetAllAllQuestionsEntity;

  factory ListquestionsGetAllAllQuestionsEntity.fromJson(
          Map<String, dynamic> json) =>
      _$ListquestionsGetAllAllQuestionsEntityFromJson(json);
}

@unfreezed
class ListquestionsGetAllAllQuestionsUserEntity
    with _$ListquestionsGetAllAllQuestionsUserEntity {
  factory ListquestionsGetAllAllQuestionsUserEntity({
    @JsonKey(name: 'GUID') required String GUID,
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
  }) = _ListquestionsGetAllAllQuestionsUserEntity;

  factory ListquestionsGetAllAllQuestionsUserEntity.fromJson(
          Map<String, dynamic> json) =>
      _$ListquestionsGetAllAllQuestionsUserEntityFromJson(json);
}

@unfreezed
class ListquestionsGetAllAllQuestionsEmployeeEntity
    with _$ListquestionsGetAllAllQuestionsEmployeeEntity {
  factory ListquestionsGetAllAllQuestionsEmployeeEntity({
    @JsonKey(name: 'GUID') required String GUID,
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
  }) = _ListquestionsGetAllAllQuestionsEmployeeEntity;

  factory ListquestionsGetAllAllQuestionsEmployeeEntity.fromJson(
          Map<String, dynamic> json) =>
      _$ListquestionsGetAllAllQuestionsEmployeeEntityFromJson(json);
}

@unfreezed
class ListquestionsGetAllAllUserEntity with _$ListquestionsGetAllAllUserEntity {
  factory ListquestionsGetAllAllUserEntity({
    @JsonKey(name: 'GUID') required String GUID,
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
    required ListquestionsGetAllAllUserShiftEntity shift,
  }) = _ListquestionsGetAllAllUserEntity;

  factory ListquestionsGetAllAllUserEntity.fromJson(
          Map<String, dynamic> json) =>
      _$ListquestionsGetAllAllUserEntityFromJson(json);
}

@unfreezed
class ListquestionsGetAllAllUserDivisionEntity
    with _$ListquestionsGetAllAllUserDivisionEntity {
  factory ListquestionsGetAllAllUserDivisionEntity({
    required int id,
    required String name,
    required int level,
  }) = _ListquestionsGetAllAllUserDivisionEntity;

  factory ListquestionsGetAllAllUserDivisionEntity.fromJson(
          Map<String, dynamic> json) =>
      _$ListquestionsGetAllAllUserDivisionEntityFromJson(json);
}

@unfreezed
class ListquestionsGetAllAllUserShiftEntity
    with _$ListquestionsGetAllAllUserShiftEntity {
  factory ListquestionsGetAllAllUserShiftEntity({
    required int id,
    required String name,
  }) = _ListquestionsGetAllAllUserShiftEntity;

  factory ListquestionsGetAllAllUserShiftEntity.fromJson(
          Map<String, dynamic> json) =>
      _$ListquestionsGetAllAllUserShiftEntityFromJson(json);
}
