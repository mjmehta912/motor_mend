import 'package:auto_parts/src/features/auth/domain/repositories/auth_repository.dart';
import 'package:auto_parts/src/features/auth/presentation/providers/auth_user_provider.dart';
import 'package:auto_parts/src/features/notifications/presentation/providers/app_notification_utils_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'sign_in_state_provider.g.dart';

@riverpod
class SignInStateProvider extends _$SignInStateProvider {
  @override
  Future<bool> build() async {
    return false;
  }

  Future<void> signIn({
    required String username,
    required String password,
  }) async {
    state = const AsyncLoading();

    final authRepository = ref.read(authRepositoryProvider);

    final token = await ref.read(appNotificationUtilsProvider).getFCMToken();

    final eitherType = await authRepository.signIn(
      username: username,
      password: password,
      fcmToken: token,
    );

    await eitherType.fold(
      (exception) {
        state = AsyncError(exception.message, StackTrace.current);
      },
      (authUser) async {
        await ref.read(authUserProvider.notifier).setAuthUser(authUser);

        state = const AsyncData(true);
      },
    );
  }
}
