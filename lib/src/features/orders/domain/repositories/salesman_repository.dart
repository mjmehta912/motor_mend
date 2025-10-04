import 'dart:developer';

import 'package:auto_parts/src/common/models/either.dart';
import 'package:auto_parts/src/features/api_services/api_client.dart';
import 'package:auto_parts/src/features/api_services/api_services.dart';
import 'package:auto_parts/src/features/api_services/domain/app_exceptions.dart';
import 'package:auto_parts/src/features/api_services/utils/api_urls.dart';
import 'package:auto_parts/src/features/orders/domain/salesmen/salesman_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'salesman_repository.g.dart';

class SalesmanRepository {
  SalesmanRepository({required this.apiClient});

  final ApiClient apiClient;

  Future<Either<AppException, List<Salesman>>> fetchSalesmen() async {
    try {
      log('SalesmanRepo: Calling API...');

      final eitherType = await apiClient.get(
        ApiUrls.getSalesmen,
      );

      return eitherType.fold(
        (exception) {
          log('SalesmanRepo: API Exception - ${exception.message}');
          return Left(exception);
        },
        (response) {
          try {
            log('SalesmanRepo: Response received - ${response.data.runtimeType}');

            // Handle the response structure
            List<dynamic> dataList;

            if (response.data is Map<String, dynamic>) {
              final responseMap = response.data as Map<String, dynamic>;
              log('SalesmanRepo: Response is a map with keys: ${responseMap.keys}');

              if (responseMap.containsKey('data')) {
                dataList = responseMap['data'] as List;
                log('SalesmanRepo: Found data array with ${dataList.length} items');
              } else {
                log('SalesmanRepo: No data key found');
                return const Right([]);
              }
            } else if (response.data is List) {
              log('SalesmanRepo: Response is a direct list');
              dataList = response.data as List;
            } else {
              log('SalesmanRepo: Unknown response type');
              return const Right([]);
            }

            final salesmen = <Salesman>[];

            for (var i = 0; i < dataList.length; i++) {
              try {
                final item = dataList[i] as Map<String, dynamic>;
                log('SalesmanRepo: Parsing item $i - $item');
                final salesman = Salesman.fromJson(item);
                salesmen.add(salesman);
              } catch (e) {
                log('SalesmanRepo: Error parsing item $i - $e');
              }
            }

            log('SalesmanRepo: Successfully parsed ${salesmen.length} salesmen');
            return Right(salesmen);
          } catch (e, stackTrace) {
            log('SalesmanRepo: Parsing error - $e');
            log('SalesmanRepo: Stack - $stackTrace');
            return Right(const []);
          }
        },
      );
    } catch (e, stackTrace) {
      log('SalesmanRepo: Unexpected error - $e');
      log('SalesmanRepo: Stack - $stackTrace');
      return Left(
        AppException(
          message: e.toString(),
          statusCode: 0,
          identifier: 'SALESMAN_FETCH_ERROR',
        ),
      );
    }
  }
}

@riverpod
class SalesmanRepositoryProvider extends _$SalesmanRepositoryProvider {
  @override
  SalesmanRepository build() {
    return SalesmanRepository(apiClient: ref.watch(apiServiceProvider));
  }
}
