// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audit_get_test_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AuditGetTestEntityImpl _$$AuditGetTestEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$AuditGetTestEntityImpl(
      test: (json['test'] as List<dynamic>?)
          ?.map(
              (e) => AuditGetTestTestEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$AuditGetTestEntityImplToJson(
        _$AuditGetTestEntityImpl instance) =>
    <String, dynamic>{
      'test': instance.test,
    };

_$AuditGetTestTestEntityImpl _$$AuditGetTestTestEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$AuditGetTestTestEntityImpl(
      GUID: json['GUID'] as String,
      name: json['name'] as String,
      level: (json['level'] as num).toInt(),
      minResult: (json['minResult'] as num).toInt(),
      questions: (json['questions'] as List<dynamic>)
          .map((e) => AuditGetTestTestQuestionsEntity.fromJson(
              e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$AuditGetTestTestEntityImplToJson(
        _$AuditGetTestTestEntityImpl instance) =>
    <String, dynamic>{
      'GUID': instance.GUID,
      'name': instance.name,
      'level': instance.level,
      'minResult': instance.minResult,
      'questions': instance.questions,
    };

_$AuditGetTestTestQuestionsEntityImpl
    _$$AuditGetTestTestQuestionsEntityImplFromJson(Map<String, dynamic> json) =>
        _$AuditGetTestTestQuestionsEntityImpl(
          id: (json['id'] as num).toInt(),
          value: json['value'] as String,
          type: (json['type'] as num).toInt(),
          comment: json['comment'] as String,
          evaluation: (json['evaluation'] as num).toInt(),
        );

Map<String, dynamic> _$$AuditGetTestTestQuestionsEntityImplToJson(
        _$AuditGetTestTestQuestionsEntityImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'value': instance.value,
      'type': instance.type,
      'comment': instance.comment,
      'evaluation': instance.evaluation,
    };
