import 'package:freezed_annotation/freezed_annotation.dart';

part 'get_test_entity.freezed.dart';
part 'get_test_entity.g.dart';

@unfreezed
class GetTestEntity with _$GetTestEntity {
  factory GetTestEntity({
    required List<GetTestTestEntity>? test,
  }) = _GetTestEntity;

  factory GetTestEntity.fromJson(Map<String, dynamic> json) =>
      _$GetTestEntityFromJson(json);
}

@unfreezed
class GetTestTestEntity with _$GetTestTestEntity {
  factory GetTestTestEntity({
    @JsonKey(name: 'GUID') required String GUID,
    required String name,
    required int level,
    required int minResult,
    required List<GetTestTestQuestionsEntity> questions,
  }) = _GetTestTestEntity;

  factory GetTestTestEntity.fromJson(Map<String, dynamic> json) =>
      _$GetTestTestEntityFromJson(json);
}

@unfreezed
class GetTestTestQuestionsEntity with _$GetTestTestQuestionsEntity {
  factory GetTestTestQuestionsEntity({
    required int id,
    required String value,
    required int type,
    required String comment,
    required int evaluation,
  }) = _GetTestTestQuestionsEntity;

  factory GetTestTestQuestionsEntity.fromJson(Map<String, dynamic> json) =>
      _$GetTestTestQuestionsEntityFromJson(json);
}
