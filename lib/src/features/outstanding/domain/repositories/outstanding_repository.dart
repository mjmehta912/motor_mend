import 'dart:developer';
import 'dart:typed_data';

import 'package:auto_parts/src/common/models/either.dart';
import 'package:auto_parts/src/features/api_services/api_client.dart';
import 'package:auto_parts/src/features/api_services/api_services.dart';
import 'package:auto_parts/src/features/api_services/domain/app_exceptions.dart';
import 'package:auto_parts/src/features/api_services/utils/api_urls.dart';
import 'package:auto_parts/src/features/outstanding/domain/models/outstanding_filter/outstanding_filter_model.dart';
import 'package:auto_parts/src/features/outstanding/domain/models/outstanding_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'outstanding_repository.g.dart';

class OutstandingRepository {
  OutstandingRepository({required this.apiClient});

  final ApiClient apiClient;

  Future<Either<AppException, List<Outstanding>>> fetchOutstanding(
    OutstandingFilter filter,
  ) async {
    // final body = {
    //   'FromDate': filter.startDate!.dateForDB,
    //   'ToDate': filter.endDate!.dateForDB,
    //   // 'Status': filter.statuses?.isEmpty ?? true
    //   //     ? 'ALL'
    //   //     : filter.statuses
    //   //             ?.map(
    //   //               (e) => e.stringDB,
    //   //             )
    //   //             .join(',') ??
    //   //         'ALL',
    //   'INVNO': filter.invoiceNumber ?? '',
    // };

    // log('body: $body');

    final eitherType = await apiClient.post(
      ApiUrls.getOutstanding,
      params: {},
      // body: body,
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
              .map((e) => Outstanding.fromJson(e as Map<String, dynamic>))
              .toList();

          return Right(invoices);
        } catch (e) {
          log(e.toString());
          return const Right([]);
        }
      },
    );
  }

  Future<Uint8List?> downloadFile(
    OutstandingFilter filter,
  ) async {
    final eitherType = await apiClient.downloadPdf(
      ApiUrls.getOutstandingPdf,
      params: {},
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
class OutstandingRepositoryProvider extends _$OutstandingRepositoryProvider {
  @override
  OutstandingRepository build() {
    return OutstandingRepository(apiClient: ref.watch(apiServiceProvider));
  }
}
