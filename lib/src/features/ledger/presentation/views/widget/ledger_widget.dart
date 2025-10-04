import 'package:auto_parts/src/common/app_widgets/app_spaces.dart';
import 'package:auto_parts/src/common/app_widgets/app_text.dart';
import 'package:auto_parts/src/features/ledger/domain/models/ledger_model.dart';
import 'package:auto_parts/src/utils/extensions/context_extensions.dart';
import 'package:flutter/material.dart';

class LedgerWidget extends StatelessWidget {
  const LedgerWidget({
    super.key,
    required this.ledger,
  });

  final Ledger ledger;

  @override
  Widget build(BuildContext context) {
    final debit = ledger.debit;
    final credit = ledger.credit;

    return Row(
      children: [
        AppSpaces.h16,
        Expanded(
          flex: 3,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(
                text: ledger.date,
                style: context.textTheme.titleSmall?.copyWith(
                  color: context.appColors.darkBg,
                ),
              ),
              AppText(
                text: ledger.number,
                style: context.textTheme.bodySmall,
              ),
              AppSpaces.v4,
              AppText(
                text: ledger.type ?? '',
                style: context.textTheme.bodySmall?.copyWith(
                  color: context.appColors.redText,
                ),
              ),
              AppSpaces.v4,
              AppText(
                text: ledger.remarks,
                style: context.textTheme.bodySmall?.copyWith(
                  color: context.appColors.redText,
                ),
                maxLines: 1,
              ),
            ],
          ),
        ),
        Expanded(
          flex: 2,
          child: debit != null && debit != 0
              ? AppText(
                  text: debit.toStringAsFixed(0),
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.appColors.darkBg,
                  ),
                )
              : Container(),
        ),
        Expanded(
          flex: 2,
          child: credit != null && credit != 0
              ? AppText(
                  text: ledger.credit?.toStringAsFixed(0) ?? '',
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.appColors.darkBg,
                  ),
                )
              : Container(),
        ),
        Expanded(
          flex: 2,
          child: AppText(
            text: '${ledger.balance} '
                '${context.appLocalizations.debitShort}',
            style: context.textTheme.titleSmall?.copyWith(
              color: context.appColors.darkBg,
            ),
          ),
        ),
        AppSpaces.h16,
      ],
    );
  }
}
