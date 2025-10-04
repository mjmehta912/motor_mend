import 'package:auto_parts/src/common/app_widgets/app_button.dart';
import 'package:auto_parts/src/common/app_widgets/app_container.dart';
import 'package:auto_parts/src/common/app_widgets/app_spaces.dart';
import 'package:auto_parts/src/common/app_widgets/app_text.dart';
import 'package:auto_parts/src/common/app_widgets/app_text_field.dart';
import 'package:auto_parts/src/features/cart/domain/models/cart_product/cart_product_model.dart';
import 'package:auto_parts/src/features/cart/presentation/providers/cart_provider.dart';
import 'package:auto_parts/src/features/search/domain/models/product_model.dart';
import 'package:auto_parts/src/features/search/presentation/providers/search_products_provider.dart';
import 'package:auto_parts/src/utils/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class ProductWidget extends HookConsumerWidget {
  const ProductWidget({
    super.key,
    required this.product,
  });

  final Product product;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cartQnty = useState(product.cartQnty);

    final isAdded = product.cartQnty > 0;

    final qntyTextController =
        useTextEditingController(text: cartQnty.value.toString());

    ref.watch(searchProductsProvider).value?.forEach((element) async {
      if (element.id == product.id) {
        cartQnty.value = element.cartQnty;
      }

      final products = ref.read(searchProductsProvider).value;

      final cartProduct = products
          ?.where(
            (element) => element.id == product.id,
          )
          .firstOrNull;

      qntyTextController.text = cartProduct?.cartQnty.toString() ?? '';
    });

    return AppContainer(
      child: Row(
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
                  text: product.partNumber,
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
            children: [
              if (isAdded)
                Row(
                  children: [
                    InkWell(
                      onTap: () {
                        if (cartQnty.value == 1) {
                          final cartProduct = CartProduct.fromProduct(
                            product,
                          );

                          ref
                              .read(cartProvider.notifier)
                              .removeItem(cartProduct);
                          return;
                        }

                        if (cartQnty.value > 1) {
                          cartQnty.value--;
                          qntyTextController.text = cartQnty.value.toString();

                          if (!isAdded) return;

                          final cartProduct = CartProduct.fromProduct(
                            product,
                            cartQnty: cartQnty.value,
                          );

                          ref
                              .read(cartProvider.notifier)
                              .addUpdateItem(cartProduct);
                        }
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: context.appColors.primary,
                          shape: BoxShape.circle,
                        ),
                        margin: const EdgeInsets.all(4),
                        child: Icon(
                          Icons.remove_rounded,
                          color: context.appColors.pureWhite,
                        ),
                      ),
                    ),
                    AppSpaces.h4,
                    SizedBox(
                      width: 44,
                      child: AppTextField(
                        controller: qntyTextController,
                        textInputType: TextInputType.number,
                        textAlign: TextAlign.center,
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        onChanged: (value) {
                          if (value.isNotEmpty) {
                            final qnty = int.tryParse(value);

                            if (qnty != null) {
                              cartQnty.value = qnty;

                              if (!isAdded) return;

                              if (cartQnty.value == 0) {
                                final cartProduct = CartProduct.fromProduct(
                                  product,
                                );

                                ref
                                    .read(cartProvider.notifier)
                                    .removeItem(cartProduct);
                                return;
                              }

                              final cartProduct = CartProduct.fromProduct(
                                product,
                                cartQnty: cartQnty.value,
                              );

                              ref
                                  .read(cartProvider.notifier)
                                  .addUpdateItem(cartProduct);
                            }
                          }
                        },
                      ),
                    ),
                    AppSpaces.h4,
                    InkWell(
                      onTap: () {
                        cartQnty.value++;
                        qntyTextController.text = cartQnty.value.toString();

                        if (!isAdded) return;

                        final cartProduct = CartProduct.fromProduct(
                          product,
                          cartQnty: cartQnty.value,
                        );

                        ref
                            .read(cartProvider.notifier)
                            .addUpdateItem(cartProduct);
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: context.appColors.primary,
                          shape: BoxShape.circle,
                        ),
                        margin: const EdgeInsets.all(4),
                        child: Icon(
                          Icons.add_rounded,
                          color: context.appColors.pureWhite,
                        ),
                      ),
                    ),
                  ],
                ),
              if (!isAdded)
                AppButton(
                  onPressed: () {
                    // if (cartQnty.value == 0) {
                    //   context.showErrorSnackBar(
                    //     context.appLocalizations.pleaseAddQuantity,
                    //   );
                    //   return;
                    // }

                    final cartProduct = CartProduct.fromProduct(
                      product,
                      cartQnty: 1,
                    );

                    ref.read(cartProvider.notifier).addUpdateItem(cartProduct);
                  },
                  text: context.appLocalizations.addToCart,
                  textStyle: const TextStyle(fontSize: 14),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                )
              // else
              //   AppButton(
              //     onPressed: () {
              //       // ref.read(searchProductsProvider.notifier).updateCart(
              //       //       product.id,
              //       //       _cartQnty.value,
              //       //     );
              //     },
              //     text: context.appLocalizations.added,
              //     textStyle: const TextStyle(
              //       fontSize: 14,
              //       color: Colors.white,
              //     ),
              //     color: context.appColors.redText,
              //     padding: const EdgeInsets.symmetric(
              //       horizontal: 8,
              //       vertical: 4,
              //     ),
              //   ),
              ,
            ],
          ),
        ],
      ),
    );
  }
}
