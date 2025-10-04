import 'dart:developer';

import 'package:auto_parts/src/features/auth/presentation/providers/auth_user_provider.dart';
import 'package:auto_parts/src/features/orders/domain/order/order_model.dart';
import 'package:auto_parts/src/features/orders/domain/order_filter/order_filter_model.dart';
import 'package:auto_parts/src/features/orders/domain/repositories/order_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'order_provider.g.dart';

@Riverpod(keepAlive: true)
class OrderFilterProvider extends _$OrderFilterProvider {
  @override
  OrderFilter build() {
    final now = DateTime.now();
    final firstDayOfMonth = DateTime(now.year, now.month, 1);

    return OrderFilter(
      seCode: '',
      fromDate: firstDayOfMonth,
      toDate: now,
      status: null, // null for all orders
    );
  }

  void updateFilter({required OrderFilter filter}) {
    state = filter;
  }
}

@riverpod
class OrderProvider extends _$OrderProvider {
  int _page = 1;
  bool _hasMore = true;
  int _totalCount = 0;

  @override
  FutureOr<List<Order>> build() async {
    ref
      ..watch(authUserProvider)
      ..watch(orderFilterProvider);

    _page = 1;
    _hasMore = true;
    _totalCount = 0;

    state = const AsyncData([]);
    state = const AsyncLoading();

    return _fetchOrders();
  }

  Future<List<Order>> _fetchOrders() async {
    final orderRepo = ref.read(orderRepositoryProvider);
    final filter = ref.read(orderFilterProvider);

    final eitherType = await orderRepo.fetchOrders(
      seCode: filter.seCode,
      fromDate: filter.fromDate,
      toDate: filter.toDate,
      pageNumber: _page,
      pageSize: 10,
      status: filter.status,
    );

    return eitherType.fold(
      (exception) => throw exception,
      (response) {
        final currentOrders = state.valueOrNull ?? [];

        log('Page: $_page, Current: ${currentOrders.length}, New: ${response.data.length}');

        // If response data is empty, no more pages available
        if (response.data.isEmpty) {
          _hasMore = false;
          _totalCount = response.count; // Will be 0 from API
          log('No more data - empty response');
          return currentOrders;
        }

        // If less than pageSize returned, this is the last page
        if (response.data.length < 10) {
          _hasMore = false;
          log('Last page - received ${response.data.length} items');
        }

        final newOrders = [...currentOrders, ...response.data];

        // If count is -1 (direct list), we don't know total, so don't update
        // Otherwise use the count from API
        if (response.count != -1) {
          _totalCount = response.count;
        }

        log('Total orders now: ${newOrders.length}, Total count: $_totalCount');

        return newOrders;
      },
    );
  }

  bool getHasMore() => _hasMore;

  int getTotalCount() => _totalCount;

  Future<void> loadMore() async {
    if (!_hasMore) return;

    _page++;
    state = AsyncData(await _fetchOrders());
  }
}
