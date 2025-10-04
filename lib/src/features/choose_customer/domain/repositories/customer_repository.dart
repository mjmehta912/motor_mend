import 'package:auto_parts/src/common/models/either.dart';
import 'package:auto_parts/src/features/api_services/api_client.dart';
import 'package:auto_parts/src/features/api_services/api_services.dart';
import 'package:auto_parts/src/features/api_services/domain/app_exceptions.dart';
import 'package:auto_parts/src/features/api_services/utils/api_urls.dart';
import 'package:auto_parts/src/features/choose_customer/domain/models/customer/customer_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'customer_repository.g.dart';

class CustomerRepository {
  CustomerRepository({required this.apiClient});

  final ApiClient apiClient;

  Future<Either<AppException, List<Customer>>> fetchCustomers() async {
    final eitherType = await apiClient.get(
      ApiUrls.getCustomers,
    );

    return eitherType.fold(
      (exception) {
        return Left(exception);
      },
      (response) {
        final data = response.data as List;

        final customers = data
            .map((e) => Customer.fromJson(e as Map<String, dynamic>))
            .toList();

        return Right(customers);
      },
    );
  }
}

@riverpod
class CustomerRepositoryProvider extends _$CustomerRepositoryProvider {
  @override
  CustomerRepository build() {
    return CustomerRepository(apiClient: ref.watch(apiServiceProvider));
  }
}
