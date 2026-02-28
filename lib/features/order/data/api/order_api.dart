import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

import '../dto/create_order_request_dto.dart';
import '../dto/order_response_dto.dart';

part 'order_api.g.dart';

@RestApi()
@injectable
abstract class OrderApi {
  @factoryMethod
  factory OrderApi(Dio dio) = _OrderApi;

  @POST('/api/orders')
  Future<OrderResponseDto> createOrder(@Body() CreateOrderRequestDto request);
}
