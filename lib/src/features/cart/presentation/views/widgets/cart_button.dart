import 'package:auto_parts/src/common/app_widgets/app_text.dart';
import 'package:auto_parts/src/features/cart/presentation/providers/cart_provider.dart';
import 'package:auto_parts/src/features/router/app_router.dart';
import 'package:auto_parts/src/utils/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class CartButton extends ConsumerWidget {
  const CartButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final itemsCount = ref.watch(cartProvider).valueOrNull?.length ?? 0;

    final countString = itemsCount > 9 ? '+9' : itemsCount.toString();

    return Padding(
      padding: const EdgeInsets.only(right: 4),
      child: Stack(
        children: [
          IconButton(
            onPressed: () {
              context.pushNamed(AppRoutes.cart.name);
            },
            icon: const Icon(
              Icons.shopping_cart_rounded,
              size: 28,
            ),
          ),
          if (countString != '0')
            Positioned(
              right: 4,
              top: 0,
              child: Container(
                decoration: BoxDecoration(
                  color: context.appColors.redText,
                  shape: BoxShape.circle,
                ),
                padding: const EdgeInsets.all(4),
                child: AppText(
                  text: countString,
                  style: context.textTheme.bodySmall?.copyWith(
                    color: context.appColors.pureWhite,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
