import 'dart:developer';

import 'package:auto_parts/src/features/orders/domain/repositories/salesman_repository.dart';
import 'package:auto_parts/src/features/orders/domain/salesmen/salesman_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'salesman_provider.g.dart';

@Riverpod(keepAlive: true)
class SalesmanProvider extends _$SalesmanProvider {
  @override
  FutureOr<List<Salesman>> build() async {
    log('SalesmanProvider: Starting to fetch salesmen');
    return _fetchSalesmen();
  }

  Future<List<Salesman>> _fetchSalesmen() async {
    try {
      final repo = ref.read(salesmanRepositoryProvider);
      log('SalesmanProvider: Repository obtained');

      final eitherType = await repo.fetchSalesmen();
      log('SalesmanProvider: API call completed');

      return eitherType.fold(
        (exception) {
          log('SalesmanProvider: Exception received - ${exception.message}');
          throw Exception('Failed to load salesmen: ${exception.message}');
        },
        (response) {
          log('SalesmanProvider: Success - ${response.length} salesmen loaded');
          return response;
        },
      );
    } catch (e, stackTrace) {
      log('SalesmanProvider: Unexpected error - $e');
      log('Stack trace: $stackTrace');
      rethrow;
    }
  }
}
