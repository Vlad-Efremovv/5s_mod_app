import 'package:freezed_annotation/freezed_annotation.dart';

part 'attendance_get_all_entity.freezed.dart';

part 'attendance_get_all_entity.g.dart';

@unfreezed
class AttendanceGetAllEntity with _$AttendanceGetAllEntity {
  factory AttendanceGetAllEntity({
    required List<AttendanceGetAllAllAttendanceEntity> allAttendance,
  }) = _AttendanceGetAllEntity;

  factory AttendanceGetAllEntity.fromJson(Map<String, dynamic> json) =>
      _$AttendanceGetAllEntityFromJson(json);
}

@unfreezed
class AttendanceGetAllAllAttendanceEntity
    with _$AttendanceGetAllAllAttendanceEntity {
  factory AttendanceGetAllAllAttendanceEntity({
    required int id,
    required String name,
    required int level,
    required List<AttendanceGetAllAllAttendanceMembersEntity> members,
    required List<AttendanceGetAllAllAttendanceAttendanceEntity> attendance,
  }) = _AttendanceGetAllAllAttendanceEntity;

  factory AttendanceGetAllAllAttendanceEntity.fromJson(
          Map<String, dynamic> json) =>
      _$AttendanceGetAllAllAttendanceEntityFromJson(json);
}

@unfreezed
class AttendanceGetAllAllAttendanceMembersEntity
    with _$AttendanceGetAllAllAttendanceMembersEntity {
  factory AttendanceGetAllAllAttendanceMembersEntity({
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
  }) = _AttendanceGetAllAllAttendanceMembersEntity;

  factory AttendanceGetAllAllAttendanceMembersEntity.fromJson(
          Map<String, dynamic> json) =>
      _$AttendanceGetAllAllAttendanceMembersEntityFromJson(json);
}

@unfreezed
class AttendanceGetAllAllAttendanceAttendanceEntity
    with _$AttendanceGetAllAllAttendanceAttendanceEntity {
  factory AttendanceGetAllAllAttendanceAttendanceEntity({
    required int id,
    required String day,
    required int time,
    required String userGUID,
    required String fullName,
    required String userName,
  }) = _AttendanceGetAllAllAttendanceAttendanceEntity;

  factory AttendanceGetAllAllAttendanceAttendanceEntity.fromJson(
          Map<String, dynamic> json) =>
      _$AttendanceGetAllAllAttendanceAttendanceEntityFromJson(json);
}
