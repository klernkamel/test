import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_response_dto.freezed.dart';
part 'order_response_dto.g.dart';

@freezed
abstract class OrderResponseDto with _$OrderResponseDto {
  const OrderResponseDto._();

  const factory OrderResponseDto({
    @JsonKey(name: 'order_id') required int orderId,
    @JsonKey(name: 'status') required String status,
    @JsonKey(name: 'payment_url') String? paymentUrl,
  }) = _OrderResponseDto;

  factory OrderResponseDto.fromJson(Map<String, dynamic> json) =>
      _$OrderResponseDtoFromJson(json);
}
