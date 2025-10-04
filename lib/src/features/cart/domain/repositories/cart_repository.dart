import 'dart:developer';

import 'package:auto_parts/src/common/models/either.dart';
import 'package:auto_parts/src/features/api_services/api_client.dart';
import 'package:auto_parts/src/features/api_services/api_services.dart';
import 'package:auto_parts/src/features/api_services/domain/app_exceptions.dart';
import 'package:auto_parts/src/features/api_services/utils/api_urls.dart';
import 'package:auto_parts/src/features/cart/domain/models/cart_product/cart_product_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'cart_repository.g.dart';

class CartRepository {
  CartRepository({required this.apiClient});

  final ApiClient apiClient;

  Future<Either<AppException, List<CartProduct>>> fetchProducts() async {
    final eitherType = await apiClient.get(
      ApiUrls.getCartItems,
    );

    return eitherType.fold(
      (exception) {
        log(exception.statusCode.toString());
        return Left(exception);
      },
      (response) {
        try {
          final data = response.data as List;

          final products = data
              .map((e) => CartProduct.fromJson(e as Map<String, dynamic>))
              .toList();

          return Right(products);
        } catch (e) {
          log(e.toString());
          return const Right([]);
        }
      },
    );
  }

  Future<Either<AppException, bool>> addUpdateProduct(
    CartProduct product,
  ) async {
    final body = {
      'ICODE': product.id,
      'QTY': product.cartQnty,
    };

    log(body.toString());

    final eitherType = await apiClient.post(
      ApiUrls.addUpdateCartItem,
      body: body,
    );

    return eitherType.fold(
      (exception) {
        log(exception.statusCode.toString());
        return Left(exception);
      },
      (response) {
        return const Right(true);
      },
    );
  }

  Future<Either<AppException, bool>> removeProduct(
    CartProduct product,
  ) async {
    final body = {
      'ICODE': product.id,
    };

    final eitherType = await apiClient.post(
      ApiUrls.removeCartItem,
      body: body,
    );

    return eitherType.fold(
      (exception) {
        log(exception.statusCode.toString());
        return Left(exception);
      },
      (response) {
        return const Right(true);
      },
    );
  }

  Future<Either<AppException, bool>> placeOrder() async {
    final eitherType = await apiClient.post(
      ApiUrls.placeOrder,
    );

    return eitherType.fold(
      (exception) {
        log(exception.statusCode.toString());
        return Left(exception);
      },
      (response) {
        return const Right(true);
      },
    );
  }
}

@riverpod
class CartRepositoryProvider extends _$CartRepositoryProvider {
  @override
  CartRepository build() {
    return CartRepository(apiClient: ref.watch(apiServiceProvider));
  }
}
