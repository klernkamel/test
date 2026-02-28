import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:test_app/core/error/result.dart';

import '../../domain/entity/order_entity.dart';
import '../../domain/usecase/create_order_usecase.dart';
import '../../../../core/error/api_exception.dart';

part 'create_order_bloc.freezed.dart';


@freezed
sealed class CreateOrderEvent with _$CreateOrderEvent {
  const factory CreateOrderEvent.submitted({
    required int userId,
    required int serviceId,
  }) = _Submitted;
}


@freezed
sealed class CreateOrderState with _$CreateOrderState {
  const factory CreateOrderState.initial() = _Initial;

  const factory CreateOrderState.loading() = _Loading;

  const factory CreateOrderState.success({required OrderEntity order}) =
      _Success;

  const factory CreateOrderState.error({required String message}) = _Error;
}


@injectable
class CreateOrderBloc extends Bloc<CreateOrderEvent, CreateOrderState> {
  final CreateOrderUseCase _createOrderUseCase;

  CreateOrderBloc(this._createOrderUseCase)
    : super(const CreateOrderState.initial()) {
    on<CreateOrderEvent>(_onEvent);
  }

  Future<void> _onEvent(
    CreateOrderEvent event,
    Emitter<CreateOrderState> emit,
  ) async {
    await event.when(
      submitted: (userId, serviceId) async {
        emit(const CreateOrderState.loading());

        final result = await _createOrderUseCase(
          userId: userId,
          serviceId: serviceId,
        );

        result.when(
          success: (order) {
            emit(CreateOrderState.success(order: order));
          },
          failure: (exception) {
            emit(CreateOrderState.error(message: exception.userMessage));
          },
        );
      },
    );
  }
}
