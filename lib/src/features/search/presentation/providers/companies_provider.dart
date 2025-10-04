import 'dart:developer';

import 'package:auto_parts/src/features/search/domain/models/company_model.dart';
import 'package:auto_parts/src/features/search/domain/repositories/search_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'companies_provider.g.dart';

@riverpod
class CompaniesProvider extends _$CompaniesProvider {
  @override
  FutureOr<List<Company>> build() async {
    return _fetchCustomers();
  }

  Future<List<Company>> _fetchCustomers() async {
    final repo = ref.read(searchRepositoryProvider);

    final eitherType = await repo.fetchCompanies();

    return eitherType.fold(
      (exception) => throw exception,
      (response) {
        log(response.toString());
        return response;
      },
    );
  }
}
