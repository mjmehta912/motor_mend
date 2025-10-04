import 'package:auto_parts/src/features/invoices/domain/models/invoice_details/invoice_details_model.dart';
import 'package:auto_parts/src/features/invoices/domain/models/invoice_model.dart';
import 'package:auto_parts/src/features/invoices/domain/repositories/invoices_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'invoice_details_provider.g.dart';

@riverpod
class InvoiceDetailsProvider extends _$InvoiceDetailsProvider {
  @override
  Future<InvoiceDetails> build(Invoice invoice) async {
    final repo = ref.read(invoicesRepositoryProvider);

    final eitherType = await repo.fetchInvoiceDetails(invoice);

    return eitherType.fold(
      (exception) {
        throw exception;
      },
      (invoiceDetails) {
        return invoiceDetails;
      },
    );
  }
}
