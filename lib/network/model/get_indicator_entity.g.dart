// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_indicator_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GetIndicatorEntityImpl _$$GetIndicatorEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$GetIndicatorEntityImpl(
      allDivision: (json['allDivision'] as List<dynamic>?)
          ?.map((e) =>
              GetIndicatorAllDivisionEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
      passedSelfAudit: (json['passedSelfAudit'] as List<dynamic>?)
          ?.map((e) => GetIndicatorPassedSelfAuditEntity.fromJson(
              e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$GetIndicatorEntityImplToJson(
        _$GetIndicatorEntityImpl instance) =>
    <String, dynamic>{
      'allDivision': instance.allDivision,
      'passedSelfAudit': instance.passedSelfAudit,
    };

_$GetIndicatorAllDivisionEntityImpl
    _$$GetIndicatorAllDivisionEntityImplFromJson(Map<String, dynamic> json) =>
        _$GetIndicatorAllDivisionEntityImpl(
          id: (json['id'] as num).toInt(),
          name: json['name'] as String,
          level: (json['level'] as num).toInt(),
        );

Map<String, dynamic> _$$GetIndicatorAllDivisionEntityImplToJson(
        _$GetIndicatorAllDivisionEntityImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'level': instance.level,
    };

_$GetIndicatorPassedSelfAuditEntityImpl
    _$$GetIndicatorPassedSelfAuditEntityImplFromJson(
            Map<String, dynamic> json) =>
        _$GetIndicatorPassedSelfAuditEntityImpl(
          id: (json['id'] as num).toInt(),
          createdAt: json['createdAt'] as String,
          openAt: json['openAt'] as String?,
          resultValue: (json['resultValue'] as num).toInt(),
          passed: json['passed'] as bool,
          audit: json['audit'] as bool,
          divisionId: (json['divisionId'] as num).toInt(),
          userGUID: json['userGUID'] as String,
          employeeGUID: json['employeeGUID'] as String,
          testGUID: json['testGUID'] as String,
          resultDetails: (json['resultDetails'] as List<dynamic>)
              .map((e) =>
                  GetIndicatorPassedSelfAuditResultDetailsEntity.fromJson(
                      e as Map<String, dynamic>))
              .toList(),
          userName: json['userName'] as String,
          employeeName: json['employeeName'] as String,
          testLevel: (json['testLevel'] as num).toInt(),
          testName: json['testName'] as String,
          weekNumber: (json['weekNumber'] as num).toInt(),
        );

Map<String, dynamic> _$$GetIndicatorPassedSelfAuditEntityImplToJson(
        _$GetIndicatorPassedSelfAuditEntityImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'createdAt': instance.createdAt,
      'openAt': instance.openAt,
      'resultValue': instance.resultValue,
      'passed': instance.passed,
      'audit': instance.audit,
      'divisionId': instance.divisionId,
      'userGUID': instance.userGUID,
      'employeeGUID': instance.employeeGUID,
      'testGUID': instance.testGUID,
      'resultDetails': instance.resultDetails,
      'userName': instance.userName,
      'employeeName': instance.employeeName,
      'testLevel': instance.testLevel,
      'testName': instance.testName,
      'weekNumber': instance.weekNumber,
    };

_$GetIndicatorPassedSelfAuditResultDetailsEntityImpl
    _$$GetIndicatorPassedSelfAuditResultDetailsEntityImplFromJson(
            Map<String, dynamic> json) =>
        _$GetIndicatorPassedSelfAuditResultDetailsEntityImpl(
          id: (json['id'] as num).toInt(),
          value: (json['value'] as num).toInt(),
          comment: json['comment'] as String,
          userTestId: (json['userTestId'] as num).toInt(),
          questionId: (json['questionId'] as num).toInt(),
          question:
              GetIndicatorPassedSelfAuditResultDetailsQuestionEntity.fromJson(
                  json['question'] as Map<String, dynamic>),
        );

Map<String, dynamic>
    _$$GetIndicatorPassedSelfAuditResultDetailsEntityImplToJson(
            _$GetIndicatorPassedSelfAuditResultDetailsEntityImpl instance) =>
        <String, dynamic>{
          'id': instance.id,
          'value': instance.value,
          'comment': instance.comment,
          'userTestId': instance.userTestId,
          'questionId': instance.questionId,
          'question': instance.question,
        };

_$GetIndicatorPassedSelfAuditResultDetailsQuestionEntityImpl
    _$$GetIndicatorPassedSelfAuditResultDetailsQuestionEntityImplFromJson(
            Map<String, dynamic> json) =>
        _$GetIndicatorPassedSelfAuditResultDetailsQuestionEntityImpl(
          id: (json['id'] as num).toInt(),
          value: json['value'] as String,
          type: (json['type'] as num).toInt(),
          level: (json['level'] as num).toInt(),
        );

Map<String, dynamic>
    _$$GetIndicatorPassedSelfAuditResultDetailsQuestionEntityImplToJson(
            _$GetIndicatorPassedSelfAuditResultDetailsQuestionEntityImpl
                instance) =>
        <String, dynamic>{
          'id': instance.id,
          'value': instance.value,
          'type': instance.type,
          'level': instance.level,
        };
