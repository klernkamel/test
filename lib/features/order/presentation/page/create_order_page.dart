import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:test_app/features/order/presentation/widgets/order_button.dart';
import 'package:test_app/l10n/app_localizations.dart';

import '../bloc/create_order_bloc.dart';
import '../widgets/order_error_widget.dart';
import '../widgets/order_success_widget.dart';

class CreateOrderPage extends StatelessWidget {
  const CreateOrderPage({super.key});

  static const _demoUserId = 1;
  static const _demoServiceId = 42;

  void _submitOrder(BuildContext context) {
    context.read<CreateOrderBloc>().add(
      const CreateOrderEvent.submitted(
        userId: _demoUserId,
        serviceId: _demoServiceId,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.createOrderTitle), centerTitle: true),
      body: Padding(
        padding: EdgeInsets.all(24.w),
        child: BlocBuilder<CreateOrderBloc, CreateOrderState>(
          builder: (context, state) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                state.maybeWhen(
                  success: (order) => OrderSuccessWidget(order: order),
                  error: (message) => OrderErrorWidget(
                    message: message,
                    onRetry: () => _submitOrder(context),
                  ),
                  orElse: () => const SizedBox.shrink(),
                ),

                SizedBox(height: 24.h),

                state.maybeWhen(
                  success: (_) => const SizedBox.shrink(),
                  loading: () =>
                      const OrderButton(isLoading: true, onPressed: null),
                  orElse: () => OrderButton(
                    isLoading: false,
                    onPressed: () => _submitOrder(context),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
