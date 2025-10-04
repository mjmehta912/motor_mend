import 'dart:developer';

import 'package:auto_parts/src/common/models/either.dart';
import 'package:auto_parts/src/features/api_services/api_client.dart';
import 'package:auto_parts/src/features/api_services/api_services.dart';
import 'package:auto_parts/src/features/api_services/domain/app_exceptions.dart';
import 'package:auto_parts/src/features/api_services/utils/api_urls.dart';
import 'package:auto_parts/src/features/orders/domain/order/order_model.dart';
import 'package:intl/intl.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'order_repository.g.dart';

class OrderRepository {
  OrderRepository({required this.apiClient});

  final ApiClient apiClient;

  Future<Either<AppException, OrderResponse>> fetchOrders({
    required String seCode,
    required DateTime fromDate,
    required DateTime toDate,
    required int pageNumber,
    required int pageSize,
    int? status,
  }) async {
    final dateFormat = DateFormat('yyyy-MM-dd');

    final body = {
      'SECODE': seCode,
      'FromDate': dateFormat.format(fromDate),
      'ToDate': dateFormat.format(toDate),
      'PageNumber': pageNumber,
      'PageSize': pageSize,
      'Status': status ?? -1,
    };

    log('fetchOrders: $body');

    final eitherType = await apiClient.post(
      ApiUrls.orders, // Add this to your ApiUrls class
      body: body,
    );

    return eitherType.fold(
      (exception) {
        log(exception.statusCode.toString());
        return Left(exception);
      },
      (response) {
        try {
          log('Response: ${response.data}');

          final orderResponse = OrderResponse.fromJson(
            response.data as Map<String, dynamic>,
          );
          log('Count: ${orderResponse.count}, Items: ${orderResponse.data.length}');
          return Right(orderResponse);
        } catch (e) {
          log('Error: $e');
          return const Right(OrderResponse(count: 0, data: []));
        }
      },
    );
  }
}

@riverpod
class OrderRepositoryProvider extends _$OrderRepositoryProvider {
  @override
  OrderRepository build() {
    return OrderRepository(apiClient: ref.watch(apiServiceProvider));
  }
}

// import 'dart:developer';

// import 'package:auto_parts/src/common/models/either.dart';
// import 'package:auto_parts/src/features/api_services/api_client.dart';
// import 'package:auto_parts/src/features/api_services/api_services.dart';
// import 'package:auto_parts/src/features/api_services/domain/app_exceptions.dart';
// import 'package:auto_parts/src/features/api_services/utils/api_urls.dart';
// import 'package:auto_parts/src/features/orders/domain/order/order_model.dart';
// import 'package:intl/intl.dart';
// import 'package:riverpod_annotation/riverpod_annotation.dart';

// part 'order_repository.g.dart';

// class OrderRepository {
//   OrderRepository({required this.apiClient});

//   final ApiClient apiClient;

//   Future<Either<AppException, OrderResponse>> fetchOrders({
//     required String seCode,
//     required DateTime fromDate,
//     required DateTime toDate,
//     required int pageNumber,
//     required int pageSize,
//     int? status,
//   }) async {
//     final dateFormat = DateFormat('yyyy-MM-dd');

//     final body = {
//       'SECODE': seCode,
//       'FromDate': dateFormat.format(fromDate),
//       'ToDate': dateFormat.format(toDate),
//       'PageNumber': pageNumber,
//       'PageSize': pageSize,
//       'Status': status ?? -1,
//     };

//     log('fetchOrders: $body');

//     final eitherType = await apiClient.post(
//       ApiUrls.orders,
//       body: body,
//     );

//     return eitherType.fold(
//       (exception) {
//         log(exception.statusCode.toString());
//         return Left(exception);
//       },
//       (response) {
//         try {
//           log(response.data.toString());

//           if (response.data is List) {
//             final data = response.data as List;
//             final orders = data
//                 .map((e) => Order.fromJson(e as Map<String, dynamic>))
//                 .toList();
//             return Right(OrderResponse(count: orders.length, data: orders));
//           } else {
//             final orderResponse = OrderResponse.fromJson(
//               response.data as Map<String, dynamic>,
//             );
//             return Right(orderResponse);
//           }
//         } catch (e) {
//           log(e.toString());
//           return const Right(OrderResponse(count: 0, data: []));
//         }
//       },
//     );
//   }
// }

// @riverpod
// class OrderRepositoryProvider extends _$OrderRepositoryProvider {
//   @override
//   OrderRepository build() {
//     return OrderRepository(apiClient: ref.watch(apiServiceProvider));
//   }
// }
