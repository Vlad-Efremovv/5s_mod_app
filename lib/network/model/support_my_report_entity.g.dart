// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'support_my_report_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SupportMyReportEntityImpl _$$SupportMyReportEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$SupportMyReportEntityImpl(
      allReport: (json['allReport'] as List<dynamic>)
          .map((e) => SupportMyReportAllReportEntity.fromJson(
              e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$SupportMyReportEntityImplToJson(
        _$SupportMyReportEntityImpl instance) =>
    <String, dynamic>{
      'allReport': instance.allReport,
    };

_$SupportMyReportAllReportEntityImpl
    _$$SupportMyReportAllReportEntityImplFromJson(Map<String, dynamic> json) =>
        _$SupportMyReportAllReportEntityImpl(
          id: (json['id'] as num).toInt(),
          createdAt: json['createdAt'] as String,
          feedbackAt: json['feedbackAt'] as String?,
          report: json['report'] as String,
          feedback: json['feedback'] as String?,
          usersGUID: json['usersGUID'] as String,
        );

Map<String, dynamic> _$$SupportMyReportAllReportEntityImplToJson(
        _$SupportMyReportAllReportEntityImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'createdAt': instance.createdAt,
      'feedbackAt': instance.feedbackAt,
      'report': instance.report,
      'feedback': instance.feedback,
      'usersGUID': instance.usersGUID,
    };
