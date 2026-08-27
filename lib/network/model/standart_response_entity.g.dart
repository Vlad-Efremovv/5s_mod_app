// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'standart_response_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$StandartResponseEntityImpl _$$StandartResponseEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$StandartResponseEntityImpl(
      statusCode: (json['statusCode'] as num).toInt(),
      message: json['message'] as String,
    );

Map<String, dynamic> _$$StandartResponseEntityImplToJson(
        _$StandartResponseEntityImpl instance) =>
    <String, dynamic>{
      'statusCode': instance.statusCode,
      'message': instance.message,
    };
