// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance_get_all_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AttendanceGetAllEntityImpl _$$AttendanceGetAllEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$AttendanceGetAllEntityImpl(
      allAttendance: (json['allAttendance'] as List<dynamic>)
          .map((e) => AttendanceGetAllAllAttendanceEntity.fromJson(
              e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$AttendanceGetAllEntityImplToJson(
        _$AttendanceGetAllEntityImpl instance) =>
    <String, dynamic>{
      'allAttendance': instance.allAttendance,
    };

_$AttendanceGetAllAllAttendanceEntityImpl
    _$$AttendanceGetAllAllAttendanceEntityImplFromJson(
            Map<String, dynamic> json) =>
        _$AttendanceGetAllAllAttendanceEntityImpl(
          id: (json['id'] as num).toInt(),
          name: json['name'] as String,
          level: (json['level'] as num).toInt(),
          members: (json['members'] as List<dynamic>)
              .map((e) => AttendanceGetAllAllAttendanceMembersEntity.fromJson(
                  e as Map<String, dynamic>))
              .toList(),
          attendance: (json['attendance'] as List<dynamic>)
              .map((e) =>
                  AttendanceGetAllAllAttendanceAttendanceEntity.fromJson(
                      e as Map<String, dynamic>))
              .toList(),
        );

Map<String, dynamic> _$$AttendanceGetAllAllAttendanceEntityImplToJson(
        _$AttendanceGetAllAllAttendanceEntityImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'level': instance.level,
      'members': instance.members,
      'attendance': instance.attendance,
    };

_$AttendanceGetAllAllAttendanceMembersEntityImpl
    _$$AttendanceGetAllAllAttendanceMembersEntityImplFromJson(
            Map<String, dynamic> json) =>
        _$AttendanceGetAllAllAttendanceMembersEntityImpl(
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

Map<String, dynamic> _$$AttendanceGetAllAllAttendanceMembersEntityImplToJson(
        _$AttendanceGetAllAllAttendanceMembersEntityImpl instance) =>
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

_$AttendanceGetAllAllAttendanceAttendanceEntityImpl
    _$$AttendanceGetAllAllAttendanceAttendanceEntityImplFromJson(
            Map<String, dynamic> json) =>
        _$AttendanceGetAllAllAttendanceAttendanceEntityImpl(
          id: (json['id'] as num).toInt(),
          day: json['day'] as String,
          time: (json['time'] as num).toInt(),
          userGUID: json['userGUID'] as String,
          fullName: json['fullName'] as String,
          userName: json['userName'] as String,
        );

Map<String, dynamic> _$$AttendanceGetAllAllAttendanceAttendanceEntityImplToJson(
        _$AttendanceGetAllAllAttendanceAttendanceEntityImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'day': instance.day,
      'time': instance.time,
      'userGUID': instance.userGUID,
      'fullName': instance.fullName,
      'userName': instance.userName,
    };
