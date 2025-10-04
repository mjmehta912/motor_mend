import 'package:auto_parts/src/features/choose_customer/domain/models/customer/customer_model.dart';
import 'package:auto_parts/src/features/choose_customer/domain/repositories/customer_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'customers_provider.g.dart';

@Riverpod(keepAlive: true)
class CustomersProvider extends _$CustomersProvider {
  @override
  FutureOr<List<Customer>> build() async {
    return _fetchCustomers();
  }

  Future<List<Customer>> _fetchCustomers() async {
    final repo = ref.read(customerRepositoryProvider);

    final eitherType = await repo.fetchCustomers();

    return eitherType.fold(
      (exception) => throw exception,
      (response) {
        return response;
      },
    );
  }
}
