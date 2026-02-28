import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_order_request_dto.freezed.dart';
part 'create_order_request_dto.g.dart';

@freezed
abstract class CreateOrderRequestDto with _$CreateOrderRequestDto {
  const CreateOrderRequestDto._();

  const factory CreateOrderRequestDto({
    @JsonKey(name: 'userId') required int userId,
    @JsonKey(name: 'serviceId') required int serviceId,
  }) = _CreateOrderRequestDto;

  factory CreateOrderRequestDto.fromJson(Map<String, dynamic> json) =>
      _$CreateOrderRequestDtoFromJson(json);
}
