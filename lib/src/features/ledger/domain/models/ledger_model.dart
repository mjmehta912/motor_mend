import 'package:freezed_annotation/freezed_annotation.dart';

part 'ledger_model.freezed.dart';
part 'ledger_model.g.dart';

@freezed
class Ledger with _$Ledger {
  const factory Ledger({
    @JsonKey(name: 'ID') required int id,
    @JsonKey(name: 'DATE', defaultValue: '') required String date,
    @JsonKey(name: 'INVNO', defaultValue: '') required String number,
    @JsonKey(name: 'REMARKS', defaultValue: '') required String remarks,
    @JsonKey(name: 'PNAMEC', defaultValue: '') required String? type,
    @JsonKey(name: 'Debit') num? debit,
    @JsonKey(name: 'Credit') num? credit,
    @JsonKey(name: 'BALANCE', defaultValue: '') required String balance,
  }) = _Ledger;

  factory Ledger.fromJson(Map<String, dynamic> json) => _$LedgerFromJson(json);
}
