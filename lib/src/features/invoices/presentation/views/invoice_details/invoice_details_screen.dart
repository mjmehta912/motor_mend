import 'package:auto_parts/src/common/app_widgets/app_button.dart';
import 'package:auto_parts/src/common/app_widgets/app_empty_widget.dart';
import 'package:auto_parts/src/common/app_widgets/app_loader.dart';
import 'package:auto_parts/src/common/app_widgets/app_scaffold.dart';
import 'package:auto_parts/src/common/app_widgets/app_spaces.dart';
import 'package:auto_parts/src/common/app_widgets/app_text.dart';
import 'package:auto_parts/src/common/app_widgets/pdf_preview_screen.dart';
import 'package:auto_parts/src/features/auth/presentation/providers/auth_user_provider.dart';
import 'package:auto_parts/src/features/cart/presentation/views/widgets/cart_button.dart';
import 'package:auto_parts/src/features/choose_customer/presentation/providers/customers_provider.dart';
import 'package:auto_parts/src/features/invoices/domain/models/invoice_model.dart';
import 'package:auto_parts/src/features/invoices/presentation/providers/invoice_details_provider.dart';
import 'package:auto_parts/src/features/invoices/presentation/providers/invoices_provider.dart';
import 'package:auto_parts/src/features/invoices/presentation/views/invoice_details/widget/invoice_product_widget.dart';
import 'package:auto_parts/src/features/router/app_router.dart';
import 'package:auto_parts/src/utils/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class InvoiceDetailsScreen extends HookConsumerWidget {
  const InvoiceDetailsScreen({
    super.key,
    required this.invoice,
  });

  final Invoice invoice;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final customerId = ref.watch(authUserProvider).valueOrNull?.customerId;

    final customer = ref
        .watch(customersProvider)
        .valueOrNull
        ?.where(
          (element) => element.id == customerId,
        )
        .firstOrNull;

    final downloading = useState(false);

    return AppScaffold(
      appBar: AppBar(
        title: AppText(
          text: context.appLocalizations.invoiceDetails,
        ),
        actions: const [
          CartButton(),
        ],
      ),
      body: ref.watch(invoiceDetailsProvider(invoice)).when(
            data: (details) {
              return Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: AppText(
                          text: customer?.name ?? '',
                          style: context.textTheme.titleMedium,
                        ),
                      ),
                      AppSpaces.h16,
                      AppText(
                        text: context.appLocalizations
                            .invoiceDetailsDate(details.invoiceDate ?? ''),
                        style: context.textTheme.bodyMedium?.copyWith(
                          color: context.appColors.primary,
                        ),
                      ),
                    ],
                  ),
                  AppSpaces.v4,
                  Row(
                    children: [
                      AppText(
                        text: context.appLocalizations
                            .invoiceDetailsInvoiceNumber(details.id),
                        style: context.textTheme.bodyMedium,
                      ),
                      const Spacer(),
                      AppText(
                        text: context.appLocalizations
                            .invoiceAmount(details.amount),
                        style: context.textTheme.titleMedium,
                      ),
                    ],
                  ),
                  AppSpaces.v16,
                  Expanded(
                    child: ListView.separated(
                      itemBuilder: (context, index) {
                        final product = details.products[index];

                        return InvoiceProductWidget(
                          product: product,
                        );
                      },
                      separatorBuilder: (context, index) => AppSpaces.v8,
                      itemCount: details.products.length,
                    ),
                  ),
                  AppSpaces.v16,
                  AppButton(
                    width: context.screenWidth * 0.8,
                    onPressed: () async {
                      if (downloading.value) return;

                      downloading.value = true;

                      final pdfBytes = await ref
                          .read(invoicesProvider.notifier)
                          .downloadInvoice(invoice);

                      downloading.value = false;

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
                    text: context.appLocalizations.download,
                    isLoading: downloading.value,
                  ),
                  AppSpaces.v16,
                ],
              );
            },
            error: (error, stackTrace) => const AppEmptyWidget(),
            loading: AppLoader.new,
          ),
    );
  }
}
