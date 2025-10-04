import 'package:freezed_annotation/freezed_annotation.dart';
part 'ledger_filter_model.freezed.dart';
part 'ledger_filter_model.g.dart';

@freezed
class LedgerFilter with _$LedgerFilter {
  const factory LedgerFilter({
    DateTime? startDate,
    DateTime? endDate,
  }) = _LedgerFilter;

  factory LedgerFilter.fromJson(Map<String, Object?> json) =>
      _$LedgerFilterFromJson(json);
}
