import 'package:auto_parts/src/common/app_widgets/app_container.dart';
import 'package:auto_parts/src/common/app_widgets/app_spaces.dart';
import 'package:auto_parts/src/common/app_widgets/app_text.dart';
import 'package:auto_parts/src/features/outstanding/domain/models/outstanding_model.dart';
import 'package:auto_parts/src/utils/extensions/context_extensions.dart';
import 'package:flutter/material.dart';

class OutstandingWidget extends StatelessWidget {
  const OutstandingWidget({
    super.key,
    required this.outstanding,
  });

  final Outstanding outstanding;

  @override
  Widget build(BuildContext context) {
    final paid = outstanding.total - outstanding.outstanding;

    return AppContainer(
      child: Column(
        children: [
          Row(
            children: [
              AppText(
                text: outstanding.invoiceNumber,
                style: context.textTheme.titleMedium,
              ),
              const Spacer(),
              AppText(
                text: context.appLocalizations.date(outstanding.date),
                style: context.textTheme.bodyLarge,
              ),
            ],
          ),
          AppSpaces.v16,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    text: context.appLocalizations.totalAmount(
                      outstanding.total.toStringAsFixed(2),
                    ),
                    style: context.textTheme.bodyLarge,
                  ),
                  AppText(
                    text: context.appLocalizations.paidAmount(
                      paid.toStringAsFixed(2),
                    ),
                    style: context.textTheme.bodyLarge,
                  ),
                  AppText(
                    text: context.appLocalizations.outstandingAmount(
                      outstanding.outstanding.toStringAsFixed(2),
                    ),
                    style: context.textTheme.titleMedium?.copyWith(
                      color: context.appColors.redText,
                    ),
                  ),
                ],
              ),
              // AppSpaces.h16,
              // Flexible(
              //   child: AppText(
              //     text: context.appLocalizations.outstandingAmount(
              //       outstanding.outstanding.toStringAsFixed(2),
              //     ),
              //     style: context.textTheme.titleMedium?.copyWith(
              //       color: context.appColors.redText,
              //     ),
              //   ),
              // ),
            ],
          ),
        ],
      ),
    );
  }
}
