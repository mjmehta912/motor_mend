import 'package:auto_parts/src/common/app_widgets/app_container.dart';
import 'package:auto_parts/src/common/app_widgets/app_spaces.dart';
import 'package:auto_parts/src/common/app_widgets/app_text.dart';
import 'package:auto_parts/src/features/product_stock_rate/domain/product_stock_rate/product_stock_rate_model.dart';
import 'package:auto_parts/src/utils/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class ProductStockRateWidget extends HookConsumerWidget {
  const ProductStockRateWidget({
    super.key,
    required this.product,
  });

  final ProductStockRate product;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AppContainer(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  text: product.name,
                  style: context.textTheme.bodyLarge,
                ),
                AppSpaces.v4,
                AppText(
                  text: product.partCode,
                  style: context.textTheme.bodySmall?.copyWith(
                    color: context.appColors.redText,
                  ),
                ),
                AppSpaces.v8,
                AppText(
                  text: product.companyName,
                  style: context.textTheme.bodyLarge,
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              AppText(
                text: context.appLocalizations
                    .itemRate(product.rate.toStringAsFixed(2)),
                style: context.textTheme.bodyLarge,
              ),
              // AppSpaces.v4,
              AppText(
                text: context.appLocalizations
                    .itemStock(product.stock.toString()),
                style: context.textTheme.bodyLarge?.copyWith(
                  color: context.appColors.redText,
                ),
              ),
              // AppSpaces.v4,
              AppText(
                text: context.appLocalizations.itemStockUnit(product.unit),
                style: context.textTheme.bodyLarge,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
