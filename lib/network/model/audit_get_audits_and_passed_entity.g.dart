// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audit_get_audits_and_passed_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AuditGetAuditsAndPassedEntityImpl
    _$$AuditGetAuditsAndPassedEntityImplFromJson(Map<String, dynamic> json) =>
        _$AuditGetAuditsAndPassedEntityImpl(
          allAudit: (json['allAudit'] as List<dynamic>?)
              ?.map((e) => AuditGetAuditsAndPassedAllAuditEntity.fromJson(
                  e as Map<String, dynamic>))
              .toList(),
          allDivision: (json['allDivision'] as List<dynamic>?)
              ?.map((e) => AuditGetAuditsAndPassedAllDivisionEntity.fromJson(
                  e as Map<String, dynamic>))
              .toList(),
          employee: (json['employee'] as List<dynamic>?)
              ?.map((e) => AuditGetAuditsAndPassedEmployeeEntity.fromJson(
                  e as Map<String, dynamic>))
              .toList(),
          passedAudit: (json['passedAudit'] as List<dynamic>?)
              ?.map((e) => AuditGetAuditsAndPassedPassedAuditEntity.fromJson(
                  e as Map<String, dynamic>))
              .toList(),
        );

Map<String, dynamic> _$$AuditGetAuditsAndPassedEntityImplToJson(
        _$AuditGetAuditsAndPassedEntityImpl instance) =>
    <String, dynamic>{
      'allAudit': instance.allAudit,
      'allDivision': instance.allDivision,
      'employee': instance.employee,
      'passedAudit': instance.passedAudit,
    };

_$AuditGetAuditsAndPassedAllAuditEntityImpl
    _$$AuditGetAuditsAndPassedAllAuditEntityImplFromJson(
            Map<String, dynamic> json) =>
        _$AuditGetAuditsAndPassedAllAuditEntityImpl(
          testName: json['testName'] as String,
          testLevel: (json['testLevel'] as num).toInt(),
          testGUID: json['testGUID'] as String,
        );

Map<String, dynamic> _$$AuditGetAuditsAndPassedAllAuditEntityImplToJson(
        _$AuditGetAuditsAndPassedAllAuditEntityImpl instance) =>
    <String, dynamic>{
      'testName': instance.testName,
      'testLevel': instance.testLevel,
      'testGUID': instance.testGUID,
    };

_$AuditGetAuditsAndPassedAllDivisionEntityImpl
    _$$AuditGetAuditsAndPassedAllDivisionEntityImplFromJson(
            Map<String, dynamic> json) =>
        _$AuditGetAuditsAndPassedAllDivisionEntityImpl(
          id: (json['id'] as num).toInt(),
          name: json['name'] as String,
          level: (json['level'] as num).toInt(),
        );

Map<String, dynamic> _$$AuditGetAuditsAndPassedAllDivisionEntityImplToJson(
        _$AuditGetAuditsAndPassedAllDivisionEntityImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'level': instance.level,
    };

_$AuditGetAuditsAndPassedEmployeeEntityImpl
    _$$AuditGetAuditsAndPassedEmployeeEntityImplFromJson(
            Map<String, dynamic> json) =>
        _$AuditGetAuditsAndPassedEmployeeEntityImpl(
          GUID: json['GUID'] as String,
          fullName: json['fullName'] as String,
        );

Map<String, dynamic> _$$AuditGetAuditsAndPassedEmployeeEntityImplToJson(
        _$AuditGetAuditsAndPassedEmployeeEntityImpl instance) =>
    <String, dynamic>{
      'GUID': instance.GUID,
      'fullName': instance.fullName,
    };

_$AuditGetAuditsAndPassedPassedAuditEntityImpl
    _$$AuditGetAuditsAndPassedPassedAuditEntityImplFromJson(
            Map<String, dynamic> json) =>
        _$AuditGetAuditsAndPassedPassedAuditEntityImpl(
          id: (json['id'] as num).toInt(),
          createdAt: json['createdAt'] as String,
          openAt: json['openAt'],
          resultValue: (json['resultValue'] as num).toInt(),
          passed: json['passed'] as bool,
          audit: json['audit'] as bool,
          divisionId: (json['divisionId'] as num).toInt(),
          shiftId: (json['shiftId'] as num).toInt(),
          userGUID: json['userGUID'] as String,
          employeeGUID: json['employeeGUID'] as String,
          testGUID: json['testGUID'] as String,
          resultDetails: (json['resultDetails'] as List<dynamic>)
              .map((e) => AuditGetAuditsAndPassedPassedAuditResultDetailsEntity
                  .fromJson(e as Map<String, dynamic>))
              .toList(),
          userName: json['userName'] as String,
          employeeName: json['employeeName'],
          testLevel: (json['testLevel'] as num).toInt(),
          testName: json['testName'] as String,
        );

Map<String, dynamic> _$$AuditGetAuditsAndPassedPassedAuditEntityImplToJson(
        _$AuditGetAuditsAndPassedPassedAuditEntityImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'createdAt': instance.createdAt,
      'openAt': instance.openAt,
      'resultValue': instance.resultValue,
      'passed': instance.passed,
      'audit': instance.audit,
      'divisionId': instance.divisionId,
      'shiftId': instance.shiftId,
      'userGUID': instance.userGUID,
      'employeeGUID': instance.employeeGUID,
      'testGUID': instance.testGUID,
      'resultDetails': instance.resultDetails,
      'userName': instance.userName,
      'employeeName': instance.employeeName,
      'testLevel': instance.testLevel,
      'testName': instance.testName,
    };

_$AuditGetAuditsAndPassedPassedAuditResultDetailsEntityImpl
    _$$AuditGetAuditsAndPassedPassedAuditResultDetailsEntityImplFromJson(
            Map<String, dynamic> json) =>
        _$AuditGetAuditsAndPassedPassedAuditResultDetailsEntityImpl(
          id: (json['id'] as num).toInt(),
          value: (json['value'] as num).toInt(),
          comment: json['comment'] as String,
          userTestId: (json['userTestId'] as num).toInt(),
          questionId: (json['questionId'] as num).toInt(),
          question:
              AuditGetAuditsAndPassedPassedAuditResultDetailsQuestionEntity
                  .fromJson(json['question'] as Map<String, dynamic>),
        );

Map<String,
    dynamic> _$$AuditGetAuditsAndPassedPassedAuditResultDetailsEntityImplToJson(
        _$AuditGetAuditsAndPassedPassedAuditResultDetailsEntityImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'value': instance.value,
      'comment': instance.comment,
      'userTestId': instance.userTestId,
      'questionId': instance.questionId,
      'question': instance.question,
    };

_$AuditGetAuditsAndPassedPassedAuditResultDetailsQuestionEntityImpl
    _$$AuditGetAuditsAndPassedPassedAuditResultDetailsQuestionEntityImplFromJson(
            Map<String, dynamic> json) =>
        _$AuditGetAuditsAndPassedPassedAuditResultDetailsQuestionEntityImpl(
          id: (json['id'] as num).toInt(),
          value: json['value'] as String,
          type: (json['type'] as num).toInt(),
          level: (json['level'] as num).toInt(),
        );

Map<String, dynamic>
    _$$AuditGetAuditsAndPassedPassedAuditResultDetailsQuestionEntityImplToJson(
            _$AuditGetAuditsAndPassedPassedAuditResultDetailsQuestionEntityImpl
                instance) =>
        <String, dynamic>{
          'id': instance.id,
          'value': instance.value,
          'type': instance.type,
          'level': instance.level,
        };
