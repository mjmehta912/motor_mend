// ignore_for_file: lines_longer_than_80_chars

import 'package:auto_parts/src/common/app_widgets/app_drop_down.dart';
import 'package:auto_parts/src/common/app_widgets/app_empty_widget.dart';
import 'package:auto_parts/src/common/app_widgets/app_loader.dart';
import 'package:auto_parts/src/common/app_widgets/app_scaffold.dart';
import 'package:auto_parts/src/common/app_widgets/app_spaces.dart';
import 'package:auto_parts/src/common/app_widgets/app_text.dart';
import 'package:auto_parts/src/common/app_widgets/pdf_preview_screen.dart';
import 'package:auto_parts/src/features/auth/presentation/providers/auth_user_provider.dart';
import 'package:auto_parts/src/features/cart/presentation/views/widgets/cart_button.dart';
import 'package:auto_parts/src/features/choose_customer/domain/models/customer/customer_model.dart';
import 'package:auto_parts/src/features/choose_customer/presentation/providers/customers_provider.dart';
import 'package:auto_parts/src/features/outstanding/presentation/providers/outstanding_provider.dart';
import 'package:auto_parts/src/features/outstanding/presentation/views/widget/outstanding_widget.dart';
import 'package:auto_parts/src/features/router/app_router.dart';
// import 'package:auto_parts/src/utils/extensions/app_date_time_extension.dart';
import 'package:auto_parts/src/utils/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class OutstandingScreen extends HookConsumerWidget {
  const OutstandingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // final filter = ref.read(outstandingFilterProvider);

    // final startDateController =
    //     useTextEditingController(text: filter.startDate?.dateWithYear);
    // final endDateController =
    //     useTextEditingController(text: filter.endDate?.dateWithYear);

    final downloading = useState(false);

    return AppScaffold(
      appBar: AppBar(
        title: AppText(
          text: context.appLocalizations.outstanding,
        ),
        actions: const [
          CartButton(),
        ],
      ),
      body: Column(
        children: [
          ref.watch(customersProvider).when(
                data: (customers) {
                  final currentCustomerId =
                      ref.watch(authUserProvider).valueOrNull!.customerId!;

                  final customer = customers
                      .where(
                        (element) => element.id == currentCustomerId,
                      )
                      .firstOrNull;

                  return AppDropDown<Customer>(
                    selectedItem: customer,
                    hintText: context.appLocalizations.chooseCustomer,
                    dropdownTitle: context.appLocalizations.selectCustomer,
                    items: customers,
                    string: (item) => item.name,
                    onChanged: (value) async {
                      if (value == null) return;

                      final user = ref.read(authUserProvider);

                      await ref.read(authUserProvider.notifier).setAuthUser(
                            user.valueOrNull!.copyWith(
                              customerId: value.id,
                            ),
                          );
                    },
                    prefix: const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8),
                      child: Icon(
                        Icons.house_siding_rounded,
                      ),
                    ),
                  );
                },
                error: (error, stackTrace) => const SizedBox(),
                loading: SizedBox.new,
              ),
          // AppSpaces.v8,
          // Row(
          //   children: [
          //     SizedBox(
          //       width: 140,
          //       child: AppTextField(
          //         controller: startDateController,
          //         readOnly: true,
          //         padding:
          //             const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          //         hintText: context.appLocalizations.from,
          //         suffix: const Padding(
          //           padding: EdgeInsets.only(right: 8),
          //           child: Icon(
          //             Icons.calendar_today_rounded,
          //           ),
          //         ),
          //         onTap: () async {
          //           final filter = ref.read(outstandingFilterProvider);

          //           final selectedDate = await showDatePicker(
          //             context: context,
          //             initialDate: filter.startDate ?? DateTime.now(),
          //             firstDate: DateTime(2000),
          //             lastDate: DateTime.now(),
          //           );

          //           if (selectedDate == null) return;

          //           startDateController.text = selectedDate.dateWithYear;

          //           ref.read(outstandingFilterProvider.notifier).updateFilter(
          //                 filter.copyWith(
          //                   startDate: selectedDate,
          //                 ),
          //               );
          //         },
          //       ),
          //     ),
          //     AppSpaces.h8,
          //     SizedBox(
          //       width: 140,
          //       child: AppTextField(
          //         controller: endDateController,
          //         padding:
          //             const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          //         readOnly: true,
          //         hintText: context.appLocalizations.to,
          //         suffix: const Padding(
          //           padding: EdgeInsets.only(right: 8),
          //           child: Icon(
          //             Icons.calendar_today_rounded,
          //           ),
          //         ),
          //         onTap: () async {
          //           final filter = ref.read(outstandingFilterProvider);

          //           final selectedDate = await showDatePicker(
          //             context: context,
          //             initialDate: filter.endDate ?? DateTime.now(),
          //             firstDate: DateTime(2000),
          //             lastDate: DateTime.now(),
          //           );

          //           if (selectedDate == null) return;

          //           endDateController.text = selectedDate.dateWithYear;

          //           ref.read(outstandingFilterProvider.notifier).updateFilter(
          //                 filter.copyWith(
          //                   endDate: selectedDate,
          //                 ),
          //               );
          //         },
          //       ),
          //     ),
          //   ],
          // ),

          AppSpaces.v16,

          ref.watch(outstandingProvider).when(
                error: (error, stackTrace) => const AppEmptyWidget(),
                loading: AppLoader.new,
                data: (outstanding) {
                  if (outstanding.isEmpty) {
                    return Expanded(
                      child: AppEmptyWidget(
                        text: context.appLocalizations.noOutstandingForCustomer,
                      ),
                    );
                  }

                  final total = outstanding.fold<num>(
                    0,
                    (previousValue, element) =>
                        previousValue + element.outstanding,
                  );

                  return Expanded(
                    child: Column(
                      children: [
                        Align(
                          alignment: Alignment.centerRight,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              AppText(
                                text: context.appLocalizations
                                    .totalOutstanding(total.toStringAsFixed(2)),
                                style: context.textTheme.titleLarge?.copyWith(
                                  fontSize: 20,
                                ),
                              ),
                              AppSpaces.h16,
                              if (total > 0)
                                InkWell(
                                  onTap: () async {
                                    if (downloading.value) return;

                                    downloading.value = true;

                                    final pdfBytes = await ref
                                        .read(outstandingProvider.notifier)
                                        .downloadLedger();

                                    downloading.value = false;

                                    if (!context.mounted) return;

                                    final name =
                                        'outstanding-${DateTime.now().day}-${DateTime.now().month}-${DateTime.now().year}_${DateTime.now().hour}-${DateTime.now().minute}-${DateTime.now().second}';

                                    await context.pushNamed(
                                      AppRoutes.pdfPreview.name,
                                      extra: PdfPreviewParams(
                                        fileName: name,
                                        pdfBytes: pdfBytes,
                                      ),
                                    );

                                    // context.showSuccessSnackBar(
                                    //   context.appLocalizations
                                    //       .outstandingPdfDownload,
                                    // );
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
                        ),
                        AppSpaces.v16,
                        Expanded(
                          child: ListView.separated(
                            itemCount: outstanding.length,
                            itemBuilder: (context, index) {
                              final item = outstanding[index];

                              return OutstandingWidget(
                                outstanding: item,
                              );
                            },
                            separatorBuilder: (context, index) => AppSpaces.v8,
                          ),
                        ),
                        // if (total > 0)
                        //   AppButton(
                        //     onPressed: () async {
                        //       if (downloading.value) return;

                        //       downloading.value = true;

                        //       final pdfBytes = await ref
                        //           .read(outstandingProvider.notifier)
                        //           .downloadLedger();

                        //       downloading.value = false;

                        //       if (!context.mounted) return;

                        //       final name =
                        //           'outstanding-${DateTime.now().day}-${DateTime.now().month}-${DateTime.now().year}_${DateTime.now().hour}-${DateTime.now().minute}-${DateTime.now().second}';

                        //       await context.pushNamed(
                        //         AppRoutes.pdfPreview.name,
                        //         extra: PdfPreviewParams(
                        //           fileName: name,
                        //           pdfBytes: pdfBytes,
                        //         ),
                        //       );
                        //     },
                        //     text: context.appLocalizations.download,
                        //     isLoading: downloading.value,
                        //   ),
                      ],
                    ),
                  );
                },
              ),
        ],
      ),
    );
  }
}
