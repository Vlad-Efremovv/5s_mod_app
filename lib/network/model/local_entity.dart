import 'package:freezed_annotation/freezed_annotation.dart';

part 'local_entity.freezed.dart';
part 'local_entity.g.dart';

@unfreezed
class LocalEntity with _$LocalEntity {
  factory LocalEntity({
    required LocalArgEntity? arg,
    required List<LocalTestEntity>? test,
  }) = _LocalEntity;

  factory LocalEntity.fromJson(Map<String, dynamic> json) =>
      _$LocalEntityFromJson(json);
}

@unfreezed
class LocalArgEntity with _$LocalArgEntity {
  factory LocalArgEntity({
    required int type,
    required bool save,
    required int testLevel,
    required int testId,
    required int divisionId,
  }) = _LocalArgEntity;

  factory LocalArgEntity.fromJson(Map<String, dynamic> json) =>
      _$LocalArgEntityFromJson(json);
}

@unfreezed
class LocalTestEntity with _$LocalTestEntity {
  factory LocalTestEntity({
    @JsonKey(name: 'GUID') required String GUID,
    required String name,
    required int level,
    required int minResult,
    required List<LocalTestQuestionsEntity> questions,
  }) = _LocalTestEntity;

  factory LocalTestEntity.fromJson(Map<String, dynamic> json) =>
      _$LocalTestEntityFromJson(json);
}

@unfreezed
class LocalTestQuestionsEntity with _$LocalTestQuestionsEntity {
  factory LocalTestQuestionsEntity({
    required int id,
    required String value,
    required int type,
    required String comment,
    required int evaluation,
  }) = _LocalTestQuestionsEntity;

  factory LocalTestQuestionsEntity.fromJson(Map<String, dynamic> json) =>
      _$LocalTestQuestionsEntityFromJson(json);
}
