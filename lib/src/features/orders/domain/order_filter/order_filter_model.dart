import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_filter_model.freezed.dart';

@freezed
class OrderFilter with _$OrderFilter {
  const factory OrderFilter({
    required String seCode,
    required DateTime fromDate,
    required DateTime toDate,
    required int? status,
  }) = _OrderFilter;
}
