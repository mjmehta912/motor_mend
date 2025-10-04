import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_model.freezed.dart';
part 'order_model.g.dart';

@freezed
class Order with _$Order {
  const factory Order({
    @JsonKey(name: 'InvNo', defaultValue: '') required String invNo,
    @JsonKey(name: 'Date', defaultValue: '') required String date,
    @JsonKey(name: 'PCode', defaultValue: '') required String pCode,
    @JsonKey(name: 'PNAME', defaultValue: '') required String pName,
    @JsonKey(name: 'SECode', defaultValue: '') required String seCode,
    @JsonKey(name: 'SENAME') String? seName,
    @JsonKey(name: 'Status', defaultValue: 0) required int status,
  }) = _Order;

  factory Order.fromJson(Map<String, dynamic> json) => _$OrderFromJson(json);
}

@freezed
class OrderResponse with _$OrderResponse {
  const factory OrderResponse({
    @JsonKey(name: 'count', defaultValue: 0) required int count,
    @JsonKey(name: 'data', defaultValue: []) required List<Order> data,
  }) = _OrderResponse;

  factory OrderResponse.fromJson(Map<String, dynamic> json) =>
      _$OrderResponseFromJson(json);
}
