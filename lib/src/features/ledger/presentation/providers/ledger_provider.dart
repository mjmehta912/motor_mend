// ignore_for_file: lines_longer_than_80_chars

import 'dart:typed_data';

import 'package:auto_parts/src/features/auth/presentation/providers/auth_user_provider.dart';
import 'package:auto_parts/src/features/ledger/domain/models/ledger_filter/ledger_filter_model.dart';
import 'package:auto_parts/src/features/ledger/domain/models/ledger_model.dart';
import 'package:auto_parts/src/features/ledger/domain/repositories/ledger_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'ledger_provider.g.dart';

@riverpod
class LedgerFilterProvider extends _$LedgerFilterProvider {
  @override
  LedgerFilter build() {
    return LedgerFilter(
      startDate: DateTime.now().subtract(const Duration(days: 30)),
      endDate: DateTime.now(),
    );
  }

  // ignore: use_setters_to_change_properties
  void updateFilter(LedgerFilter filter) {
    state = filter;
  }
}

@riverpod
class LedgerProvider extends _$LedgerProvider {
  @override
  FutureOr<List<Ledger>> build() async {
    ref.watch(authUserProvider);

    final filter = ref.watch(ledgerFilterProvider);

    return _fetchLedgers(filter);
  }

  Future<List<Ledger>> _fetchLedgers(LedgerFilter filter) async {
    final ledgerRepo = ref.read(ledgerRepositoryProvider);

    final eitherType = await ledgerRepo.fetchLedgers(filter);

    return eitherType.fold(
      (exception) => throw exception,
      (response) {
        final ledger =
            response.where((element) => element.balance.isNotEmpty).toList();

        return ledger;
      },
    );
  }

  Future<Uint8List?> downloadLedger() async {
    final filter = ref.read(ledgerFilterProvider);

    final result =
        await ref.read(ledgerRepositoryProvider).downloadFile(filter);

    return result;

    // if (result != null) {
    //   /// Get the download folder path
    //   final downloadPath = await getDownloadPath();

    //   final name =
    //       'ledger-${DateTime.now().day}-${DateTime.now().month}-${DateTime.now().year}_${DateTime.now().hour}-${DateTime.now().minute}-${DateTime.now().second}';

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
