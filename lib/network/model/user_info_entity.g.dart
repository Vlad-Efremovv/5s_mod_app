// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_info_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserInfoEntityImpl _$$UserInfoEntityImplFromJson(Map<String, dynamic> json) =>
    _$UserInfoEntityImpl(
      userInfo: UserInfoUserInfoEntity.fromJson(
          json['userInfo'] as Map<String, dynamic>),
      auditHistory: (json['auditHistory'] as List<dynamic>?)
          ?.map((e) =>
              UserInfoAuditHistoryEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$UserInfoEntityImplToJson(
        _$UserInfoEntityImpl instance) =>
    <String, dynamic>{
      'userInfo': instance.userInfo,
      'auditHistory': instance.auditHistory,
    };

_$UserInfoUserInfoEntityImpl _$$UserInfoUserInfoEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$UserInfoUserInfoEntityImpl(
      GUID: json['GUID'] as String,
      userName: json['userName'] as String,
      fullName: json['fullName'] as String,
      snils: json['snils'] as String,
      role: UserInfoUserInfoRoleEntity.fromJson(
          json['role'] as Map<String, dynamic>),
      shift: UserInfoUserInfoShiftEntity.fromJson(
          json['shift'] as Map<String, dynamic>),
      position: UserInfoUserInfoPositionEntity.fromJson(
          json['position'] as Map<String, dynamic>),
      division: UserInfoUserInfoDivisionEntity.fromJson(
          json['division'] as Map<String, dynamic>),
      mainOrg: UserInfoUserInfoMainOrgEntity.fromJson(
          json['mainOrg'] as Map<String, dynamic>),
      appVersion: json['app_version'] as String,
    );

Map<String, dynamic> _$$UserInfoUserInfoEntityImplToJson(
        _$UserInfoUserInfoEntityImpl instance) =>
    <String, dynamic>{
      'GUID': instance.GUID,
      'userName': instance.userName,
      'fullName': instance.fullName,
      'snils': instance.snils,
      'role': instance.role,
      'shift': instance.shift,
      'position': instance.position,
      'division': instance.division,
      'mainOrg': instance.mainOrg,
      'app_version': instance.appVersion,
    };

_$UserInfoUserInfoRoleEntityImpl _$$UserInfoUserInfoRoleEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$UserInfoUserInfoRoleEntityImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
    );

Map<String, dynamic> _$$UserInfoUserInfoRoleEntityImplToJson(
        _$UserInfoUserInfoRoleEntityImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
    };

_$UserInfoUserInfoShiftEntityImpl _$$UserInfoUserInfoShiftEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$UserInfoUserInfoShiftEntityImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
    );

Map<String, dynamic> _$$UserInfoUserInfoShiftEntityImplToJson(
        _$UserInfoUserInfoShiftEntityImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
    };

_$UserInfoUserInfoPositionEntityImpl
    _$$UserInfoUserInfoPositionEntityImplFromJson(Map<String, dynamic> json) =>
        _$UserInfoUserInfoPositionEntityImpl(
          id: (json['id'] as num).toInt(),
          name: json['name'] as String,
        );

Map<String, dynamic> _$$UserInfoUserInfoPositionEntityImplToJson(
        _$UserInfoUserInfoPositionEntityImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
    };

_$UserInfoUserInfoDivisionEntityImpl
    _$$UserInfoUserInfoDivisionEntityImplFromJson(Map<String, dynamic> json) =>
        _$UserInfoUserInfoDivisionEntityImpl(
          id: (json['id'] as num).toInt(),
          name: json['name'] as String,
          level: (json['level'] as num).toInt(),
        );

Map<String, dynamic> _$$UserInfoUserInfoDivisionEntityImplToJson(
        _$UserInfoUserInfoDivisionEntityImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'level': instance.level,
    };

_$UserInfoUserInfoMainOrgEntityImpl
    _$$UserInfoUserInfoMainOrgEntityImplFromJson(Map<String, dynamic> json) =>
        _$UserInfoUserInfoMainOrgEntityImpl(
          id: (json['id'] as num).toInt(),
          name: json['name'] as String,
        );

Map<String, dynamic> _$$UserInfoUserInfoMainOrgEntityImplToJson(
        _$UserInfoUserInfoMainOrgEntityImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
    };

_$UserInfoAuditHistoryEntityImpl _$$UserInfoAuditHistoryEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$UserInfoAuditHistoryEntityImpl(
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
          .map((e) => UserInfoAuditHistoryResultDetailsEntity.fromJson(
              e as Map<String, dynamic>))
          .toList(),
      userName: json['userName'] as String,
      testLevel: (json['testLevel'] as num).toInt(),
      testName: json['testName'] as String,
    );

Map<String, dynamic> _$$UserInfoAuditHistoryEntityImplToJson(
        _$UserInfoAuditHistoryEntityImpl instance) =>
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

_$UserInfoAuditHistoryResultDetailsEntityImpl
    _$$UserInfoAuditHistoryResultDetailsEntityImplFromJson(
            Map<String, dynamic> json) =>
        _$UserInfoAuditHistoryResultDetailsEntityImpl(
          id: (json['id'] as num).toInt(),
          value: (json['value'] as num).toInt(),
          comment: json['comment'] as String,
          userTestId: (json['userTestId'] as num).toInt(),
          questionId: (json['questionId'] as num).toInt(),
          question: UserInfoAuditHistoryResultDetailsQuestionEntity.fromJson(
              json['question'] as Map<String, dynamic>),
        );

Map<String, dynamic> _$$UserInfoAuditHistoryResultDetailsEntityImplToJson(
        _$UserInfoAuditHistoryResultDetailsEntityImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'value': instance.value,
      'comment': instance.comment,
      'userTestId': instance.userTestId,
      'questionId': instance.questionId,
      'question': instance.question,
    };

_$UserInfoAuditHistoryResultDetailsQuestionEntityImpl
    _$$UserInfoAuditHistoryResultDetailsQuestionEntityImplFromJson(
            Map<String, dynamic> json) =>
        _$UserInfoAuditHistoryResultDetailsQuestionEntityImpl(
          id: (json['id'] as num).toInt(),
          value: json['value'] as String,
          type: (json['type'] as num).toInt(),
          level: (json['level'] as num).toInt(),
        );

Map<String, dynamic>
    _$$UserInfoAuditHistoryResultDetailsQuestionEntityImplToJson(
            _$UserInfoAuditHistoryResultDetailsQuestionEntityImpl instance) =>
        <String, dynamic>{
          'id': instance.id,
          'value': instance.value,
          'type': instance.type,
          'level': instance.level,
        };
