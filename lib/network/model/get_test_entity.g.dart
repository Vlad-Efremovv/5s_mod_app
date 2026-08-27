// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_test_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GetTestEntityImpl _$$GetTestEntityImplFromJson(Map<String, dynamic> json) =>
    _$GetTestEntityImpl(
      test: (json['test'] as List<dynamic>?)
          ?.map((e) => GetTestTestEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$GetTestEntityImplToJson(_$GetTestEntityImpl instance) =>
    <String, dynamic>{
      'test': instance.test,
    };

_$GetTestTestEntityImpl _$$GetTestTestEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$GetTestTestEntityImpl(
      GUID: json['GUID'] as String,
      name: json['name'] as String,
      level: (json['level'] as num).toInt(),
      minResult: (json['minResult'] as num).toInt(),
      questions: (json['questions'] as List<dynamic>)
          .map((e) =>
              GetTestTestQuestionsEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$GetTestTestEntityImplToJson(
        _$GetTestTestEntityImpl instance) =>
    <String, dynamic>{
      'GUID': instance.GUID,
      'name': instance.name,
      'level': instance.level,
      'minResult': instance.minResult,
      'questions': instance.questions,
    };

_$GetTestTestQuestionsEntityImpl _$$GetTestTestQuestionsEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$GetTestTestQuestionsEntityImpl(
      id: (json['id'] as num).toInt(),
      value: json['value'] as String,
      type: (json['type'] as num).toInt(),
      comment: json['comment'] as String,
      evaluation: (json['evaluation'] as num).toInt(),
    );

Map<String, dynamic> _$$GetTestTestQuestionsEntityImplToJson(
        _$GetTestTestQuestionsEntityImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'value': instance.value,
      'type': instance.type,
      'comment': instance.comment,
      'evaluation': instance.evaluation,
    };
