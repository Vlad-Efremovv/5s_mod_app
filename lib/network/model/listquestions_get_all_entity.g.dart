// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'listquestions_get_all_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ListquestionsGetAllEntityImpl _$$ListquestionsGetAllEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$ListquestionsGetAllEntityImpl(
      allQuestions: (json['allQuestions'] as List<dynamic>?)
          ?.map((e) => ListquestionsGetAllAllQuestionsEntity.fromJson(
              e as Map<String, dynamic>))
          .toList(),
      allUser: (json['allUser'] as List<dynamic>?)
          ?.map((e) => ListquestionsGetAllAllUserEntity.fromJson(
              e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$ListquestionsGetAllEntityImplToJson(
        _$ListquestionsGetAllEntityImpl instance) =>
    <String, dynamic>{
      'allQuestions': instance.allQuestions,
      'allUser': instance.allUser,
    };

_$ListquestionsGetAllAllQuestionsEntityImpl
    _$$ListquestionsGetAllAllQuestionsEntityImplFromJson(
            Map<String, dynamic> json) =>
        _$ListquestionsGetAllAllQuestionsEntityImpl(
          GUID: json['GUID'] as String,
          subject: json['subject'] as String,
          proposal: json['proposal'] as String,
          comment: json['comment'] as String?,
          createdAt: json['createdAt'] as String,
          status: (json['status'] as num).toInt(),
          userGUID: json['userGUID'] as String,
          employeeGUID: json['employeeGUID'] as String?,
          user: ListquestionsGetAllAllQuestionsUserEntity.fromJson(
              json['user'] as Map<String, dynamic>),
          employee: json['employee'] == null
              ? null
              : ListquestionsGetAllAllQuestionsEmployeeEntity.fromJson(
                  json['employee'] as Map<String, dynamic>),
          files:
              (json['files'] as List<dynamic>).map((e) => e as String).toList(),
        );

Map<String, dynamic> _$$ListquestionsGetAllAllQuestionsEntityImplToJson(
        _$ListquestionsGetAllAllQuestionsEntityImpl instance) =>
    <String, dynamic>{
      'GUID': instance.GUID,
      'subject': instance.subject,
      'proposal': instance.proposal,
      'comment': instance.comment,
      'createdAt': instance.createdAt,
      'status': instance.status,
      'userGUID': instance.userGUID,
      'employeeGUID': instance.employeeGUID,
      'user': instance.user,
      'employee': instance.employee,
      'files': instance.files,
    };

_$ListquestionsGetAllAllQuestionsUserEntityImpl
    _$$ListquestionsGetAllAllQuestionsUserEntityImplFromJson(
            Map<String, dynamic> json) =>
        _$ListquestionsGetAllAllQuestionsUserEntityImpl(
          GUID: json['GUID'] as String,
          createdAt: json['createdAt'] as String,
          updatedAt: json['updatedAt'] as String,
          userName: json['userName'] as String,
          fullName: json['fullName'] as String,
          snils: json['snils'] as String,
          roleId: (json['roleId'] as num).toInt(),
          shiftId: (json['shiftId'] as num).toInt(),
          divisionId: (json['divisionId'] as num).toInt(),
          mainOrgId: (json['mainOrgId'] as num).toInt(),
          positionId: (json['positionId'] as num).toInt(),
        );

Map<String, dynamic> _$$ListquestionsGetAllAllQuestionsUserEntityImplToJson(
        _$ListquestionsGetAllAllQuestionsUserEntityImpl instance) =>
    <String, dynamic>{
      'GUID': instance.GUID,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
      'userName': instance.userName,
      'fullName': instance.fullName,
      'snils': instance.snils,
      'roleId': instance.roleId,
      'shiftId': instance.shiftId,
      'divisionId': instance.divisionId,
      'mainOrgId': instance.mainOrgId,
      'positionId': instance.positionId,
    };

_$ListquestionsGetAllAllQuestionsEmployeeEntityImpl
    _$$ListquestionsGetAllAllQuestionsEmployeeEntityImplFromJson(
            Map<String, dynamic> json) =>
        _$ListquestionsGetAllAllQuestionsEmployeeEntityImpl(
          GUID: json['GUID'] as String,
          createdAt: json['createdAt'] as String,
          updatedAt: json['updatedAt'] as String,
          userName: json['userName'] as String,
          fullName: json['fullName'] as String,
          snils: json['snils'] as String,
          roleId: (json['roleId'] as num).toInt(),
          shiftId: (json['shiftId'] as num).toInt(),
          divisionId: (json['divisionId'] as num).toInt(),
          mainOrgId: (json['mainOrgId'] as num).toInt(),
          positionId: (json['positionId'] as num).toInt(),
        );

Map<String, dynamic> _$$ListquestionsGetAllAllQuestionsEmployeeEntityImplToJson(
        _$ListquestionsGetAllAllQuestionsEmployeeEntityImpl instance) =>
    <String, dynamic>{
      'GUID': instance.GUID,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
      'userName': instance.userName,
      'fullName': instance.fullName,
      'snils': instance.snils,
      'roleId': instance.roleId,
      'shiftId': instance.shiftId,
      'divisionId': instance.divisionId,
      'mainOrgId': instance.mainOrgId,
      'positionId': instance.positionId,
    };

_$ListquestionsGetAllAllUserEntityImpl
    _$$ListquestionsGetAllAllUserEntityImplFromJson(
            Map<String, dynamic> json) =>
        _$ListquestionsGetAllAllUserEntityImpl(
          GUID: json['GUID'] as String,
          createdAt: json['createdAt'] as String,
          updatedAt: json['updatedAt'] as String,
          userName: json['userName'] as String,
          fullName: json['fullName'] as String,
          snils: json['snils'] as String,
          roleId: (json['roleId'] as num).toInt(),
          shiftId: (json['shiftId'] as num).toInt(),
          divisionId: (json['divisionId'] as num).toInt(),
          mainOrgId: (json['mainOrgId'] as num).toInt(),
          positionId: (json['positionId'] as num).toInt(),
          division: ListquestionsGetAllAllUserDivisionEntity.fromJson(
              json['division'] as Map<String, dynamic>),
          shift: ListquestionsGetAllAllUserShiftEntity.fromJson(
              json['shift'] as Map<String, dynamic>),
        );

Map<String, dynamic> _$$ListquestionsGetAllAllUserEntityImplToJson(
        _$ListquestionsGetAllAllUserEntityImpl instance) =>
    <String, dynamic>{
      'GUID': instance.GUID,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
      'userName': instance.userName,
      'fullName': instance.fullName,
      'snils': instance.snils,
      'roleId': instance.roleId,
      'shiftId': instance.shiftId,
      'divisionId': instance.divisionId,
      'mainOrgId': instance.mainOrgId,
      'positionId': instance.positionId,
      'division': instance.division,
      'shift': instance.shift,
    };

_$ListquestionsGetAllAllUserDivisionEntityImpl
    _$$ListquestionsGetAllAllUserDivisionEntityImplFromJson(
            Map<String, dynamic> json) =>
        _$ListquestionsGetAllAllUserDivisionEntityImpl(
          id: (json['id'] as num).toInt(),
          name: json['name'] as String,
          level: (json['level'] as num).toInt(),
        );

Map<String, dynamic> _$$ListquestionsGetAllAllUserDivisionEntityImplToJson(
        _$ListquestionsGetAllAllUserDivisionEntityImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'level': instance.level,
    };

_$ListquestionsGetAllAllUserShiftEntityImpl
    _$$ListquestionsGetAllAllUserShiftEntityImplFromJson(
            Map<String, dynamic> json) =>
        _$ListquestionsGetAllAllUserShiftEntityImpl(
          id: (json['id'] as num).toInt(),
          name: json['name'] as String,
        );

Map<String, dynamic> _$$ListquestionsGetAllAllUserShiftEntityImplToJson(
        _$ListquestionsGetAllAllUserShiftEntityImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
    };
