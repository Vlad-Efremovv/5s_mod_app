import 'package:freezed_annotation/freezed_annotation.dart';

part 'analytics_get_analytics_entity.freezed.dart';

part 'analytics_get_analytics_entity.g.dart';

@unfreezed
class AnalyticsGetAnalyticsEntity with _$AnalyticsGetAnalyticsEntity {
  factory AnalyticsGetAnalyticsEntity({
    required List<AnalyticsGetAnalyticsAnalyticsEntity> analytics,
  }) = _AnalyticsGetAnalyticsEntity;

  factory AnalyticsGetAnalyticsEntity.fromJson(Map<String, dynamic> json) =>
      _$AnalyticsGetAnalyticsEntityFromJson(json);
}

@unfreezed
class AnalyticsGetAnalyticsAnalyticsEntity
    with _$AnalyticsGetAnalyticsAnalyticsEntity {
  factory AnalyticsGetAnalyticsAnalyticsEntity({
    required int id,
    required String name,
    required int level,
    required int countOp,
    required int countMas,
    required int countEx,
    required int countShift,
    required String lastAudit,
    required List<AnalyticsGetAnalyticsAnalyticsAuditHistoryEntity>
        auditHistory,
  }) = _AnalyticsGetAnalyticsAnalyticsEntity;

  factory AnalyticsGetAnalyticsAnalyticsEntity.fromJson(
          Map<String, dynamic> json) =>
      _$AnalyticsGetAnalyticsAnalyticsEntityFromJson(json);
}

@unfreezed
class AnalyticsGetAnalyticsAnalyticsAuditHistoryEntity
    with _$AnalyticsGetAnalyticsAnalyticsAuditHistoryEntity {
  factory AnalyticsGetAnalyticsAnalyticsAuditHistoryEntity({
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
    required List<AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntity>
        resultDetails,
    required String userName,
    required int testLevel,
    required String testName,
  }) = _AnalyticsGetAnalyticsAnalyticsAuditHistoryEntity;

  factory AnalyticsGetAnalyticsAnalyticsAuditHistoryEntity.fromJson(
          Map<String, dynamic> json) =>
      _$AnalyticsGetAnalyticsAnalyticsAuditHistoryEntityFromJson(json);
}

@unfreezed
class AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntity
    with _$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntity {
  factory AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntity({
    required int id,
    required int value,
    required String comment,
    required int userTestId,
    required int questionId,
    required AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntity
        question,
  }) = _AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntity;

  factory AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntity.fromJson(
          Map<String, dynamic> json) =>
      _$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntityFromJson(
          json);
}

@unfreezed
class AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntity
    with
        _$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntity {
  factory AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntity({
    required int id,
    required String value,
    required int type,
    required int level,
  }) = _AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntity;

  factory AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntity.fromJson(
          Map<String, dynamic> json) =>
      _$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntityFromJson(
          json);
}
