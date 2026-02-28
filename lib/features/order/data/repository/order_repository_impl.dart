import 'dart:io';

import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/api_exception.dart';
import '../../../../core/error/result.dart';
import '../../domain/entity/order_entity.dart';
import '../../domain/repository/order_repository.dart';
import '../api/order_api.dart';
import '../dto/create_order_request_dto.dart';
import '../mapper/order_mapper.dart';

@Injectable(as: OrderRepository)
class OrderRepositoryImpl implements OrderRepository {
  final OrderApi _api;

  const OrderRepositoryImpl(this._api);

  @override
  Future<Result<OrderEntity>> createOrder({
    required int userId,
    required int serviceId,
  }) async {
    try {
      final dto = CreateOrderRequestDto(userId: userId, serviceId: serviceId);

      final response = await _api.createOrder(dto);
      return Result.success(data: response.toEntity());
    } on DioException catch (e) {
      return Result.failure(exception: _mapDioException(e));
    } on SocketException {
      return const Result.failure(exception: ApiException.network());
    } catch (e) {
      return Result.failure(exception: ApiException.unknown(error: e));
    }
  }

  ApiException _mapDioException(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const ApiException.timeout();

      case DioExceptionType.connectionError:
        return const ApiException.network();

      case DioExceptionType.badResponse:
        final statusCode = e.response?.statusCode ?? 0;
        final data = e.response?.data;
        String message = 'Ошибка сервера';

        if (data is Map<String, dynamic>) {
          message =
              data['message'] as String? ?? data['error'] as String? ?? message;
        }

        return ApiException.server(statusCode: statusCode, message: message);

      case DioExceptionType.cancel:
        return const ApiException.unknown(message: 'Запрос был отменён');

      case DioExceptionType.badCertificate:
      case DioExceptionType.unknown:
        if (e.error is SocketException) {
          return const ApiException.network();
        }
        return ApiException.unknown(error: e.error);
    }
  }
}
