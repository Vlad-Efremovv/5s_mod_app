import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_info_entity.freezed.dart';
part 'user_info_entity.g.dart';

@unfreezed
class UserInfoEntity with _$UserInfoEntity {
  factory UserInfoEntity({
    required UserInfoUserInfoEntity userInfo,
    required List<UserInfoAuditHistoryEntity>? auditHistory,
  }) = _UserInfoEntity;

  factory UserInfoEntity.fromJson(Map<String, dynamic> json) =>
      _$UserInfoEntityFromJson(json);
}

@unfreezed
class UserInfoUserInfoEntity with _$UserInfoUserInfoEntity {
  factory UserInfoUserInfoEntity({
    @JsonKey(name: 'GUID') required String GUID,
    required String userName,
    required String fullName,
    required String snils,
    required UserInfoUserInfoRoleEntity role,
    required UserInfoUserInfoShiftEntity shift,
    required UserInfoUserInfoPositionEntity position,
    required UserInfoUserInfoDivisionEntity division,
    required UserInfoUserInfoMainOrgEntity mainOrg,
    @JsonKey(name: 'app_version') required String appVersion,
  }) = _UserInfoUserInfoEntity;

  factory UserInfoUserInfoEntity.fromJson(Map<String, dynamic> json) =>
      _$UserInfoUserInfoEntityFromJson(json);
}

@unfreezed
class UserInfoUserInfoRoleEntity with _$UserInfoUserInfoRoleEntity {
  factory UserInfoUserInfoRoleEntity({
    required int id,
    required String name,
  }) = _UserInfoUserInfoRoleEntity;

  factory UserInfoUserInfoRoleEntity.fromJson(Map<String, dynamic> json) =>
      _$UserInfoUserInfoRoleEntityFromJson(json);
}

@unfreezed
class UserInfoUserInfoShiftEntity with _$UserInfoUserInfoShiftEntity {
  factory UserInfoUserInfoShiftEntity({
    required int id,
    required String name,
  }) = _UserInfoUserInfoShiftEntity;

  factory UserInfoUserInfoShiftEntity.fromJson(Map<String, dynamic> json) =>
      _$UserInfoUserInfoShiftEntityFromJson(json);
}

@unfreezed
class UserInfoUserInfoPositionEntity with _$UserInfoUserInfoPositionEntity {
  factory UserInfoUserInfoPositionEntity({
    required int id,
    required String name,
  }) = _UserInfoUserInfoPositionEntity;

  factory UserInfoUserInfoPositionEntity.fromJson(Map<String, dynamic> json) =>
      _$UserInfoUserInfoPositionEntityFromJson(json);
}

@unfreezed
class UserInfoUserInfoDivisionEntity with _$UserInfoUserInfoDivisionEntity {
  factory UserInfoUserInfoDivisionEntity({
    required int id,
    required String name,
    required int level,
  }) = _UserInfoUserInfoDivisionEntity;

  factory UserInfoUserInfoDivisionEntity.fromJson(Map<String, dynamic> json) =>
      _$UserInfoUserInfoDivisionEntityFromJson(json);
}

@unfreezed
class UserInfoUserInfoMainOrgEntity with _$UserInfoUserInfoMainOrgEntity {
  factory UserInfoUserInfoMainOrgEntity({
    required int id,
    required String name,
  }) = _UserInfoUserInfoMainOrgEntity;

  factory UserInfoUserInfoMainOrgEntity.fromJson(Map<String, dynamic> json) =>
      _$UserInfoUserInfoMainOrgEntityFromJson(json);
}

@unfreezed
class UserInfoAuditHistoryEntity with _$UserInfoAuditHistoryEntity {
  factory UserInfoAuditHistoryEntity({
    required int id,
    required String createdAt,
    required String? openAt,
    required int resultValue,
    required bool passed,
    required bool audit,
    required int divisionId,
    required String userGUID,
    required String employeeGUID,
    required String testGUID,
    required List<UserInfoAuditHistoryResultDetailsEntity> resultDetails,
    required String userName,
    required int testLevel,
    required String testName,
  }) = _UserInfoAuditHistoryEntity;

  factory UserInfoAuditHistoryEntity.fromJson(Map<String, dynamic> json) =>
      _$UserInfoAuditHistoryEntityFromJson(json);
}

@unfreezed
class UserInfoAuditHistoryResultDetailsEntity
    with _$UserInfoAuditHistoryResultDetailsEntity {
  factory UserInfoAuditHistoryResultDetailsEntity({
    required int id,
    required int value,
    required String comment,
    required int userTestId,
    required int questionId,
    required UserInfoAuditHistoryResultDetailsQuestionEntity question,
  }) = _UserInfoAuditHistoryResultDetailsEntity;

  factory UserInfoAuditHistoryResultDetailsEntity.fromJson(
          Map<String, dynamic> json) =>
      _$UserInfoAuditHistoryResultDetailsEntityFromJson(json);
}

@unfreezed
class UserInfoAuditHistoryResultDetailsQuestionEntity
    with _$UserInfoAuditHistoryResultDetailsQuestionEntity {
  factory UserInfoAuditHistoryResultDetailsQuestionEntity({
    required int id,
    required String value,
    required int type,
    required int level,
  }) = _UserInfoAuditHistoryResultDetailsQuestionEntity;

  factory UserInfoAuditHistoryResultDetailsQuestionEntity.fromJson(
          Map<String, dynamic> json) =>
      _$UserInfoAuditHistoryResultDetailsQuestionEntityFromJson(json);
}
