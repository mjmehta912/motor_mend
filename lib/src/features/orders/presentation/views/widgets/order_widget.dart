import 'package:auto_parts/src/common/app_widgets/app_container.dart';
import 'package:auto_parts/src/common/app_widgets/app_spaces.dart';
import 'package:auto_parts/src/common/app_widgets/app_text.dart';
import 'package:auto_parts/src/features/orders/domain/order/order_model.dart';
import 'package:auto_parts/src/utils/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class OrderWidget extends HookConsumerWidget {
  const OrderWidget({
    super.key,
    required this.order,
  });

  final Order order;

  String _getStatusText(int status) {
    switch (status) {
      case 0:
        return 'Completed';
      case 1:
        return 'Pending';
      default:
        return 'Unknown';
    }
  }

  Color _getStatusColor(BuildContext context, int status) {
    switch (status) {
      case 0:
        return Colors.green;
      case 1:
        return Colors.orange;
      default:
        return context.appColors.blackText!;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AppContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: AppText(
                  text: order.invNo,
                  style: context.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color:
                      _getStatusColor(context, order.status).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(
                    color: _getStatusColor(context, order.status),
                  ),
                ),
                child: AppText(
                  text: _getStatusText(order.status),
                  style: context.textTheme.bodySmall?.copyWith(
                    color: _getStatusColor(context, order.status),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          AppSpaces.v8,
          Row(
            children: [
              Icon(
                Icons.calendar_today,
                size: 14,
                color: context.appColors.blackText,
              ),
              AppSpaces.h4,
              AppText(
                text: order.date,
                style: context.textTheme.bodyMedium?.copyWith(
                  color: context.appColors.blackText,
                ),
              ),
            ],
          ),
          AppSpaces.v8,
          AppText(
            text: order.pName,
            style: context.textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),
          if (order.seName != null && order.seName!.isNotEmpty) ...[
            AppSpaces.v8,
            Row(
              children: [
                Icon(
                  Icons.person,
                  size: 14,
                  color: context.appColors.blackText,
                ),
                AppSpaces.h4,
                AppText(
                  text: '${order.seName}',
                  style: context.textTheme.bodySmall?.copyWith(
                    color: context.appColors.blackText,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
