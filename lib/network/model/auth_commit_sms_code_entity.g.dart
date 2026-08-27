// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_commit_sms_code_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AuthCommitSmsCodeEntityImpl _$$AuthCommitSmsCodeEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$AuthCommitSmsCodeEntityImpl(
      GUID: json['GUID'] as String,
      accessToken: json['accessToken'] as String,
      refreshToken: json['refreshToken'] as String,
    );

Map<String, dynamic> _$$AuthCommitSmsCodeEntityImplToJson(
        _$AuthCommitSmsCodeEntityImpl instance) =>
    <String, dynamic>{
      'GUID': instance.GUID,
      'accessToken': instance.accessToken,
      'refreshToken': instance.refreshToken,
    };
