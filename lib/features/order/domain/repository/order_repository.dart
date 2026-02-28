import '../../../../core/error/result.dart';
import '../entity/order_entity.dart';

abstract class OrderRepository {
  Future<Result<OrderEntity>> createOrder({
    required int userId,
    required int serviceId,
  });
}
