import 'package:injectable/injectable.dart';

import '../../../../core/error/result.dart';
import '../entity/order_entity.dart';
import '../repository/order_repository.dart';

@injectable
class CreateOrderUseCase {
  final OrderRepository _repository;

  const CreateOrderUseCase(this._repository);

  Future<Result<OrderEntity>> call({
    required int userId,
    required int serviceId,
  }) {
    return _repository.createOrder(userId: userId, serviceId: serviceId);
  }
}
