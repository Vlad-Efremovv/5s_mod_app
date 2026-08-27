// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'listquestions_download_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ListquestionsDownloadEntityImpl _$$ListquestionsDownloadEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$ListquestionsDownloadEntityImpl(
      fieldname: json['fieldname'] as String,
      originalname: json['originalname'] as String,
      encoding: json['encoding'] as String,
      mimetype: json['mimetype'] as String,
      buffer: ListquestionsDownloadBufferEntity.fromJson(
          json['buffer'] as Map<String, dynamic>),
      size: (json['size'] as num).toInt(),
    );

Map<String, dynamic> _$$ListquestionsDownloadEntityImplToJson(
        _$ListquestionsDownloadEntityImpl instance) =>
    <String, dynamic>{
      'fieldname': instance.fieldname,
      'originalname': instance.originalname,
      'encoding': instance.encoding,
      'mimetype': instance.mimetype,
      'buffer': instance.buffer,
      'size': instance.size,
    };

_$ListquestionsDownloadBufferEntityImpl
    _$$ListquestionsDownloadBufferEntityImplFromJson(
            Map<String, dynamic> json) =>
        _$ListquestionsDownloadBufferEntityImpl(
          type: json['type'] as String,
          data: (json['data'] as List<dynamic>)
              .map((e) => (e as num).toInt())
              .toList(),
        );

Map<String, dynamic> _$$ListquestionsDownloadBufferEntityImplToJson(
        _$ListquestionsDownloadBufferEntityImpl instance) =>
    <String, dynamic>{
      'type': instance.type,
      'data': instance.data,
    };
