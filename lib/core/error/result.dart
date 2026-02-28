import 'package:freezed_annotation/freezed_annotation.dart';

import 'api_exception.dart';

part 'result.freezed.dart';

@Freezed(genericArgumentFactories: true)
abstract class Result<T> with _$Result<T> {
  const factory Result.success({required T data}) = Success<T>;

  const factory Result.failure({required ApiException exception}) = Failure<T>;
}
