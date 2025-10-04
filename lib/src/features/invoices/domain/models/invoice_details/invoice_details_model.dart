import 'package:freezed_annotation/freezed_annotation.dart';
part 'invoice_details_model.freezed.dart';
part 'invoice_details_model.g.dart';

@freezed
class InvoiceDetails with _$InvoiceDetails {
  const factory InvoiceDetails({
    required String id,
    required String invoiceNumber,
    String? invoiceDate,
    required String amount,
    required List<InvoiceProduct> products,
  }) = _InvoiceDetails;
}

@freezed
class InvoiceProduct with _$InvoiceProduct {
  const factory InvoiceProduct({
    @JsonKey(name: 'itemName', defaultValue: '') required String name,
    @JsonKey(name: 'partCode', defaultValue: '') required String partCode,
    @JsonKey(name: 'qty', defaultValue: '') required String qnty,
    @JsonKey(name: 'unit', defaultValue: '') required String unit,
    @JsonKey(name: 'rate', defaultValue: '') required String rate,
    @JsonKey(name: 'amount', defaultValue: '') required String amount,
  }) = _InvoiceProduct;

  factory InvoiceProduct.fromJson(Map<String, dynamic> json) =>
      _$InvoiceProductFromJson(json);
}
