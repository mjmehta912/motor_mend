import 'dart:developer';
import 'dart:typed_data';

import 'package:auto_parts/src/common/models/either.dart';
import 'package:auto_parts/src/features/api_services/api_client.dart';
import 'package:auto_parts/src/features/api_services/api_services.dart';
import 'package:auto_parts/src/features/api_services/domain/app_exceptions.dart';
import 'package:auto_parts/src/features/api_services/utils/api_urls.dart';
import 'package:auto_parts/src/features/invoices/domain/models/invoice_details/invoice_details_model.dart';
import 'package:auto_parts/src/features/invoices/domain/models/invoice_model.dart';
import 'package:auto_parts/src/features/invoices/domain/models/invoices_filter/invoices_filter_model.dart';
import 'package:auto_parts/src/features/invoices/utils/invoice_status.dart';
import 'package:auto_parts/src/utils/extensions/app_date_time_extension.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'invoices_repository.g.dart';

class InvoicesRepository {
  InvoicesRepository({required this.apiClient});

  final ApiClient apiClient;

  Future<Either<AppException, List<Invoice>>> fetchInvoices(
    InvoicesFilter filter,
  ) async {
    final body = {
      'FromDate': filter.startDate!.dateForDB,
      'ToDate': filter.endDate!.dateForDB,
      'Status': (filter.statuses?.isEmpty ?? true) ||
              filter.statuses!.length == InvoiceStatus.values.length
          ? 'ALL'
          : filter.statuses
                  ?.map(
                    (e) => e.stringDB,
                  )
                  .join(',') ??
              'ALL',
      'INVNO': filter.invoiceNumber ?? '',
    };

    log('body: $body');

    final eitherType = await apiClient.post(
      ApiUrls.getInvoices,
      body: body,
    );

    return eitherType.fold(
      (exception) {
        return Left(exception);
      },
      (response) {
        try {
          log('response: $response');
          final data = response.data as List;

          final invoices = data
              .map((e) => Invoice.fromJson(e as Map<String, dynamic>))
              .toList();

          return Right(invoices);
        } catch (e) {
          log(e.toString());
          return const Right([]);
        }
      },
    );
  }

  Future<Uint8List?> downloadFile(Invoice invoice) async {
    final body = {
      'INVNO': invoice.id,
      'YearID': invoice.yearId,
      'BOOKCODE': invoice.bookCode,
      'DBC': invoice.dbc,
    };

    final eitherType = await apiClient.downloadPdf(
      ApiUrls.getInvoicePdf,
      body: body,
    );

    return eitherType.fold(
      (exception) {
        return null;
      },
      (response) {
        return response;
      },
    );
  }

  Future<Either<AppException, InvoiceDetails>> fetchInvoiceDetails(
    Invoice invoice,
  ) async {
    final body = {
      'INVNO': invoice.id,
      'YearID': invoice.yearId,
      'BOOKCODE': invoice.bookCode,
      'DBC': invoice.dbc,
    };

    log('body: $body');

    final eitherType = await apiClient.post(
      ApiUrls.getInvoiceDetails,
      body: body,
    );

    return eitherType.fold(
      (exception) {
        return Left(exception);
      },
      (response) {
        try {
          log('response: $response');
          final data = response.data as List;

          final products = data
              .map((e) => InvoiceProduct.fromJson(e as Map<String, dynamic>))
              .toList();

          final invoiceDetails = InvoiceDetails(
            id: invoice.id,
            invoiceNumber: invoice.id,
            invoiceDate: invoice.date,
            amount: invoice.amount.toStringAsFixed(2),
            products: products,
          );

          return Right(invoiceDetails);
        } catch (e) {
          log(e.toString());
          return const Right(
            InvoiceDetails(
              id: '',
              invoiceNumber: '',
              products: [],
              amount: '',
            ),
          );
        }
      },
    );
  }
}

@riverpod
class InvoicesRepositoryProvider extends _$InvoicesRepositoryProvider {
  @override
  InvoicesRepository build() {
    return InvoicesRepository(apiClient: ref.watch(apiServiceProvider));
  }
}
