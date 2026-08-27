import 'package:freezed_annotation/freezed_annotation.dart';

part 'audit_get_audits_and_passed_entity.freezed.dart';
part 'audit_get_audits_and_passed_entity.g.dart';

@unfreezed
class AuditGetAuditsAndPassedEntity with _$AuditGetAuditsAndPassedEntity {
  factory AuditGetAuditsAndPassedEntity({
    required List<AuditGetAuditsAndPassedAllAuditEntity>? allAudit,
    required List<AuditGetAuditsAndPassedAllDivisionEntity>? allDivision,
    required List<AuditGetAuditsAndPassedEmployeeEntity>? employee,
    required List<AuditGetAuditsAndPassedPassedAuditEntity>? passedAudit,
  }) = _AuditGetAuditsAndPassedEntity;

  factory AuditGetAuditsAndPassedEntity.fromJson(Map<String, dynamic> json) =>
      _$AuditGetAuditsAndPassedEntityFromJson(json);
}

@unfreezed
class AuditGetAuditsAndPassedAllAuditEntity
    with _$AuditGetAuditsAndPassedAllAuditEntity {
  factory AuditGetAuditsAndPassedAllAuditEntity({
    required String testName,
    required int testLevel,
    required String testGUID,
  }) = _AuditGetAuditsAndPassedAllAuditEntity;

  factory AuditGetAuditsAndPassedAllAuditEntity.fromJson(
          Map<String, dynamic> json) =>
      _$AuditGetAuditsAndPassedAllAuditEntityFromJson(json);
}

@unfreezed
class AuditGetAuditsAndPassedAllDivisionEntity
    with _$AuditGetAuditsAndPassedAllDivisionEntity {
  factory AuditGetAuditsAndPassedAllDivisionEntity({
    required int id,
    required String name,
    required int level,
  }) = _AuditGetAuditsAndPassedAllDivisionEntity;

  factory AuditGetAuditsAndPassedAllDivisionEntity.fromJson(
          Map<String, dynamic> json) =>
      _$AuditGetAuditsAndPassedAllDivisionEntityFromJson(json);
}

@unfreezed
class AuditGetAuditsAndPassedEmployeeEntity
    with _$AuditGetAuditsAndPassedEmployeeEntity {
  factory AuditGetAuditsAndPassedEmployeeEntity({
    @JsonKey(name: 'GUID') required String GUID,
    required String fullName,
  }) = _AuditGetAuditsAndPassedEmployeeEntity;

  factory AuditGetAuditsAndPassedEmployeeEntity.fromJson(
          Map<String, dynamic> json) =>
      _$AuditGetAuditsAndPassedEmployeeEntityFromJson(json);
}

@unfreezed
class AuditGetAuditsAndPassedPassedAuditEntity
    with _$AuditGetAuditsAndPassedPassedAuditEntity {
  factory AuditGetAuditsAndPassedPassedAuditEntity({
    required int id,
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
    required List<AuditGetAuditsAndPassedPassedAuditResultDetailsEntity>
        resultDetails,
    required String userName,
    required dynamic employeeName,
    required int testLevel,
    required String testName,
  }) = _AuditGetAuditsAndPassedPassedAuditEntity;

  factory AuditGetAuditsAndPassedPassedAuditEntity.fromJson(
          Map<String, dynamic> json) =>
      _$AuditGetAuditsAndPassedPassedAuditEntityFromJson(json);
}

@unfreezed
class AuditGetAuditsAndPassedPassedAuditResultDetailsEntity
    with _$AuditGetAuditsAndPassedPassedAuditResultDetailsEntity {
  factory AuditGetAuditsAndPassedPassedAuditResultDetailsEntity({
    required int id,
    required int value,
    required String comment,
    required int userTestId,
    required int questionId,
    required AuditGetAuditsAndPassedPassedAuditResultDetailsQuestionEntity
        question,
  }) = _AuditGetAuditsAndPassedPassedAuditResultDetailsEntity;

  factory AuditGetAuditsAndPassedPassedAuditResultDetailsEntity.fromJson(
          Map<String, dynamic> json) =>
      _$AuditGetAuditsAndPassedPassedAuditResultDetailsEntityFromJson(json);
}

@unfreezed
class AuditGetAuditsAndPassedPassedAuditResultDetailsQuestionEntity
    with _$AuditGetAuditsAndPassedPassedAuditResultDetailsQuestionEntity {
  factory AuditGetAuditsAndPassedPassedAuditResultDetailsQuestionEntity({
    required int id,
    required String value,
    required int type,
    required int level,
  }) = _AuditGetAuditsAndPassedPassedAuditResultDetailsQuestionEntity;

  factory AuditGetAuditsAndPassedPassedAuditResultDetailsQuestionEntity.fromJson(
          Map<String, dynamic> json) =>
      _$AuditGetAuditsAndPassedPassedAuditResultDetailsQuestionEntityFromJson(
          json);
}
