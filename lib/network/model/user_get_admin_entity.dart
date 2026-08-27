import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_get_admin_entity.freezed.dart';
part 'user_get_admin_entity.g.dart';

@unfreezed
class UserGetAdminEntity with _$UserGetAdminEntity {
  factory UserGetAdminEntity({
    required List<UserGetAdminAllDivisionEntity>? allDivision,
    required List<UserGetAdminAllRoleEntity>? allRole,
    required List<UserGetAdminAllShiftEntity>? allShift,
    required List<UserGetAdminAllUsesEntity>? allUses,
  }) = _UserGetAdminEntity;

  factory UserGetAdminEntity.fromJson(Map<String, dynamic> json) =>
      _$UserGetAdminEntityFromJson(json);
}

@unfreezed
class UserGetAdminAllDivisionEntity with _$UserGetAdminAllDivisionEntity {
  factory UserGetAdminAllDivisionEntity({
    required int id,
    required String name,
    required int level,
  }) = _UserGetAdminAllDivisionEntity;

  factory UserGetAdminAllDivisionEntity.fromJson(Map<String, dynamic> json) =>
      _$UserGetAdminAllDivisionEntityFromJson(json);
}

@unfreezed
class UserGetAdminAllRoleEntity with _$UserGetAdminAllRoleEntity {
  factory UserGetAdminAllRoleEntity({
    required int id,
    required String name,
  }) = _UserGetAdminAllRoleEntity;

  factory UserGetAdminAllRoleEntity.fromJson(Map<String, dynamic> json) =>
      _$UserGetAdminAllRoleEntityFromJson(json);
}

@unfreezed
class UserGetAdminAllShiftEntity with _$UserGetAdminAllShiftEntity {
  factory UserGetAdminAllShiftEntity({
    required int id,
    required String name,
  }) = _UserGetAdminAllShiftEntity;

  factory UserGetAdminAllShiftEntity.fromJson(Map<String, dynamic> json) =>
      _$UserGetAdminAllShiftEntityFromJson(json);
}

@unfreezed
class UserGetAdminAllUsesEntity with _$UserGetAdminAllUsesEntity {
  factory UserGetAdminAllUsesEntity({
    @JsonKey(name: 'GUID') required String GUID,
    required String createdAt,
    required String updatedAt,
    required String userName,
    required String fullName,
    required String snils,
    required int roleId,
    required int shiftId,
    required int divisionId,
    required int mainOrgId,
    required int positionId,
    required UserGetAdminAllUsesRoleEntity role,
    required UserGetAdminAllUsesDivisionEntity division,
    required UserGetAdminAllUsesShiftEntity shift,
    required List<String> userEmployee,
  }) = _UserGetAdminAllUsesEntity;

  factory UserGetAdminAllUsesEntity.fromJson(Map<String, dynamic> json) =>
      _$UserGetAdminAllUsesEntityFromJson(json);
}

@unfreezed
class UserGetAdminAllUsesRoleEntity with _$UserGetAdminAllUsesRoleEntity {
  factory UserGetAdminAllUsesRoleEntity({
    required int id,
    required String name,
  }) = _UserGetAdminAllUsesRoleEntity;

  factory UserGetAdminAllUsesRoleEntity.fromJson(Map<String, dynamic> json) =>
      _$UserGetAdminAllUsesRoleEntityFromJson(json);
}

@unfreezed
class UserGetAdminAllUsesDivisionEntity
    with _$UserGetAdminAllUsesDivisionEntity {
  factory UserGetAdminAllUsesDivisionEntity({
    required int id,
    required String name,
    required int level,
  }) = _UserGetAdminAllUsesDivisionEntity;

  factory UserGetAdminAllUsesDivisionEntity.fromJson(
          Map<String, dynamic> json) =>
      _$UserGetAdminAllUsesDivisionEntityFromJson(json);
}

@unfreezed
class UserGetAdminAllUsesShiftEntity with _$UserGetAdminAllUsesShiftEntity {
  factory UserGetAdminAllUsesShiftEntity({
    required int id,
    required String name,
  }) = _UserGetAdminAllUsesShiftEntity;

  factory UserGetAdminAllUsesShiftEntity.fromJson(Map<String, dynamic> json) =>
      _$UserGetAdminAllUsesShiftEntityFromJson(json);
}
