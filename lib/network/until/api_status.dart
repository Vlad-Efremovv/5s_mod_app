import 'package:freezed_annotation/freezed_annotation.dart';

part 'api_status.freezed.dart';

@freezed
abstract class ApiStatus<T> with _$ApiStatus<T> {
  const factory ApiStatus.success(T data) = Success<T>;

  const factory ApiStatus.fail(String error) = Fail<T>;
}
