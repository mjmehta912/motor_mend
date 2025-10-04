// ignore_for_file: deprecated_member_use

import 'package:auto_parts/src/common/app_widgets/app_container.dart';
import 'package:auto_parts/src/common/app_widgets/app_spaces.dart';
import 'package:auto_parts/src/common/app_widgets/app_text.dart';
import 'package:auto_parts/src/common/app_widgets/pdf_preview_screen.dart';
import 'package:auto_parts/src/features/invoices/domain/models/invoice_model.dart';
import 'package:auto_parts/src/features/invoices/presentation/providers/invoices_provider.dart';
import 'package:auto_parts/src/features/invoices/utils/invoice_status.dart';
import 'package:auto_parts/src/features/router/app_router.dart';
import 'package:auto_parts/src/utils/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class InvoiceWidget extends ConsumerWidget {
  const InvoiceWidget({
    super.key,
    required this.invoice,
  });

  final Invoice invoice;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status = InvoiceStatus.fromString(invoice.status ?? '');

    Color getStatusColor() {
      switch (status) {
        case InvoiceStatus.paid:
          return Colors.green;
        case InvoiceStatus.unpaid:
          return Colors.red;
        case InvoiceStatus.partlyPaid:
          return Colors.orange;
      }
    }

    return AppContainer(
      onTap: () {
        context.pushNamed(AppRoutes.invoiceDetails.name, extra: invoice);
      },
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: AppText(
                        text: invoice.id,
                        style: context.textTheme.titleMedium?.copyWith(
                          fontSize: 18,
                        ),
                      ),
                    ),
                    AppText(
                      text: context.appLocalizations.date(invoice.date ?? ''),
                      style: context.textTheme.bodyMedium,
                    ),
                  ],
                ),
                AppSpaces.v8,
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: getStatusColor().withOpacity(0.2),
                              borderRadius: BorderRadius.circular(
                                context.appUiUtils.borderRadius,
                              ),
                            ),
                            child: AppText(
                              text: status.getString(context),
                              style: context.textTheme.bodySmall?.copyWith(
                                color: getStatusColor(),
                              ),
                            ),
                          ),
                          AppSpaces.v4,
                          AppText(
                            text: context.appLocalizations
                                .totalAmount(invoice.amount.toString()),
                            style: context.textTheme.titleSmall?.copyWith(
                              color: context.appColors.redText,
                            ),
                          ),
                        ],
                      ),
                    ),
                    InkWell(
                      onTap: () async {
                        // await ref
                        //     .read(invoicesProvider.notifier)
                        //     .downloadInvoice(invoice);

                        // if (!context.mounted) return;

                        // context.showSuccessSnackBar(
                        //   context.appLocalizations.invoicePdfDownload,
                        // );

                        final pdfBytes = await ref
                            .read(invoicesProvider.notifier)
                            .downloadInvoice(invoice);

                        if (!context.mounted) return;

                        final name = invoice.id.replaceAll('/', '-');

                        await context.pushNamed(
                          AppRoutes.pdfPreview.name,
                          extra: PdfPreviewParams(
                            fileName: name,
                            pdfBytes: pdfBytes,
                          ),
                        );
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: context.appColors.secondary,
                          shape: BoxShape.circle,
                        ),
                        padding: const EdgeInsets.all(4),
                        child: Icon(
                          Icons.download,
                          color: context.appColors.blackText,
                          size: 24,
                        ),
                      ),
                    ),
                  ],
                ),
                // AppSpaces.v16,
              ],
            ),
          ),
        ],
      ),
    );
  }
}
