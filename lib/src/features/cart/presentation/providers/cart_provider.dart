import 'package:auto_parts/src/features/auth/presentation/providers/auth_user_provider.dart';
import 'package:auto_parts/src/features/cart/domain/models/cart_product/cart_product_model.dart';
import 'package:auto_parts/src/features/cart/domain/repositories/cart_repository.dart';
import 'package:auto_parts/src/features/search/presentation/providers/search_products_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'cart_provider.g.dart';

@riverpod
class CartProvider extends _$CartProvider {
  @override
  FutureOr<List<CartProduct>> build() async {
    ref.watch(authUserProvider);

    return _fetchProducts();
  }

  Future<List<CartProduct>> _fetchProducts() async {
    final productsRepo = ref.read(cartRepositoryProvider);

    final eitherType = await productsRepo.fetchProducts();

    return eitherType.fold(
      (exception) => throw exception,
      (response) {
        return response;
      },
    );
  }

  Future<void> addUpdateItem(
    CartProduct product, {
    bool updateSearchProducts = true,
  }) async {
    final productsRepo = ref.read(cartRepositoryProvider);

    final eitherType = await productsRepo.addUpdateProduct(product);

    eitherType.fold(
      (exception) => throw exception,
      (response) {
        final products = state.valueOrNull?.toList() ?? <CartProduct>[];

        /// update the cart product
        final index =
            products.indexWhere((element) => element.id == product.id);

        if (index != -1) {
          products[index] = product;
        } else {
          products.add(product);
        }

        if (updateSearchProducts) {
          ref.read(searchProductsProvider.notifier).updateCartQnty(
                id: product.id,
                qnty: product.cartQnty,
              );
        }

        state = AsyncData(products);

        return response;
      },
    );
  }

  Future<void> removeItem(CartProduct product) async {
    final productsRepo = ref.read(cartRepositoryProvider);

    final eitherType = await productsRepo.removeProduct(product);

    eitherType.fold(
      (exception) => throw exception,
      (response) {
        final products = state.valueOrNull?.toList() ?? <CartProduct>[];

        /// remove the cart product
        // ignore: cascade_invocations
        products.removeWhere((element) => element.id == product.id);

        ref.read(searchProductsProvider.notifier).updateCartQnty(
              id: product.id,
              qnty: 0,
            );

        state = AsyncData(products);

        return response;
      },
    );
  }

  Future<void> placeOrder() async {
    final productsRepo = ref.read(cartRepositoryProvider);

    final eitherType = await productsRepo.placeOrder();

    eitherType.fold(
      (exception) => throw exception,
      (response) {
        final products = state.valueOrNull?.toList() ?? <CartProduct>[]
          ..clear();

        ref.read(searchProductsProvider.notifier).clearCart();

        state = AsyncData(products);

        return response;
      },
    );
  }
}
