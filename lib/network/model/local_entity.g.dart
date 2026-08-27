// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'local_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LocalEntityImpl _$$LocalEntityImplFromJson(Map<String, dynamic> json) =>
    _$LocalEntityImpl(
      arg: json['arg'] == null
          ? null
          : LocalArgEntity.fromJson(json['arg'] as Map<String, dynamic>),
      test: (json['test'] as List<dynamic>?)
          ?.map((e) => LocalTestEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$LocalEntityImplToJson(_$LocalEntityImpl instance) =>
    <String, dynamic>{
      'arg': instance.arg,
      'test': instance.test,
    };

_$LocalArgEntityImpl _$$LocalArgEntityImplFromJson(Map<String, dynamic> json) =>
    _$LocalArgEntityImpl(
      type: (json['type'] as num).toInt(),
      save: json['save'] as bool,
      testLevel: (json['testLevel'] as num).toInt(),
      testId: (json['testId'] as num).toInt(),
      divisionId: (json['divisionId'] as num).toInt(),
    );

Map<String, dynamic> _$$LocalArgEntityImplToJson(
        _$LocalArgEntityImpl instance) =>
    <String, dynamic>{
      'type': instance.type,
      'save': instance.save,
      'testLevel': instance.testLevel,
      'testId': instance.testId,
      'divisionId': instance.divisionId,
    };

_$LocalTestEntityImpl _$$LocalTestEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$LocalTestEntityImpl(
      GUID: json['GUID'] as String,
      name: json['name'] as String,
      level: (json['level'] as num).toInt(),
      minResult: (json['minResult'] as num).toInt(),
      questions: (json['questions'] as List<dynamic>)
          .map((e) =>
              LocalTestQuestionsEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$LocalTestEntityImplToJson(
        _$LocalTestEntityImpl instance) =>
    <String, dynamic>{
      'GUID': instance.GUID,
      'name': instance.name,
      'level': instance.level,
      'minResult': instance.minResult,
      'questions': instance.questions,
    };

_$LocalTestQuestionsEntityImpl _$$LocalTestQuestionsEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$LocalTestQuestionsEntityImpl(
      id: (json['id'] as num).toInt(),
      value: json['value'] as String,
      type: (json['type'] as num).toInt(),
      comment: json['comment'] as String,
      evaluation: (json['evaluation'] as num).toInt(),
    );

Map<String, dynamic> _$$LocalTestQuestionsEntityImplToJson(
        _$LocalTestQuestionsEntityImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'value': instance.value,
      'type': instance.type,
      'comment': instance.comment,
      'evaluation': instance.evaluation,
    };
