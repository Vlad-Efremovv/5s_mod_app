// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audit_get_self_audits_and_passed_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AuditGetSelfAuditsAndPassedEntityImpl
    _$$AuditGetSelfAuditsAndPassedEntityImplFromJson(
            Map<String, dynamic> json) =>
        _$AuditGetSelfAuditsAndPassedEntityImpl(
          masterSelfAudit: (json['masterSelfAudit'] as List<dynamic>?)
              ?.map((e) =>
                  AuditGetSelfAuditsAndPassedMasterSelfAuditEntity.fromJson(
                      e as Map<String, dynamic>))
              .toList(),
          assignedSelfAudit: (json['assignedSelfAudit'] as List<dynamic>?)
              ?.map((e) =>
                  AuditGetSelfAuditsAndPassedAssignedSelfAuditEntity.fromJson(
                      e as Map<String, dynamic>))
              .toList(),
          passedSelfAudit: (json['passedSelfAudit'] as List<dynamic>?)
              ?.map((e) =>
                  AuditGetSelfAuditsAndPassedPassedSelfAuditEntity.fromJson(
                      e as Map<String, dynamic>))
              .toList(),
          allSelfAudit: (json['allSelfAudit'] as List<dynamic>?)
              ?.map((e) =>
                  AuditGetSelfAuditsAndPassedAllSelfAuditEntity.fromJson(
                      e as Map<String, dynamic>))
              .toList(),
          employee: (json['employee'] as List<dynamic>?)
              ?.map((e) => AuditGetSelfAuditsAndPassedEmployeeEntity.fromJson(
                  e as Map<String, dynamic>))
              .toList(),
          employeeAssign: (json['employeeAssign'] as List<dynamic>?)
              ?.map((e) =>
                  AuditGetSelfAuditsAndPassedEmployeeAssignEntity.fromJson(
                      e as Map<String, dynamic>))
              .toList(),
          employeeDone: (json['employeeDone'] as List<dynamic>?)
              ?.map((e) =>
                  AuditGetSelfAuditsAndPassedEmployeeDoneEntity.fromJson(
                      e as Map<String, dynamic>))
              .toList(),
        );

Map<String, dynamic> _$$AuditGetSelfAuditsAndPassedEntityImplToJson(
        _$AuditGetSelfAuditsAndPassedEntityImpl instance) =>
    <String, dynamic>{
      'masterSelfAudit': instance.masterSelfAudit,
      'assignedSelfAudit': instance.assignedSelfAudit,
      'passedSelfAudit': instance.passedSelfAudit,
      'allSelfAudit': instance.allSelfAudit,
      'employee': instance.employee,
      'employeeAssign': instance.employeeAssign,
      'employeeDone': instance.employeeDone,
    };

_$AuditGetSelfAuditsAndPassedMasterSelfAuditEntityImpl
    _$$AuditGetSelfAuditsAndPassedMasterSelfAuditEntityImplFromJson(
            Map<String, dynamic> json) =>
        _$AuditGetSelfAuditsAndPassedMasterSelfAuditEntityImpl(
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
          resultDetails: json['resultDetails'] as List<dynamic>,
          userName: json['userName'] as String,
          testLevel: (json['testLevel'] as num).toInt(),
          testName: json['testName'] as String,
        );

Map<String, dynamic>
    _$$AuditGetSelfAuditsAndPassedMasterSelfAuditEntityImplToJson(
            _$AuditGetSelfAuditsAndPassedMasterSelfAuditEntityImpl instance) =>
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
          'testLevel': instance.testLevel,
          'testName': instance.testName,
        };

_$AuditGetSelfAuditsAndPassedAssignedSelfAuditEntityImpl
    _$$AuditGetSelfAuditsAndPassedAssignedSelfAuditEntityImplFromJson(
            Map<String, dynamic> json) =>
        _$AuditGetSelfAuditsAndPassedAssignedSelfAuditEntityImpl(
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
          resultDetails: json['resultDetails'] as List<dynamic>,
          userName: json['userName'] as String,
          employeeName: json['employeeName'] as String,
          testLevel: (json['testLevel'] as num).toInt(),
          testName: json['testName'] as String,
        );

Map<String,
    dynamic> _$$AuditGetSelfAuditsAndPassedAssignedSelfAuditEntityImplToJson(
        _$AuditGetSelfAuditsAndPassedAssignedSelfAuditEntityImpl instance) =>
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
    };

_$AuditGetSelfAuditsAndPassedPassedSelfAuditEntityImpl
    _$$AuditGetSelfAuditsAndPassedPassedSelfAuditEntityImplFromJson(
            Map<String, dynamic> json) =>
        _$AuditGetSelfAuditsAndPassedPassedSelfAuditEntityImpl(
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
                  AuditGetSelfAuditsAndPassedPassedSelfAuditResultDetailsEntity
                      .fromJson(e as Map<String, dynamic>))
              .toList(),
          userName: json['userName'] as String,
          employeeName: json['employeeName'] as String,
          testLevel: (json['testLevel'] as num).toInt(),
          testName: json['testName'] as String,
        );

Map<String, dynamic>
    _$$AuditGetSelfAuditsAndPassedPassedSelfAuditEntityImplToJson(
            _$AuditGetSelfAuditsAndPassedPassedSelfAuditEntityImpl instance) =>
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
        };

_$AuditGetSelfAuditsAndPassedPassedSelfAuditResultDetailsEntityImpl
    _$$AuditGetSelfAuditsAndPassedPassedSelfAuditResultDetailsEntityImplFromJson(
            Map<String, dynamic> json) =>
        _$AuditGetSelfAuditsAndPassedPassedSelfAuditResultDetailsEntityImpl(
          id: (json['id'] as num).toInt(),
          value: (json['value'] as num).toInt(),
          comment: json['comment'] as String,
          userTestId: (json['userTestId'] as num).toInt(),
          questionId: (json['questionId'] as num).toInt(),
          question:
              AuditGetSelfAuditsAndPassedPassedSelfAuditResultDetailsQuestionEntity
                  .fromJson(json['question'] as Map<String, dynamic>),
        );

Map<String, dynamic>
    _$$AuditGetSelfAuditsAndPassedPassedSelfAuditResultDetailsEntityImplToJson(
            _$AuditGetSelfAuditsAndPassedPassedSelfAuditResultDetailsEntityImpl
                instance) =>
        <String, dynamic>{
          'id': instance.id,
          'value': instance.value,
          'comment': instance.comment,
          'userTestId': instance.userTestId,
          'questionId': instance.questionId,
          'question': instance.question,
        };

_$AuditGetSelfAuditsAndPassedPassedSelfAuditResultDetailsQuestionEntityImpl
    _$$AuditGetSelfAuditsAndPassedPassedSelfAuditResultDetailsQuestionEntityImplFromJson(
            Map<String, dynamic> json) =>
        _$AuditGetSelfAuditsAndPassedPassedSelfAuditResultDetailsQuestionEntityImpl(
          id: (json['id'] as num).toInt(),
          value: json['value'] as String,
          type: (json['type'] as num).toInt(),
          level: (json['level'] as num).toInt(),
        );

Map<String, dynamic>
    _$$AuditGetSelfAuditsAndPassedPassedSelfAuditResultDetailsQuestionEntityImplToJson(
            _$AuditGetSelfAuditsAndPassedPassedSelfAuditResultDetailsQuestionEntityImpl
                instance) =>
        <String, dynamic>{
          'id': instance.id,
          'value': instance.value,
          'type': instance.type,
          'level': instance.level,
        };

_$AuditGetSelfAuditsAndPassedAllSelfAuditEntityImpl
    _$$AuditGetSelfAuditsAndPassedAllSelfAuditEntityImplFromJson(
            Map<String, dynamic> json) =>
        _$AuditGetSelfAuditsAndPassedAllSelfAuditEntityImpl(
          testName: json['testName'] as String,
          testLevel: (json['testLevel'] as num).toInt(),
          testGUID: json['testGUID'] as String,
        );

Map<String, dynamic> _$$AuditGetSelfAuditsAndPassedAllSelfAuditEntityImplToJson(
        _$AuditGetSelfAuditsAndPassedAllSelfAuditEntityImpl instance) =>
    <String, dynamic>{
      'testName': instance.testName,
      'testLevel': instance.testLevel,
      'testGUID': instance.testGUID,
    };

_$AuditGetSelfAuditsAndPassedEmployeeEntityImpl
    _$$AuditGetSelfAuditsAndPassedEmployeeEntityImplFromJson(
            Map<String, dynamic> json) =>
        _$AuditGetSelfAuditsAndPassedEmployeeEntityImpl(
          id: (json['id'] as num).toInt(),
          userGUID: json['userGUID'] as String,
          employeeGUID: json['employeeGUID'] as String,
          fullName: json['fullName'] as String,
          position: json['position'] as String,
          roleName: json['roleName'] as String,
        );

Map<String, dynamic> _$$AuditGetSelfAuditsAndPassedEmployeeEntityImplToJson(
        _$AuditGetSelfAuditsAndPassedEmployeeEntityImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userGUID': instance.userGUID,
      'employeeGUID': instance.employeeGUID,
      'fullName': instance.fullName,
      'position': instance.position,
      'roleName': instance.roleName,
    };

_$AuditGetSelfAuditsAndPassedEmployeeAssignEntityImpl
    _$$AuditGetSelfAuditsAndPassedEmployeeAssignEntityImplFromJson(
            Map<String, dynamic> json) =>
        _$AuditGetSelfAuditsAndPassedEmployeeAssignEntityImpl(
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
          resultDetails: json['resultDetails'] as List<dynamic>,
          userName: json['userName'] as String,
          employeeName: json['employeeName'] as String,
          testLevel: (json['testLevel'] as num).toInt(),
          testName: json['testName'] as String,
        );

Map<String, dynamic>
    _$$AuditGetSelfAuditsAndPassedEmployeeAssignEntityImplToJson(
            _$AuditGetSelfAuditsAndPassedEmployeeAssignEntityImpl instance) =>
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
        };

_$AuditGetSelfAuditsAndPassedEmployeeDoneEntityImpl
    _$$AuditGetSelfAuditsAndPassedEmployeeDoneEntityImplFromJson(
            Map<String, dynamic> json) =>
        _$AuditGetSelfAuditsAndPassedEmployeeDoneEntityImpl(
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
                  AuditGetSelfAuditsAndPassedEmployeeDoneResultDetailsEntity
                      .fromJson(e as Map<String, dynamic>))
              .toList(),
          userName: json['userName'] as String,
          employeeName: json['employeeName'] as String,
          testLevel: (json['testLevel'] as num).toInt(),
          testName: json['testName'] as String,
        );

Map<String, dynamic> _$$AuditGetSelfAuditsAndPassedEmployeeDoneEntityImplToJson(
        _$AuditGetSelfAuditsAndPassedEmployeeDoneEntityImpl instance) =>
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
    };

_$AuditGetSelfAuditsAndPassedEmployeeDoneResultDetailsEntityImpl
    _$$AuditGetSelfAuditsAndPassedEmployeeDoneResultDetailsEntityImplFromJson(
            Map<String, dynamic> json) =>
        _$AuditGetSelfAuditsAndPassedEmployeeDoneResultDetailsEntityImpl(
          id: (json['id'] as num).toInt(),
          value: (json['value'] as num).toInt(),
          comment: json['comment'] as String,
          userTestId: (json['userTestId'] as num).toInt(),
          questionId: (json['questionId'] as num).toInt(),
          question:
              AuditGetSelfAuditsAndPassedEmployeeDoneResultDetailsQuestionEntity
                  .fromJson(json['question'] as Map<String, dynamic>),
        );

Map<String, dynamic>
    _$$AuditGetSelfAuditsAndPassedEmployeeDoneResultDetailsEntityImplToJson(
            _$AuditGetSelfAuditsAndPassedEmployeeDoneResultDetailsEntityImpl
                instance) =>
        <String, dynamic>{
          'id': instance.id,
          'value': instance.value,
          'comment': instance.comment,
          'userTestId': instance.userTestId,
          'questionId': instance.questionId,
          'question': instance.question,
        };

_$AuditGetSelfAuditsAndPassedEmployeeDoneResultDetailsQuestionEntityImpl
    _$$AuditGetSelfAuditsAndPassedEmployeeDoneResultDetailsQuestionEntityImplFromJson(
            Map<String, dynamic> json) =>
        _$AuditGetSelfAuditsAndPassedEmployeeDoneResultDetailsQuestionEntityImpl(
          id: (json['id'] as num).toInt(),
          value: json['value'] as String,
          type: (json['type'] as num).toInt(),
          level: (json['level'] as num).toInt(),
        );

Map<String, dynamic>
    _$$AuditGetSelfAuditsAndPassedEmployeeDoneResultDetailsQuestionEntityImplToJson(
            _$AuditGetSelfAuditsAndPassedEmployeeDoneResultDetailsQuestionEntityImpl
                instance) =>
        <String, dynamic>{
          'id': instance.id,
          'value': instance.value,
          'type': instance.type,
          'level': instance.level,
        };
