import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_commit_sms_code_entity.freezed.dart';
part 'auth_commit_sms_code_entity.g.dart';

@unfreezed
class AuthCommitSmsCodeEntity with _$AuthCommitSmsCodeEntity {
  factory AuthCommitSmsCodeEntity({
    @JsonKey(name: 'GUID') required String GUID,
    required String accessToken,
    required String refreshToken,
  }) = _AuthCommitSmsCodeEntity;

  factory AuthCommitSmsCodeEntity.fromJson(Map<String, dynamic> json) =>
      _$AuthCommitSmsCodeEntityFromJson(json);
}
