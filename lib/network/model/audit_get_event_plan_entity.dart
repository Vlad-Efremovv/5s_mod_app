import 'package:freezed_annotation/freezed_annotation.dart';

part 'audit_get_event_plan_entity.freezed.dart';
part 'audit_get_event_plan_entity.g.dart';

@unfreezed
class AuditGetEventPlanEntity with _$AuditGetEventPlanEntity {
  factory AuditGetEventPlanEntity({
    required List<AuditGetEventPlanAssignedEntity>? assigned,
    required List<AuditGetEventPlanPassedEntity>? passed,
  }) = _AuditGetEventPlanEntity;

  factory AuditGetEventPlanEntity.fromJson(Map<String, dynamic> json) =>
      _$AuditGetEventPlanEntityFromJson(json);
}

@unfreezed
class AuditGetEventPlanAssignedEntity with _$AuditGetEventPlanAssignedEntity {
  factory AuditGetEventPlanAssignedEntity({
    required int id,
    required String createdAt,
    required String openAt,
    required int resultValue,
    required bool passed,
    required bool audit,
    required int divisionId,
    required int shiftId,
    required String userGUID,
    required String employeeGUID,
    required String testGUID,
    required String userName,
    required String employeeName,
    required String testName,
    required int testLevel,
    required dynamic testPassed,
  }) = _AuditGetEventPlanAssignedEntity;

  factory AuditGetEventPlanAssignedEntity.fromJson(Map<String, dynamic> json) =>
      _$AuditGetEventPlanAssignedEntityFromJson(json);
}

@unfreezed
class AuditGetEventPlanPassedEntity with _$AuditGetEventPlanPassedEntity {
  factory AuditGetEventPlanPassedEntity({
    required int id,
    required String createdAt,
    required String openAt,
    required int resultValue,
    required bool passed,
    required bool audit,
    required int divisionId,
    required int shiftId,
    required String userGUID,
    required String employeeGUID,
    required String testGUID,
    required String userName,
    required String employeeName,
    required String testName,
    required int testLevel,
    required List<AuditGetEventPlanPassedTestPassedEntity> testPassed,
  }) = _AuditGetEventPlanPassedEntity;

  factory AuditGetEventPlanPassedEntity.fromJson(Map<String, dynamic> json) =>
      _$AuditGetEventPlanPassedEntityFromJson(json);
}

@unfreezed
class AuditGetEventPlanPassedTestPassedEntity
    with _$AuditGetEventPlanPassedTestPassedEntity {
  factory AuditGetEventPlanPassedTestPassedEntity({
    required int id,
    required int value,
    required String comment,
    required int userTestId,
    required int questionId,
    required AuditGetEventPlanPassedTestPassedQuestionEntity question,
  }) = _AuditGetEventPlanPassedTestPassedEntity;

  factory AuditGetEventPlanPassedTestPassedEntity.fromJson(
          Map<String, dynamic> json) =>
      _$AuditGetEventPlanPassedTestPassedEntityFromJson(json);
}

@unfreezed
class AuditGetEventPlanPassedTestPassedQuestionEntity
    with _$AuditGetEventPlanPassedTestPassedQuestionEntity {
  factory AuditGetEventPlanPassedTestPassedQuestionEntity({
    required int id,
    required String value,
    required int type,
    required int level,
  }) = _AuditGetEventPlanPassedTestPassedQuestionEntity;

  factory AuditGetEventPlanPassedTestPassedQuestionEntity.fromJson(
          Map<String, dynamic> json) =>
      _$AuditGetEventPlanPassedTestPassedQuestionEntityFromJson(json);
}
