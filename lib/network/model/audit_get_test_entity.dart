import 'package:freezed_annotation/freezed_annotation.dart';

part 'audit_get_test_entity.freezed.dart';
part 'audit_get_test_entity.g.dart';

@unfreezed
class AuditGetTestEntity with _$AuditGetTestEntity {
  factory AuditGetTestEntity({
    required List<AuditGetTestTestEntity>? test,
  }) = _AuditGetTestEntity;

  factory AuditGetTestEntity.fromJson(Map<String, dynamic> json) =>
      _$AuditGetTestEntityFromJson(json);
}

@unfreezed
class AuditGetTestTestEntity with _$AuditGetTestTestEntity {
  factory AuditGetTestTestEntity({
    @JsonKey(name: 'GUID') required String GUID,
    required String name,
    required int level,
    required int minResult,
    required List<AuditGetTestTestQuestionsEntity> questions,
  }) = _AuditGetTestTestEntity;

  factory AuditGetTestTestEntity.fromJson(Map<String, dynamic> json) =>
      _$AuditGetTestTestEntityFromJson(json);
}

@unfreezed
class AuditGetTestTestQuestionsEntity with _$AuditGetTestTestQuestionsEntity {
  factory AuditGetTestTestQuestionsEntity({
    required int id,
    required String value,
    required int type,
    required String comment,
    required int evaluation,
  }) = _AuditGetTestTestQuestionsEntity;

  factory AuditGetTestTestQuestionsEntity.fromJson(Map<String, dynamic> json) =>
      _$AuditGetTestTestQuestionsEntityFromJson(json);
}
