import 'package:auto_parts/src/common/app_widgets/app_button.dart';
import 'package:auto_parts/src/common/app_widgets/app_drop_down.dart';
import 'package:auto_parts/src/common/app_widgets/app_loader.dart';
import 'package:auto_parts/src/common/app_widgets/app_scaffold.dart';
import 'package:auto_parts/src/common/app_widgets/app_spaces.dart';
import 'package:auto_parts/src/common/app_widgets/app_text.dart';
import 'package:auto_parts/src/features/auth/presentation/providers/auth_user_provider.dart';
import 'package:auto_parts/src/features/cart/presentation/providers/cart_provider.dart';
import 'package:auto_parts/src/features/cart/presentation/views/widgets/cart_product_widget.dart';
import 'package:auto_parts/src/features/choose_customer/domain/models/customer/customer_model.dart';
import 'package:auto_parts/src/features/choose_customer/presentation/providers/customers_provider.dart';
import 'package:auto_parts/src/utils/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class CartScreen extends HookConsumerWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // final selectedCompany = useState<String?>(null);

    final placingOrder = useState(false);

    Future<void> onOrderPlaced() async {
      placingOrder.value = true;

      await ref.read(cartProvider.notifier).placeOrder();

      placingOrder.value = false;
    }

    return AppScaffold(
      appBar: AppBar(
        title: AppText(
          text: context.appLocalizations.cart,
        ),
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
          AppSpaces.v16,
          ref.watch(cartProvider).when(
                // error: (error, stackTrace) => AppEmptyWidget(
                //   text: context.appLocalizations.emptyCart,
                // ),
                error: (error, stackTrace) => AppButton(
                  onPressed: () {
                    context.pop();
                  },
                  text: context.appLocalizations.emptyCart,
                ),
                loading: AppLoader.new,
                data: (products) {
                  if (products.isEmpty) {
                    return Expanded(
                      child: Center(
                        child: AppButton(
                          onPressed: () {
                            context.pop();
                          },
                          text: context.appLocalizations.emptyCart,
                        ),
                      ),
                    );
                  }

                  return Expanded(
                    child: Column(
                      children: [
                        Expanded(
                          child: ListView.separated(
                            itemCount: products.length,
                            itemBuilder: (context, index) {
                              final product = products[index];

                              return CartProductWidget(
                                product: product,
                              );
                            },
                            separatorBuilder: (context, index) => AppSpaces.v8,
                          ),
                        ),
                        AppSpaces.v16,
                        AppButton(
                          onPressed: onOrderPlaced,
                          isLoading: placingOrder.value,
                          text: context.appLocalizations.confirmOrder,
                        ),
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
