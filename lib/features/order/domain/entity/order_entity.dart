import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_entity.freezed.dart';

@freezed
abstract class OrderEntity with _$OrderEntity {
  const factory OrderEntity({
    required int orderId,
    required String status,
    String? paymentUrl,
  }) = _OrderEntity;
}
