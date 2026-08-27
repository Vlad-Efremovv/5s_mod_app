import 'package:freezed_annotation/freezed_annotation.dart';

part 'support_my_report_entity.freezed.dart';

part 'support_my_report_entity.g.dart';

@unfreezed
class SupportMyReportEntity with _$SupportMyReportEntity {
  factory SupportMyReportEntity({
    required List<SupportMyReportAllReportEntity> allReport,
  }) = _SupportMyReportEntity;

  factory SupportMyReportEntity.fromJson(Map<String, dynamic> json) =>
      _$SupportMyReportEntityFromJson(json);
}

@unfreezed
class SupportMyReportAllReportEntity with _$SupportMyReportAllReportEntity {
  factory SupportMyReportAllReportEntity({
    required int id,
    required String createdAt,
    required String? feedbackAt,
    required String report,
    required String? feedback,
    required String usersGUID,
  }) = _SupportMyReportAllReportEntity;

  factory SupportMyReportAllReportEntity.fromJson(Map<String, dynamic> json) =>
      _$SupportMyReportAllReportEntityFromJson(json);
}
