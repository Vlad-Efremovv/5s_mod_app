import 'package:freezed_annotation/freezed_annotation.dart';

part 'standart_response_entity.freezed.dart';
part 'standart_response_entity.g.dart';

@unfreezed
class StandartResponseEntity with _$StandartResponseEntity {
  factory StandartResponseEntity({
    required int statusCode,
    required String message,
  }) = _StandartResponseEntity;

  factory StandartResponseEntity.fromJson(Map<String, dynamic> json) =>
      _$StandartResponseEntityFromJson(json);
}
