// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:auto_parts/src/features/api_services/domain/app_exceptions.dart';

class ApiResponse {
  ApiResponse({
    required this.statusCode,
    this.statusMessage,
    this.data = const <dynamic, dynamic>{},
  });

  factory ApiResponse.empty() => ApiResponse(
        statusCode: 0,
        statusMessage: '',
      );

  final int statusCode;
  final String? statusMessage;
  final dynamic data;

  @override
  String toString() {
    return 'statusCode=$statusCode\nstatusMessage=$statusMessage\n data=$data';
  }

  @override
  // ignore: avoid_equals_and_hash_code_on_mutable_classes
  bool operator ==(covariant ApiResponse other) {
    if (identical(this, other)) return true;

    return other.statusCode == statusCode &&
        other.statusMessage == statusMessage &&
        other.data == data;
  }

  @override
  // ignore: avoid_equals_and_hash_code_on_mutable_classes
  int get hashCode =>
      statusCode.hashCode ^ statusMessage.hashCode ^ data.hashCode;
}

extension ResponseExtension on ApiResponse {
  (AppException?, ApiResponse) get toRight => (null, this);
}
