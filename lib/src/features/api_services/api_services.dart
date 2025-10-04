import 'package:auto_parts/src/features/api_services/api_client.dart';
import 'package:auto_parts/src/features/auth/presentation/providers/auth_user_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'api_services.g.dart';

@riverpod
class ApiServiceProvider extends _$ApiServiceProvider {
  @override
  ApiClient build() {
    final authUser = ref.watch(authUserProvider).value;

    final token = authUser?.token;
    final customerId = authUser?.customerId;

    final ApiClient client;

    // const mock = bool.fromEnvironment('MOCK_API', defaultValue: false);
    // client = switch (mock) {
    //   true =>
    //     token != null ? MockedApiClient.withToken(token) : MockedApiClient(),
    //   false => token != null ? ApiClient.withToken(token) : ApiClient(),
    // };

    client = token != null
        ? ApiClient.withToken(token, customerId: customerId)
        : ApiClient();
    ref.keepAlive();

    return client;
  }
}
