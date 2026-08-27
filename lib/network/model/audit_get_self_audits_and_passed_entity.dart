import 'package:freezed_annotation/freezed_annotation.dart';

part 'audit_get_self_audits_and_passed_entity.freezed.dart';
part 'audit_get_self_audits_and_passed_entity.g.dart';

@unfreezed
class AuditGetSelfAuditsAndPassedEntity
    with _$AuditGetSelfAuditsAndPassedEntity {
  factory AuditGetSelfAuditsAndPassedEntity({
    required List<AuditGetSelfAuditsAndPassedMasterSelfAuditEntity>?
        masterSelfAudit,
    required List<AuditGetSelfAuditsAndPassedAssignedSelfAuditEntity>?
        assignedSelfAudit,
    required List<AuditGetSelfAuditsAndPassedPassedSelfAuditEntity>?
        passedSelfAudit,
    required List<AuditGetSelfAuditsAndPassedAllSelfAuditEntity>? allSelfAudit,
    required List<AuditGetSelfAuditsAndPassedEmployeeEntity>? employee,
    required List<AuditGetSelfAuditsAndPassedEmployeeAssignEntity>?
        employeeAssign,
    required List<AuditGetSelfAuditsAndPassedEmployeeDoneEntity>? employeeDone,
  }) = _AuditGetSelfAuditsAndPassedEntity;

  factory AuditGetSelfAuditsAndPassedEntity.fromJson(
          Map<String, dynamic> json) =>
      _$AuditGetSelfAuditsAndPassedEntityFromJson(json);
}

@unfreezed
class AuditGetSelfAuditsAndPassedMasterSelfAuditEntity
    with _$AuditGetSelfAuditsAndPassedMasterSelfAuditEntity {
  factory AuditGetSelfAuditsAndPassedMasterSelfAuditEntity({
    required int id,
    required String createdAt,
    required String? openAt,
    required int resultValue,
    required bool passed,
    required bool audit,
    required int divisionId,
    required String userGUID,
    required String employeeGUID,
    required String testGUID,
    required List<dynamic> resultDetails,
    required String userName,
    required int testLevel,
    required String testName,
  }) = _AuditGetSelfAuditsAndPassedMasterSelfAuditEntity;

  factory AuditGetSelfAuditsAndPassedMasterSelfAuditEntity.fromJson(
          Map<String, dynamic> json) =>
      _$AuditGetSelfAuditsAndPassedMasterSelfAuditEntityFromJson(json);
}

@unfreezed
class AuditGetSelfAuditsAndPassedAssignedSelfAuditEntity
    with _$AuditGetSelfAuditsAndPassedAssignedSelfAuditEntity {
  factory AuditGetSelfAuditsAndPassedAssignedSelfAuditEntity({
    required int id,
    required String createdAt,
    required String? openAt,
    required int resultValue,
    required bool passed,
    required bool audit,
    required int divisionId,
    required String userGUID,
    required String employeeGUID,
    required String testGUID,
    required List<dynamic> resultDetails,
    required String userName,
    required String employeeName,
    required int testLevel,
    required String testName,
  }) = _AuditGetSelfAuditsAndPassedAssignedSelfAuditEntity;

  factory AuditGetSelfAuditsAndPassedAssignedSelfAuditEntity.fromJson(
          Map<String, dynamic> json) =>
      _$AuditGetSelfAuditsAndPassedAssignedSelfAuditEntityFromJson(json);
}

@unfreezed
class AuditGetSelfAuditsAndPassedPassedSelfAuditEntity
    with _$AuditGetSelfAuditsAndPassedPassedSelfAuditEntity {
  factory AuditGetSelfAuditsAndPassedPassedSelfAuditEntity({
    required int id,
    required String createdAt,
    required String? openAt,
    required int resultValue,
    required bool passed,
    required bool audit,
    required int divisionId,
    required String userGUID,
    required String employeeGUID,
    required String testGUID,
    required List<AuditGetSelfAuditsAndPassedPassedSelfAuditResultDetailsEntity>
        resultDetails,
    required String userName,
    required String employeeName,
    required int testLevel,
    required String testName,
  }) = _AuditGetSelfAuditsAndPassedPassedSelfAuditEntity;

  factory AuditGetSelfAuditsAndPassedPassedSelfAuditEntity.fromJson(
          Map<String, dynamic> json) =>
      _$AuditGetSelfAuditsAndPassedPassedSelfAuditEntityFromJson(json);
}

@unfreezed
class AuditGetSelfAuditsAndPassedPassedSelfAuditResultDetailsEntity
    with _$AuditGetSelfAuditsAndPassedPassedSelfAuditResultDetailsEntity {
  factory AuditGetSelfAuditsAndPassedPassedSelfAuditResultDetailsEntity({
    required int id,
    required int value,
    required String comment,
    required int userTestId,
    required int questionId,
    required AuditGetSelfAuditsAndPassedPassedSelfAuditResultDetailsQuestionEntity
        question,
  }) = _AuditGetSelfAuditsAndPassedPassedSelfAuditResultDetailsEntity;

  factory AuditGetSelfAuditsAndPassedPassedSelfAuditResultDetailsEntity.fromJson(
          Map<String, dynamic> json) =>
      _$AuditGetSelfAuditsAndPassedPassedSelfAuditResultDetailsEntityFromJson(
          json);
}

@unfreezed
class AuditGetSelfAuditsAndPassedPassedSelfAuditResultDetailsQuestionEntity
    with
        _$AuditGetSelfAuditsAndPassedPassedSelfAuditResultDetailsQuestionEntity {
  factory AuditGetSelfAuditsAndPassedPassedSelfAuditResultDetailsQuestionEntity({
    required int id,
    required String value,
    required int type,
    required int level,
  }) = _AuditGetSelfAuditsAndPassedPassedSelfAuditResultDetailsQuestionEntity;

  factory AuditGetSelfAuditsAndPassedPassedSelfAuditResultDetailsQuestionEntity.fromJson(
          Map<String, dynamic> json) =>
      _$AuditGetSelfAuditsAndPassedPassedSelfAuditResultDetailsQuestionEntityFromJson(
          json);
}

@unfreezed
class AuditGetSelfAuditsAndPassedAllSelfAuditEntity
    with _$AuditGetSelfAuditsAndPassedAllSelfAuditEntity {
  factory AuditGetSelfAuditsAndPassedAllSelfAuditEntity({
    required String testName,
    required int testLevel,
    required String testGUID,
  }) = _AuditGetSelfAuditsAndPassedAllSelfAuditEntity;

  factory AuditGetSelfAuditsAndPassedAllSelfAuditEntity.fromJson(
          Map<String, dynamic> json) =>
      _$AuditGetSelfAuditsAndPassedAllSelfAuditEntityFromJson(json);
}

@unfreezed
class AuditGetSelfAuditsAndPassedEmployeeEntity
    with _$AuditGetSelfAuditsAndPassedEmployeeEntity {
  factory AuditGetSelfAuditsAndPassedEmployeeEntity({
    required int id,
    required String userGUID,
    required String employeeGUID,
    required String fullName,
    required String position,
    required String roleName,
  }) = _AuditGetSelfAuditsAndPassedEmployeeEntity;

  factory AuditGetSelfAuditsAndPassedEmployeeEntity.fromJson(
          Map<String, dynamic> json) =>
      _$AuditGetSelfAuditsAndPassedEmployeeEntityFromJson(json);
}

@unfreezed
class AuditGetSelfAuditsAndPassedEmployeeAssignEntity
    with _$AuditGetSelfAuditsAndPassedEmployeeAssignEntity {
  factory AuditGetSelfAuditsAndPassedEmployeeAssignEntity({
    required int id,
    required String createdAt,
    required String? openAt,
    required int resultValue,
    required bool passed,
    required bool audit,
    required int divisionId,
    required String userGUID,
    required String employeeGUID,
    required String testGUID,
    required List<dynamic> resultDetails,
    required String userName,
    required String employeeName,
    required int testLevel,
    required String testName,
  }) = _AuditGetSelfAuditsAndPassedEmployeeAssignEntity;

  factory AuditGetSelfAuditsAndPassedEmployeeAssignEntity.fromJson(
          Map<String, dynamic> json) =>
      _$AuditGetSelfAuditsAndPassedEmployeeAssignEntityFromJson(json);
}

@unfreezed
class AuditGetSelfAuditsAndPassedEmployeeDoneEntity
    with _$AuditGetSelfAuditsAndPassedEmployeeDoneEntity {
  factory AuditGetSelfAuditsAndPassedEmployeeDoneEntity({
    required int id,
    required String createdAt,
    required String? openAt,
    required int resultValue,
    required bool passed,
    required bool audit,
    required int divisionId,
    required String userGUID,
    required String employeeGUID,
    required String testGUID,
    required List<AuditGetSelfAuditsAndPassedEmployeeDoneResultDetailsEntity>
        resultDetails,
    required String userName,
    required String employeeName,
    required int testLevel,
    required String testName,
  }) = _AuditGetSelfAuditsAndPassedEmployeeDoneEntity;

  factory AuditGetSelfAuditsAndPassedEmployeeDoneEntity.fromJson(
          Map<String, dynamic> json) =>
      _$AuditGetSelfAuditsAndPassedEmployeeDoneEntityFromJson(json);
}

@unfreezed
class AuditGetSelfAuditsAndPassedEmployeeDoneResultDetailsEntity
    with _$AuditGetSelfAuditsAndPassedEmployeeDoneResultDetailsEntity {
  factory AuditGetSelfAuditsAndPassedEmployeeDoneResultDetailsEntity({
    required int id,
    required int value,
    required String comment,
    required int userTestId,
    required int questionId,
    required AuditGetSelfAuditsAndPassedEmployeeDoneResultDetailsQuestionEntity
        question,
  }) = _AuditGetSelfAuditsAndPassedEmployeeDoneResultDetailsEntity;

  factory AuditGetSelfAuditsAndPassedEmployeeDoneResultDetailsEntity.fromJson(
          Map<String, dynamic> json) =>
      _$AuditGetSelfAuditsAndPassedEmployeeDoneResultDetailsEntityFromJson(
          json);
}

@unfreezed
class AuditGetSelfAuditsAndPassedEmployeeDoneResultDetailsQuestionEntity
    with _$AuditGetSelfAuditsAndPassedEmployeeDoneResultDetailsQuestionEntity {
  factory AuditGetSelfAuditsAndPassedEmployeeDoneResultDetailsQuestionEntity({
    required int id,
    required String value,
    required int type,
    required int level,
  }) = _AuditGetSelfAuditsAndPassedEmployeeDoneResultDetailsQuestionEntity;

  factory AuditGetSelfAuditsAndPassedEmployeeDoneResultDetailsQuestionEntity.fromJson(
          Map<String, dynamic> json) =>
      _$AuditGetSelfAuditsAndPassedEmployeeDoneResultDetailsQuestionEntityFromJson(
          json);
}
