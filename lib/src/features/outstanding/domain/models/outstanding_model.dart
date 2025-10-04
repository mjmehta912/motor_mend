import 'package:freezed_annotation/freezed_annotation.dart';

part 'outstanding_model.freezed.dart';
part 'outstanding_model.g.dart';

@freezed
class Outstanding with _$Outstanding {
  const factory Outstanding({
    @JsonKey(name: 'Date', defaultValue: '') required String date,
    @JsonKey(name: 'INVNO', defaultValue: '') required String invoiceNumber,
    @JsonKey(name: 'AMOUNT', defaultValue: 0) required num total,
    @JsonKey(name: 'OUTSTANDING', defaultValue: 0) required num outstanding,
  }) = _Outstanding;

  factory Outstanding.fromJson(Map<String, dynamic> json) =>
      _$OutstandingFromJson(json);
}
