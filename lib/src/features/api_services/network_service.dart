import 'package:auto_parts/src/common/models/either.dart';
import 'package:auto_parts/src/features/api_services/domain/api_response.dart';
import 'package:auto_parts/src/features/api_services/domain/app_exceptions.dart';

abstract class NetworkService {
  Map<String, Object> get headers;

  void updateHeader(Map<String, dynamic> data);

  Future<Either<AppException, ApiResponse>> get(
    String endpoint, {
    Map<String, dynamic>? params,
  });

  Future<Either<AppException, ApiResponse>> post(
    String endpoint, {
    Map<String, dynamic>? body,
  });

  Future<Either<AppException, ApiResponse>> put(
    String endpoint, {
    Map<String, dynamic>? body,
  });
}
