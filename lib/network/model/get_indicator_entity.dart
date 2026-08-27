import 'package:freezed_annotation/freezed_annotation.dart';

part 'get_indicator_entity.freezed.dart';
part 'get_indicator_entity.g.dart';

@unfreezed
class GetIndicatorEntity with _$GetIndicatorEntity {
  factory GetIndicatorEntity({
    required List<GetIndicatorAllDivisionEntity>? allDivision,
    required List<GetIndicatorPassedSelfAuditEntity>? passedSelfAudit,
  }) = _GetIndicatorEntity;

  factory GetIndicatorEntity.fromJson(Map<String, dynamic> json) =>
      _$GetIndicatorEntityFromJson(json);
}

@unfreezed
class GetIndicatorAllDivisionEntity with _$GetIndicatorAllDivisionEntity {
  factory GetIndicatorAllDivisionEntity({
    required int id,
    required String name,
    required int level,
  }) = _GetIndicatorAllDivisionEntity;

  factory GetIndicatorAllDivisionEntity.fromJson(Map<String, dynamic> json) =>
      _$GetIndicatorAllDivisionEntityFromJson(json);
}

@unfreezed
class GetIndicatorPassedSelfAuditEntity
    with _$GetIndicatorPassedSelfAuditEntity {
  factory GetIndicatorPassedSelfAuditEntity({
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
    required List<GetIndicatorPassedSelfAuditResultDetailsEntity> resultDetails,
    required String userName,
    required String employeeName,
    required int testLevel,
    required String testName,
    required int weekNumber,
  }) = _GetIndicatorPassedSelfAuditEntity;

  factory GetIndicatorPassedSelfAuditEntity.fromJson(
          Map<String, dynamic> json) =>
      _$GetIndicatorPassedSelfAuditEntityFromJson(json);
}

@unfreezed
class GetIndicatorPassedSelfAuditResultDetailsEntity
    with _$GetIndicatorPassedSelfAuditResultDetailsEntity {
  factory GetIndicatorPassedSelfAuditResultDetailsEntity({
    required int id,
    required int value,
    required String comment,
    required int userTestId,
    required int questionId,
    required GetIndicatorPassedSelfAuditResultDetailsQuestionEntity question,
  }) = _GetIndicatorPassedSelfAuditResultDetailsEntity;

  factory GetIndicatorPassedSelfAuditResultDetailsEntity.fromJson(
          Map<String, dynamic> json) =>
      _$GetIndicatorPassedSelfAuditResultDetailsEntityFromJson(json);
}

@unfreezed
class GetIndicatorPassedSelfAuditResultDetailsQuestionEntity
    with _$GetIndicatorPassedSelfAuditResultDetailsQuestionEntity {
  factory GetIndicatorPassedSelfAuditResultDetailsQuestionEntity({
    required int id,
    required String value,
    required int type,
    required int level,
  }) = _GetIndicatorPassedSelfAuditResultDetailsQuestionEntity;

  factory GetIndicatorPassedSelfAuditResultDetailsQuestionEntity.fromJson(
          Map<String, dynamic> json) =>
      _$GetIndicatorPassedSelfAuditResultDetailsQuestionEntityFromJson(json);
}
