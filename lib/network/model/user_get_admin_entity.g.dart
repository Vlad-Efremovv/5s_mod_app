// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_get_admin_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserGetAdminEntityImpl _$$UserGetAdminEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$UserGetAdminEntityImpl(
      allDivision: (json['allDivision'] as List<dynamic>?)
          ?.map((e) =>
              UserGetAdminAllDivisionEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
      allRole: (json['allRole'] as List<dynamic>?)
          ?.map((e) =>
              UserGetAdminAllRoleEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
      allShift: (json['allShift'] as List<dynamic>?)
          ?.map((e) =>
              UserGetAdminAllShiftEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
      allUses: (json['allUses'] as List<dynamic>?)
          ?.map((e) =>
              UserGetAdminAllUsesEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$UserGetAdminEntityImplToJson(
        _$UserGetAdminEntityImpl instance) =>
    <String, dynamic>{
      'allDivision': instance.allDivision,
      'allRole': instance.allRole,
      'allShift': instance.allShift,
      'allUses': instance.allUses,
    };

_$UserGetAdminAllDivisionEntityImpl
    _$$UserGetAdminAllDivisionEntityImplFromJson(Map<String, dynamic> json) =>
        _$UserGetAdminAllDivisionEntityImpl(
          id: (json['id'] as num).toInt(),
          name: json['name'] as String,
          level: (json['level'] as num).toInt(),
        );

Map<String, dynamic> _$$UserGetAdminAllDivisionEntityImplToJson(
        _$UserGetAdminAllDivisionEntityImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'level': instance.level,
    };

_$UserGetAdminAllRoleEntityImpl _$$UserGetAdminAllRoleEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$UserGetAdminAllRoleEntityImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
    );

Map<String, dynamic> _$$UserGetAdminAllRoleEntityImplToJson(
        _$UserGetAdminAllRoleEntityImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
    };

_$UserGetAdminAllShiftEntityImpl _$$UserGetAdminAllShiftEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$UserGetAdminAllShiftEntityImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
    );

Map<String, dynamic> _$$UserGetAdminAllShiftEntityImplToJson(
        _$UserGetAdminAllShiftEntityImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
    };

_$UserGetAdminAllUsesEntityImpl _$$UserGetAdminAllUsesEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$UserGetAdminAllUsesEntityImpl(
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
      role: UserGetAdminAllUsesRoleEntity.fromJson(
          json['role'] as Map<String, dynamic>),
      division: UserGetAdminAllUsesDivisionEntity.fromJson(
          json['division'] as Map<String, dynamic>),
      shift: UserGetAdminAllUsesShiftEntity.fromJson(
          json['shift'] as Map<String, dynamic>),
      userEmployee: (json['userEmployee'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$$UserGetAdminAllUsesEntityImplToJson(
        _$UserGetAdminAllUsesEntityImpl instance) =>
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
      'role': instance.role,
      'division': instance.division,
      'shift': instance.shift,
      'userEmployee': instance.userEmployee,
    };

_$UserGetAdminAllUsesRoleEntityImpl
    _$$UserGetAdminAllUsesRoleEntityImplFromJson(Map<String, dynamic> json) =>
        _$UserGetAdminAllUsesRoleEntityImpl(
          id: (json['id'] as num).toInt(),
          name: json['name'] as String,
        );

Map<String, dynamic> _$$UserGetAdminAllUsesRoleEntityImplToJson(
        _$UserGetAdminAllUsesRoleEntityImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
    };

_$UserGetAdminAllUsesDivisionEntityImpl
    _$$UserGetAdminAllUsesDivisionEntityImplFromJson(
            Map<String, dynamic> json) =>
        _$UserGetAdminAllUsesDivisionEntityImpl(
          id: (json['id'] as num).toInt(),
          name: json['name'] as String,
          level: (json['level'] as num).toInt(),
        );

Map<String, dynamic> _$$UserGetAdminAllUsesDivisionEntityImplToJson(
        _$UserGetAdminAllUsesDivisionEntityImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'level': instance.level,
    };

_$UserGetAdminAllUsesShiftEntityImpl
    _$$UserGetAdminAllUsesShiftEntityImplFromJson(Map<String, dynamic> json) =>
        _$UserGetAdminAllUsesShiftEntityImpl(
          id: (json['id'] as num).toInt(),
          name: json['name'] as String,
        );

Map<String, dynamic> _$$UserGetAdminAllUsesShiftEntityImplToJson(
        _$UserGetAdminAllUsesShiftEntityImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
    };
