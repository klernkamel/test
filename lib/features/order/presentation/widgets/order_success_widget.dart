import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:test_app/l10n/app_localizations.dart';

import '../../domain/entity/order_entity.dart';

class OrderSuccessWidget extends StatelessWidget {
  final OrderEntity order;

  const OrderSuccessWidget({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.green.shade50,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.green.shade200),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.check_circle_outline, color: Colors.green, size: 48.w),
          SizedBox(height: 12.h),
          Text(
            l10n.orderSuccessMsg,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: Colors.green.shade800,
              fontSize: 16.sp,
            ),
          ),
          SizedBox(height: 16.h),
          _InfoRow(label: l10n.orderIdLabel, value: '${order.orderId}'),
          SizedBox(height: 8.h),
          _InfoRow(label: l10n.statusLabel, value: order.status),
          if (order.paymentUrl != null) ...[
            SizedBox(height: 8.h),
            _InfoRow(label: l10n.paymentUrlLabel, value: order.paymentUrl!),
          ],
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.w500,
            color: Colors.black54,
          ),
        ),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }
}
