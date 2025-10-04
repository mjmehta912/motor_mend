import 'dart:developer';
import 'dart:io';

import 'package:auto_parts/src/common/models/either.dart';
import 'package:auto_parts/src/features/api_services/domain/api_response.dart';
import 'package:auto_parts/src/features/api_services/domain/app_exceptions.dart';
import 'package:auto_parts/src/features/api_services/network_service.dart';
import 'package:dio/dio.dart';

mixin ExceptionHandlerMixin on NetworkService {
  Future<Either<AppException, ApiResponse>> handleException<T extends Object>(
    Future<Response<dynamic>> Function() handler, {
    String endpoint = '',
    Future<String?> Function()? refreshToken,
  }) async {
    try {
      final res = await handler();
      final data = res.data;

      // LocalDb.instance.setTokenIntents(0);
      // return Right(
      //   ApiResponse(
      //     statusCode: res.statusCode ?? 200,
      //     data: data is Map && data['data'] != null ? data['data'] : data,
      //     statusMessage:
      //         data is Map ? data['message'] as String? : res.statusMessage,
      //   ),
      // );
      return Right(
        ApiResponse(
          statusCode: res.statusCode ?? 200,
          data: data is Map &&
                  data.containsKey('data') &&
                  !data.containsKey('count')
              ? data['data'] // Extract only if there's 'data' but NO 'count'
              : data, // Keep full response if 'count' exists
          statusMessage:
              data is Map ? data['message'] as String? : res.statusMessage,
        ),
      );
    } catch (e) {
      var message = '';
      var identifier = '';
      var statusCode = 0;
      switch (e.runtimeType) {
        case SocketException:
          e as SocketException;
          message = 'Unable to connect to the server.';
          statusCode = 0;
          identifier = 'Socket Exception ${e.message}\n at  $endpoint';

        case DioException:
          e as DioException;
          statusCode = e.response?.statusCode ?? 1;

          if (statusCode == 401) {
            final token = await refreshToken?.call();
            if (token != null) {
              return handleException(handler, endpoint: endpoint);
            }
          }
          message = _getServerErroMessage(e.response?.data);

          identifier = 'DioException ${e.message} \nat  $endpoint';

        default:
          message = 'Unknown error occurred';
          statusCode = 2;
          identifier = 'Unknown error $e\n at $endpoint';
      }
      // return (
      //   AppException(
      //     message: message,
      //     code: statusCode.toString(),
      //     identifier: identifier,
      //   ),
      //   ApiResponse(
      //     statusCode: statusCode,
      //     data: e.toString(),
      //     statusMessage: message,
      //   )
      // );
      return Left(
        AppException(
          message: message,
          statusCode: statusCode,
          identifier: identifier,
        ),
      );
    }
  }

  String _getServerErroMessage(dynamic data) {
    log('error data: $data');
    if (data is String) return data;
    if (data is! Map<String, dynamic>) return 'Ups! something went wrong.';

    final key = data.keys.firstWhere(
      (key) => key.contains('error'),
      orElse: () => 'not_found_key',
    );
    if (key == 'not_found_key') return 'Ups! key not found.';

    return _checkType(data[key]);
  }

  String _checkType(dynamic data) {
    if (data is String) return data;
    if (data is List) return data.first.toString();
    if (data is Map<String, dynamic>) return data.values.first.toString();
    return data.toString();
  }
}
