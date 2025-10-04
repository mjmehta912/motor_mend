import 'package:freezed_annotation/freezed_annotation.dart';
part 'outstanding_filter_model.freezed.dart';
part 'outstanding_filter_model.g.dart';

@freezed
class OutstandingFilter with _$OutstandingFilter {
  const factory OutstandingFilter({
    String? invoiceNumber,
    DateTime? startDate,
    DateTime? endDate,
  }) = _OutstandingFilter;

  factory OutstandingFilter.fromJson(Map<String, Object?> json) =>
      _$OutstandingFilterFromJson(json);
}
