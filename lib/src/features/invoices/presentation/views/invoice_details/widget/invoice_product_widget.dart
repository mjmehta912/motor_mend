import 'package:auto_parts/src/common/app_widgets/app_container.dart';
import 'package:auto_parts/src/common/app_widgets/app_spaces.dart';
import 'package:auto_parts/src/common/app_widgets/app_text.dart';
import 'package:auto_parts/src/features/invoices/domain/models/invoice_details/invoice_details_model.dart';
import 'package:auto_parts/src/utils/extensions/context_extensions.dart';
import 'package:flutter/material.dart';

class InvoiceProductWidget extends StatelessWidget {
  const InvoiceProductWidget({
    super.key,
    required this.product,
  });

  final InvoiceProduct product;

  @override
  Widget build(BuildContext context) {
    return AppContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          AppText(
            text: product.name,
            style: context.textTheme.titleMedium,
          ),
          AppSpaces.v4,
          AppText(
            text: context.appLocalizations.rate(product.rate),
            style: context.textTheme.bodyMedium?.copyWith(
              color: context.appColors.redText,
            ),
          ),
          AppSpaces.v4,
          AppText(
            text: context.appLocalizations.quantity(product.qnty),
            style: context.textTheme.bodyMedium?.copyWith(
              color: context.appColors.redText,
            ),
          ),
          AppSpaces.v4,
          AppText(
            text: context.appLocalizations.invoiceAmount(product.amount),
            style: context.textTheme.titleMedium,
          ),
        ],
      ),
    );
  }
}
