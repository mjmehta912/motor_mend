// ignore_for_file: lines_longer_than_80_chars

import 'dart:typed_data';

import 'package:auto_parts/src/features/auth/presentation/providers/auth_user_provider.dart';
import 'package:auto_parts/src/features/outstanding/domain/models/outstanding_filter/outstanding_filter_model.dart';
import 'package:auto_parts/src/features/outstanding/domain/models/outstanding_model.dart';
import 'package:auto_parts/src/features/outstanding/domain/repositories/outstanding_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'outstanding_provider.g.dart';

@riverpod
class OutstandingFilterProvider extends _$OutstandingFilterProvider {
  @override
  OutstandingFilter build() {
    return OutstandingFilter(
      startDate: DateTime.now().subtract(const Duration(days: 30)),
      endDate: DateTime.now(),
    );
  }

  // ignore: use_setters_to_change_properties
  void updateFilter(OutstandingFilter filter) {
    state = filter;
  }
}

@riverpod
class OutstandingProvider extends _$OutstandingProvider {
  @override
  FutureOr<List<Outstanding>> build() async {
    ref.watch(authUserProvider);

    final filter = ref.watch(outstandingFilterProvider);

    return _fetchInvoices(filter);
  }

  Future<List<Outstanding>> _fetchInvoices(OutstandingFilter filter) async {
    final productsRepo = ref.read(outstandingRepositoryProvider);

    final eitherType = await productsRepo.fetchOutstanding(filter);

    return eitherType.fold(
      (exception) => throw exception,
      (response) {
        return response;
      },
    );
  }

  Future<Uint8List?> downloadLedger() async {
    final filter = ref.read(outstandingFilterProvider);

    return ref.read(outstandingRepositoryProvider).downloadFile(filter);

    // if (result != null) {
    //   /// Get the download folder path
    //   final downloadPath = await getDownloadPath();

    //   final name =
    //       'outstanding-${DateTime.now().day}-${DateTime.now().month}-${DateTime.now().year}_${DateTime.now().hour}-${DateTime.now().minute}-${DateTime.now().second}';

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
