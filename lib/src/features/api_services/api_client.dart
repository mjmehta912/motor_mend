import 'dart:typed_data';

import 'package:auto_parts/src/common/models/either.dart';
import 'package:auto_parts/src/features/api_services/domain/api_response.dart';
import 'package:auto_parts/src/features/api_services/domain/app_exceptions.dart';
import 'package:auto_parts/src/features/api_services/network_service.dart';
import 'package:auto_parts/src/features/api_services/utils/api_urls.dart';
import 'package:auto_parts/src/features/api_services/utils/exception_handler_mixin.dart';
import 'package:dio/dio.dart';

typedef ApiClientException = DioException;
typedef ApiClientResponse<T> = Response<T>;
typedef ApiClientRequestOptions = RequestOptions;
// typedef _ResponseData = Map<String, Object?>;

extension ApiClientExceptionX on ApiClientException {
  String? get responseMessage {
    final data = response?.data;

    if (data is! Map) return null;

    return (response?.data as Map?)?['message'] as String?;
  }
}

/// An API client that makes network requests.
///
/// This class is meant to be seen as a
/// representation of the common API contract
/// or API list (such as Swagger or Postman) given by the backend.
///
/// This class does not maintain authentication state,
/// but rather receive the token
/// from external source.
///
/// When a widget or provider wants to make a network request, it should not
/// instantiate this class, but instead call the provider that exposes an object
/// of this type.
class ApiClient extends NetworkService with ExceptionHandlerMixin {
  /// Creates an [ApiClient] with default options.
  ApiClient({this.customerId}) : _httpClient = Dio(_defaultOptions);

  /// Creates an [ApiClient] with [token] set for authorization.
  ApiClient.withToken(String token, {this.customerId})
      : _httpClient = Dio(
          _defaultOptions.copyWith()
            ..headers['Authorization'] = 'Bearer $token',
        );

  static final BaseOptions _defaultOptions = BaseOptions(
    baseUrl: ApiUrls.baseUrl,
  );

  final Dio _httpClient;

  Dio get httpClient => _httpClient;

  final String? customerId;

  @override
  String toString() {
    return 'ApiClient(baseUrl: ${_httpClient.options.baseUrl}, '
        ' _httpClient.options.headers["Authorization"]:'
        ' ${_httpClient.options.headers['Authorization']})';
  }

  @override
  Map<String, Object> get headers => {
        'accept': 'application/json',
        'content-type': 'application/json',
      };

  @override
  Map<String, dynamic>? updateHeader(Map<String, dynamic> data) {
    final header = {...data, ...headers};
    _httpClient.options.headers = header;

    return header;
  }

  @override
  Future<Either<AppException, ApiResponse>> post(
    String endpoint, {
    Map<String, dynamic>? params,
    Map<String, dynamic>? body,
  }) {
    final mergedBody = {
      ...?body,
      'PCODE': customerId, // Adding the default parameter dynamically
    };

    final mergedParams = {
      ...?params,
      if (params != null)
        'PCODE': customerId, // Adding the default parameter dynamically
    };

    final res = handleException(
      () => _httpClient.post(
        endpoint,
        data: mergedBody,
        queryParameters: mergedParams,
      ),
      endpoint: endpoint,
      // refreshToken: refreshToken,
    );
    return res;
  }

  @override
  Future<Either<AppException, ApiResponse>> put(
    String endpoint, {
    Map<String, dynamic>? body,
  }) {
    final mergedBody = {
      ...?body,
      'PCODE': customerId, // Adding the default parameter dynamically
    };

    final res = handleException(
      () => _httpClient.put(
        endpoint,
        data: mergedBody,
      ),
      endpoint: endpoint,
      // refreshToken: refreshToken,
    );
    return res;
  }

  @override
  Future<Either<AppException, ApiResponse>> get(
    String endpoint, {
    Map<String, dynamic>? params,
  }) {
    final mergeParams = {
      ...?params,
      'PCODE': customerId, // Adding the default parameter dynamically
    };

    final res = handleException(
      () => _httpClient.get(
        endpoint,
        queryParameters: mergeParams,
      ),
      endpoint: endpoint,
      // refreshToken: refreshToken,
    );
    return res;
  }

  /// download pdf file return as a byte array
  Future<Either<AppException, Uint8List>> downloadPdf(
    String endpoint, {
    Map<String, dynamic>? params,
    Map<String, dynamic>? body,
  }) async {
    final mergedBody = {
      ...?body,
      'PCODE': customerId, // Adding the default parameter dynamically
    };

    final mergedParams = {
      ...?params,
      if (params != null)
        'PCODE': customerId, // Adding the default parameter dynamically
    };

    try {
      final response = await _httpClient.post<Uint8List>(
        endpoint,
        data: mergedBody,
        queryParameters: mergedParams,
        options: Options(
          responseType: ResponseType.bytes,
        ),
      );

      return Right(response.data!);
    } on DioException catch (e) {
      return Left(
        AppException(
          statusCode: e.response?.statusCode ?? 500,
          identifier: 'downloadPdf',
          message: e.responseMessage ?? e.toString(),
        ),
      );
    } catch (e) {
      return Left(
        AppException(
          statusCode: 500,
          identifier: 'downloadPdf',
          message: e.toString(),
        ),
      );
    }
  }

  // //  MultipartRequest POST
  // Future<Response> postMultipartRequest(String endpoint,
  //     {Map<String, String>? fields,
  //     required Uint8List file,
  //     String? imageField}) async {
  //   final FormData formData = FormData.fromMap({
  //     imageField ?? 'image': MultipartFile.fromBytes(file,
  //         filename: 'image_${Random().nextInt(100)}.webp'),
  //   });
  //   Options? options;

  //   if (fields != null) {
  //     fields.forEach((key, value) {
  //       formData.fields.add(MapEntry(key, value));
  //     });
  //   }
  //   final Response<dynamic> response = await dio.post(
  //     endpoint,
  //     data: formData,
  //     options: options,
  //   );

  //   return response;
  // }
}
