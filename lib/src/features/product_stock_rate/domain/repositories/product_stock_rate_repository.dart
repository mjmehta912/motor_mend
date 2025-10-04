import 'dart:developer';

import 'package:auto_parts/src/common/models/either.dart';
import 'package:auto_parts/src/features/api_services/api_client.dart';
import 'package:auto_parts/src/features/api_services/api_services.dart';
import 'package:auto_parts/src/features/api_services/domain/app_exceptions.dart';
import 'package:auto_parts/src/features/api_services/utils/api_urls.dart';
import 'package:auto_parts/src/features/product_stock_rate/domain/product_stock_rate/product_stock_rate_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'product_stock_rate_repository.g.dart';

class ProductStockRateRepository {
  ProductStockRateRepository({required this.apiClient});

  final ApiClient apiClient;

  Future<Either<AppException, List<ProductStockRate>>> fetchProducts(
    String searchText,
    int page,
  ) async {
    final body = {
      'SearchText': searchText,
      'PageSize': 10,
      'PageNumber': page,
    };

    log('fetchProducts: $body');

    final eitherType = await apiClient.post(
      ApiUrls.getProductStockRate,
      body: body,
    );

    return eitherType.fold(
      (exception) {
        log(exception.statusCode.toString());
        return Left(exception);
      },
      (response) {
        try {
          log(response.data.toString());
          final data = response.data as List;

          final products = data
              .map((e) => ProductStockRate.fromJson(e as Map<String, dynamic>))
              .toList();

          return Right(products);
        } catch (e) {
          log(e.toString());
          return const Right([]);
        }
      },
    );
  }
}

@riverpod
class ProductStockRateRepositoryProvider
    extends _$ProductStockRateRepositoryProvider {
  @override
  ProductStockRateRepository build() {
    return ProductStockRateRepository(apiClient: ref.watch(apiServiceProvider));
  }
}
