import 'package:freezed_annotation/freezed_annotation.dart';

part 'api_exception.freezed.dart';

@freezed
sealed class ApiException with _$ApiException implements Exception {
  const factory ApiException.server({
    required int statusCode,
    required String message,
  }) = ServerException;

  const factory ApiException.network({
    @Default('Нет подключения к интернету') String message,
  }) = NetworkException;

  const factory ApiException.timeout({
    @Default('Превышено время ожидания') String message,
  }) = TimeoutException;

  const factory ApiException.unknown({
    Object? error,
    @Default('Произошла неизвестная ошибка') String message,
  }) = UnknownException;
}

extension ApiExceptionX on ApiException {
  String get userMessage => when(
    server: (statusCode, message) => message,
    network: (message) => message,
    timeout: (message) => message,
    unknown: (error, message) => message,
  );
}
