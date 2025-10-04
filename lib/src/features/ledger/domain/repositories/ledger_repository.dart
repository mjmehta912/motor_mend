import 'dart:developer';
import 'dart:typed_data';

import 'package:auto_parts/src/common/models/either.dart';
import 'package:auto_parts/src/features/api_services/api_client.dart';
import 'package:auto_parts/src/features/api_services/api_services.dart';
import 'package:auto_parts/src/features/api_services/domain/app_exceptions.dart';
import 'package:auto_parts/src/features/api_services/utils/api_urls.dart';
import 'package:auto_parts/src/features/ledger/domain/models/ledger_filter/ledger_filter_model.dart';
import 'package:auto_parts/src/features/ledger/domain/models/ledger_model.dart';
import 'package:auto_parts/src/utils/extensions/app_date_time_extension.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'ledger_repository.g.dart';

class LedgerRepository {
  LedgerRepository({required this.apiClient});

  final ApiClient apiClient;

  Future<Either<AppException, List<Ledger>>> fetchLedgers(
    LedgerFilter filter,
  ) async {
    final body = {
      'FromDate': filter.startDate?.dateForDB ?? '',
      'ToDate': filter.endDate?.dateForDB ?? '',
      'BillDtl': false,
      'ItemDtl': false,
      'Sign': true,
    };

    log('body: $body');

    final eitherType = await apiClient.post(
      ApiUrls.getLedgers,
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

          final ledgers = data
              .map((e) => Ledger.fromJson(e as Map<String, dynamic>))
              .toList();

          return Right(ledgers);
        } catch (e) {
          log(e.toString());
          return const Right([]);
        }
      },
    );
  }

  Future<Uint8List?> downloadFile(
    LedgerFilter filter,
  ) async {
    final body = {
      'FromDate': filter.startDate?.dateForDB ?? '',
      'ToDate': filter.endDate?.dateForDB ?? '',
      'BillDtl': false,
      'ItemDtl': false,
      'Sign': true,
    };

    log('body: $body');

    final eitherType = await apiClient.downloadPdf(
      ApiUrls.getLedgerPdf,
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
}

@riverpod
class LedgerRepositoryProvider extends _$LedgerRepositoryProvider {
  @override
  LedgerRepository build() {
    return LedgerRepository(apiClient: ref.watch(apiServiceProvider));
  }
}
