import 'dart:typed_data';

import 'package:auto_parts/src/features/auth/presentation/providers/auth_user_provider.dart';
import 'package:auto_parts/src/features/invoices/domain/models/invoice_model.dart';
import 'package:auto_parts/src/features/invoices/domain/models/invoices_filter/invoices_filter_model.dart';
import 'package:auto_parts/src/features/invoices/domain/repositories/invoices_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'invoices_provider.g.dart';

@riverpod
class InvoicesFilterProvider extends _$InvoicesFilterProvider {
  @override
  InvoicesFilter build() {
    return InvoicesFilter(
      startDate: DateTime.now().subtract(const Duration(days: 30)),
      endDate: DateTime.now(),
    );
  }

  // ignore: use_setters_to_change_properties
  void updateFilter(InvoicesFilter filter) {
    state = filter;
  }
}

@riverpod
class InvoicesProvider extends _$InvoicesProvider {
  @override
  FutureOr<List<Invoice>> build() async {
    ref.watch(authUserProvider);

    final filter = ref.watch(invoicesFilterProvider);

    return _fetchInvoices(filter);
  }

  Future<List<Invoice>> _fetchInvoices(InvoicesFilter filter) async {
    final productsRepo = ref.read(invoicesRepositoryProvider);

    final eitherType = await productsRepo.fetchInvoices(filter);

    return eitherType.fold(
      (exception) => throw exception,
      (response) {
        return response;
      },
    );
  }

  Future<Uint8List?> downloadInvoice(Invoice invoice) async {
    return ref.read(invoicesRepositoryProvider).downloadFile(invoice);

    // if (result != null) {
    //   /// Get the download folder path
    //   final downloadPath = await getDownloadPath();

    //   final name = invoice.id.replaceAll('/', '-');

    //   if (downloadPath != null) {
    //     /// Construct the full file path
    //     final filePath = '$downloadPath/$name.pdf';

    //     /// Save the file to the Downloads folder
    //     final file = File(filePath);
    //     await file.writeAsBytes(result);

    //     log('File saved to: $filePath');
    //   } else {
    //     log('Failed to access the downloads folder.');
    //   }
    // }
  }

  // Future<String?> getDownloadPath() async {
  //   if (Platform.isAndroid) {
  //     // Request permission to access external storage (Android 11+ requires MANAGE_EXTERNAL_STORAGE)
  //     if (await Permission.storage.request().isGranted) {
  //       final directory = Directory('/storage/emulated/0/Download');
  //       if (directory.existsSync()) {
  //         return directory.path;
  //       }
  //     }
  //   } else if (Platform.isIOS) {
  //     // For iOS, we can only save in the app's document directory or share the file
  //     final directory = await getApplicationDocumentsDirectory();
  //     return directory.path;
  //   }
  //   return null;
  // }
}
