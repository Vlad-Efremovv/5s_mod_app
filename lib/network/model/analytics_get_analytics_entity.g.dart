// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'analytics_get_analytics_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AnalyticsGetAnalyticsEntityImpl _$$AnalyticsGetAnalyticsEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$AnalyticsGetAnalyticsEntityImpl(
      analytics: (json['analytics'] as List<dynamic>)
          .map((e) => AnalyticsGetAnalyticsAnalyticsEntity.fromJson(
              e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$AnalyticsGetAnalyticsEntityImplToJson(
        _$AnalyticsGetAnalyticsEntityImpl instance) =>
    <String, dynamic>{
      'analytics': instance.analytics,
    };

_$AnalyticsGetAnalyticsAnalyticsEntityImpl
    _$$AnalyticsGetAnalyticsAnalyticsEntityImplFromJson(
            Map<String, dynamic> json) =>
        _$AnalyticsGetAnalyticsAnalyticsEntityImpl(
          id: (json['id'] as num).toInt(),
          name: json['name'] as String,
          level: (json['level'] as num).toInt(),
          countOp: (json['countOp'] as num).toInt(),
          countMas: (json['countMas'] as num).toInt(),
          countEx: (json['countEx'] as num).toInt(),
          countShift: (json['countShift'] as num).toInt(),
          lastAudit: json['lastAudit'] as String,
          auditHistory: (json['auditHistory'] as List<dynamic>)
              .map((e) =>
                  AnalyticsGetAnalyticsAnalyticsAuditHistoryEntity.fromJson(
                      e as Map<String, dynamic>))
              .toList(),
        );

Map<String, dynamic> _$$AnalyticsGetAnalyticsAnalyticsEntityImplToJson(
        _$AnalyticsGetAnalyticsAnalyticsEntityImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'level': instance.level,
      'countOp': instance.countOp,
      'countMas': instance.countMas,
      'countEx': instance.countEx,
      'countShift': instance.countShift,
      'lastAudit': instance.lastAudit,
      'auditHistory': instance.auditHistory,
    };

_$AnalyticsGetAnalyticsAnalyticsAuditHistoryEntityImpl
    _$$AnalyticsGetAnalyticsAnalyticsAuditHistoryEntityImplFromJson(
            Map<String, dynamic> json) =>
        _$AnalyticsGetAnalyticsAnalyticsAuditHistoryEntityImpl(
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
              .map((e) =>
                  AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntity
                      .fromJson(e as Map<String, dynamic>))
              .toList(),
          userName: json['userName'] as String,
          testLevel: (json['testLevel'] as num).toInt(),
          testName: json['testName'] as String,
        );

Map<String, dynamic>
    _$$AnalyticsGetAnalyticsAnalyticsAuditHistoryEntityImplToJson(
            _$AnalyticsGetAnalyticsAnalyticsAuditHistoryEntityImpl instance) =>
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
          'testLevel': instance.testLevel,
          'testName': instance.testName,
        };

_$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntityImpl
    _$$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntityImplFromJson(
            Map<String, dynamic> json) =>
        _$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntityImpl(
          id: (json['id'] as num).toInt(),
          value: (json['value'] as num).toInt(),
          comment: json['comment'] as String,
          userTestId: (json['userTestId'] as num).toInt(),
          questionId: (json['questionId'] as num).toInt(),
          question:
              AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntity
                  .fromJson(json['question'] as Map<String, dynamic>),
        );

Map<String, dynamic>
    _$$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntityImplToJson(
            _$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsEntityImpl
                instance) =>
        <String, dynamic>{
          'id': instance.id,
          'value': instance.value,
          'comment': instance.comment,
          'userTestId': instance.userTestId,
          'questionId': instance.questionId,
          'question': instance.question,
        };

_$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntityImpl
    _$$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntityImplFromJson(
            Map<String, dynamic> json) =>
        _$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntityImpl(
          id: (json['id'] as num).toInt(),
          value: json['value'] as String,
          type: (json['type'] as num).toInt(),
          level: (json['level'] as num).toInt(),
        );

Map<String, dynamic>
    _$$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntityImplToJson(
            _$AnalyticsGetAnalyticsAnalyticsAuditHistoryResultDetailsQuestionEntityImpl
                instance) =>
        <String, dynamic>{
          'id': instance.id,
          'value': instance.value,
          'type': instance.type,
          'level': instance.level,
        };
