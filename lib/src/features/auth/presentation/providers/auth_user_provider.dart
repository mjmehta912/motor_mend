import 'dart:convert';
import 'dart:developer';

import 'package:auto_parts/src/features/auth/domain/models/auth_user.dart';
import 'package:auto_parts/src/features/local_storage/secure_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'auth_user_provider.g.dart';

@riverpod
class AuthUserProvider extends _$AuthUserProvider {
  @override
  Future<AuthUser?> build() async {
    final secureStorage = await ref.watch(secureStorageProvider.future);
    final authUserString = secureStorage.get('authUser');

    if (authUserString == null) return null;

    final authUser =
        AuthUser.fromJson(jsonDecode(authUserString) as Map<String, dynamic>);

    return authUser;
  }

  Future<void> setAuthUser(AuthUser authUser) async {
    final secureStorage = await ref.watch(secureStorageProvider.future);
    final authUserString = jsonEncode(authUser.toJson());
    await secureStorage.set('authUser', authUserString);

    state = AsyncValue.data(authUser);
  }

  Future<void> removeAuthUser() async {
    final secureStorage = await ref.watch(secureStorageProvider.future);

    await secureStorage.remove('authUser');

    final authUserString = secureStorage.get('authUser');

    log(authUserString.toString());

    state = const AsyncValue.data(null);
  }
}
