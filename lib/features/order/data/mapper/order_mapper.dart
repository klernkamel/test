import '../../domain/entity/order_entity.dart';
import '../dto/order_response_dto.dart';

extension OrderMapper on OrderResponseDto {
  OrderEntity toEntity() {
    return OrderEntity(
      orderId: orderId,
      status: status,
      paymentUrl: paymentUrl,
    );
  }
}
