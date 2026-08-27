// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audit_get_event_plan_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AuditGetEventPlanEntityImpl _$$AuditGetEventPlanEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$AuditGetEventPlanEntityImpl(
      assigned: (json['assigned'] as List<dynamic>?)
          ?.map((e) => AuditGetEventPlanAssignedEntity.fromJson(
              e as Map<String, dynamic>))
          .toList(),
      passed: (json['passed'] as List<dynamic>?)
          ?.map((e) =>
              AuditGetEventPlanPassedEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$AuditGetEventPlanEntityImplToJson(
        _$AuditGetEventPlanEntityImpl instance) =>
    <String, dynamic>{
      'assigned': instance.assigned,
      'passed': instance.passed,
    };

_$AuditGetEventPlanAssignedEntityImpl
    _$$AuditGetEventPlanAssignedEntityImplFromJson(Map<String, dynamic> json) =>
        _$AuditGetEventPlanAssignedEntityImpl(
          id: (json['id'] as num).toInt(),
          createdAt: json['createdAt'] as String,
          openAt: json['openAt'] as String,
          resultValue: (json['resultValue'] as num).toInt(),
          passed: json['passed'] as bool,
          audit: json['audit'] as bool,
          divisionId: (json['divisionId'] as num).toInt(),
          shiftId: (json['shiftId'] as num).toInt(),
          userGUID: json['userGUID'] as String,
          employeeGUID: json['employeeGUID'] as String,
          testGUID: json['testGUID'] as String,
          userName: json['userName'] as String,
          employeeName: json['employeeName'] as String,
          testName: json['testName'] as String,
          testLevel: (json['testLevel'] as num).toInt(),
          testPassed: json['testPassed'],
        );

Map<String, dynamic> _$$AuditGetEventPlanAssignedEntityImplToJson(
        _$AuditGetEventPlanAssignedEntityImpl instance) =>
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
      'userName': instance.userName,
      'employeeName': instance.employeeName,
      'testName': instance.testName,
      'testLevel': instance.testLevel,
      'testPassed': instance.testPassed,
    };

_$AuditGetEventPlanPassedEntityImpl
    _$$AuditGetEventPlanPassedEntityImplFromJson(Map<String, dynamic> json) =>
        _$AuditGetEventPlanPassedEntityImpl(
          id: (json['id'] as num).toInt(),
          createdAt: json['createdAt'] as String,
          openAt: json['openAt'] as String,
          resultValue: (json['resultValue'] as num).toInt(),
          passed: json['passed'] as bool,
          audit: json['audit'] as bool,
          divisionId: (json['divisionId'] as num).toInt(),
          shiftId: (json['shiftId'] as num).toInt(),
          userGUID: json['userGUID'] as String,
          employeeGUID: json['employeeGUID'] as String,
          testGUID: json['testGUID'] as String,
          userName: json['userName'] as String,
          employeeName: json['employeeName'] as String,
          testName: json['testName'] as String,
          testLevel: (json['testLevel'] as num).toInt(),
          testPassed: (json['testPassed'] as List<dynamic>)
              .map((e) => AuditGetEventPlanPassedTestPassedEntity.fromJson(
                  e as Map<String, dynamic>))
              .toList(),
        );

Map<String, dynamic> _$$AuditGetEventPlanPassedEntityImplToJson(
        _$AuditGetEventPlanPassedEntityImpl instance) =>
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
      'userName': instance.userName,
      'employeeName': instance.employeeName,
      'testName': instance.testName,
      'testLevel': instance.testLevel,
      'testPassed': instance.testPassed,
    };

_$AuditGetEventPlanPassedTestPassedEntityImpl
    _$$AuditGetEventPlanPassedTestPassedEntityImplFromJson(
            Map<String, dynamic> json) =>
        _$AuditGetEventPlanPassedTestPassedEntityImpl(
          id: (json['id'] as num).toInt(),
          value: (json['value'] as num).toInt(),
          comment: json['comment'] as String,
          userTestId: (json['userTestId'] as num).toInt(),
          questionId: (json['questionId'] as num).toInt(),
          question: AuditGetEventPlanPassedTestPassedQuestionEntity.fromJson(
              json['question'] as Map<String, dynamic>),
        );

Map<String, dynamic> _$$AuditGetEventPlanPassedTestPassedEntityImplToJson(
        _$AuditGetEventPlanPassedTestPassedEntityImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'value': instance.value,
      'comment': instance.comment,
      'userTestId': instance.userTestId,
      'questionId': instance.questionId,
      'question': instance.question,
    };

_$AuditGetEventPlanPassedTestPassedQuestionEntityImpl
    _$$AuditGetEventPlanPassedTestPassedQuestionEntityImplFromJson(
            Map<String, dynamic> json) =>
        _$AuditGetEventPlanPassedTestPassedQuestionEntityImpl(
          id: (json['id'] as num).toInt(),
          value: json['value'] as String,
          type: (json['type'] as num).toInt(),
          level: (json['level'] as num).toInt(),
        );

Map<String, dynamic>
    _$$AuditGetEventPlanPassedTestPassedQuestionEntityImplToJson(
            _$AuditGetEventPlanPassedTestPassedQuestionEntityImpl instance) =>
        <String, dynamic>{
          'id': instance.id,
          'value': instance.value,
          'type': instance.type,
          'level': instance.level,
        };
