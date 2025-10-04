import 'package:auto_parts/src/common/app_widgets/app_container.dart';
import 'package:auto_parts/src/common/app_widgets/app_spaces.dart';
import 'package:auto_parts/src/common/app_widgets/app_text.dart';
import 'package:auto_parts/src/common/app_widgets/app_text_field.dart';
import 'package:auto_parts/src/features/cart/domain/models/cart_product/cart_product_model.dart';
import 'package:auto_parts/src/features/cart/presentation/providers/cart_provider.dart';
import 'package:auto_parts/src/utils/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class CartProductWidget extends HookConsumerWidget {
  const CartProductWidget({
    super.key,
    required this.product,
  });

  final CartProduct product;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cartQnty = useState(product.cartQnty);

    final qntyTextController =
        useTextEditingController(text: cartQnty.value.toString());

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
              Row(
                children: [
                  InkWell(
                    onTap: () {
                      ref.read(cartProvider.notifier).removeItem(product);
                    },
                    child: Icon(
                      Icons.delete,
                      color: context.appColors.textColor,
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      if (cartQnty.value == 1) {
                        ref.read(cartProvider.notifier).removeItem(product);
                        return;
                      }

                      if (cartQnty.value > 1) {
                        cartQnty.value--;
                        qntyTextController.text = cartQnty.value.toString();

                        ref.read(cartProvider.notifier).addUpdateItem(
                              product.copyWith(
                                cartQnty: cartQnty.value,
                              ),
                            );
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

                            if (cartQnty.value == 0) {
                              ref
                                  .read(cartProvider.notifier)
                                  .removeItem(product);
                              return;
                            }

                            ref.read(cartProvider.notifier).addUpdateItem(
                                  product.copyWith(
                                    cartQnty: cartQnty.value,
                                  ),
                                );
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

                      ref.read(cartProvider.notifier).addUpdateItem(
                            product.copyWith(
                              cartQnty: cartQnty.value,
                            ),
                          );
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

              // AppButton(
              //   onPressed: () {
              //     ref.read(cartProvider.notifier).removeItem(product);
              //   },
              //   text: context.appLocalizations.remove,
              //   textStyle: const TextStyle(
              //     fontSize: 14,
              //     color: Colors.white,
              //   ),
              //   color: context.appColors.redText,
              //   padding: const EdgeInsets.symmetric(
              //     horizontal: 8,
              //     vertical: 4,
              //   ),
              // ),
            ],
          ),
        ],
      ),
    );
  }
}
