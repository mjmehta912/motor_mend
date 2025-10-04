import 'package:freezed_annotation/freezed_annotation.dart';

part 'invoice_model.freezed.dart';
part 'invoice_model.g.dart';

@freezed
class Invoice with _$Invoice {
  const factory Invoice({
    @JsonKey(name: 'INVNO') required String id,
    // required String name,
    @JsonKey(name: 'AMOUNT') required num amount,
    @JsonKey(name: 'Date') required String? date,
    @JsonKey(name: 'YearID') required num yearId,
    @JsonKey(name: 'BOOKCODE') required String bookCode,
    @JsonKey(name: 'DBC') required String dbc,
    @JsonKey(name: 'STATUS') required String? status,
  }) = _Invoice;

  factory Invoice.fromJson(Map<String, Object?> json) =>
      _$InvoiceFromJson(json);
}
