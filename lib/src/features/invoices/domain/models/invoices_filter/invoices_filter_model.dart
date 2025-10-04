import 'package:auto_parts/src/features/invoices/utils/invoice_status.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'invoices_filter_model.freezed.dart';
part 'invoices_filter_model.g.dart';

@freezed
class InvoicesFilter with _$InvoicesFilter {
  const factory InvoicesFilter({
    String? invoiceNumber,
    DateTime? startDate,
    DateTime? endDate,
    List<InvoiceStatus>? statuses,
  }) = _InvoicesFilter;

  factory InvoicesFilter.fromJson(Map<String, Object?> json) =>
      _$InvoicesFilterFromJson(json);
}
