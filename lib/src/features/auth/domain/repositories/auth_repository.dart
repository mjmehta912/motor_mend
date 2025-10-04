import 'dart:developer';

import 'package:auto_parts/src/common/models/either.dart';
import 'package:auto_parts/src/features/api_services/api_client.dart';
import 'package:auto_parts/src/features/api_services/api_services.dart';
import 'package:auto_parts/src/features/api_services/domain/app_exceptions.dart';
import 'package:auto_parts/src/features/api_services/utils/api_urls.dart';
// import 'package:auto_parts/src/features/api_services/utils/api_urls.dart';
import 'package:auto_parts/src/features/auth/domain/models/auth_user.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'auth_repository.g.dart';

class AuthRepository {
  AuthRepository({required this.apiClient});

  final ApiClient apiClient;

  Future<Either<AppException, AuthUser>> signIn({
    required String username,
    required String password,
    required String? fcmToken,
  }) async {
    // return const Right(
    //   AuthUser(
    //     id: '1',
    //     name: 'Test',
    //     token: 'ABC',
    //   ),
    // );

    final body = {
      'username': username,
      'password': password,
      'FCMToken': fcmToken ?? '',
    };

    log('body: $body');

    final eitherType = await apiClient.post(
      ApiUrls.signIn,
      body: body,
    );

    return eitherType.fold(
      (exception) {
        return Left(exception);
      },
      (response) {
        final data = response.data as Map<String, dynamic>;

        final authUser = AuthUser.fromJson(data);

        return Right(authUser);
      },
    );
  }

  Future<Either<AppException, bool>> resetPassword({
    required String username,
    required String password,
  }) async {
    final body = {
      'username': username,
      'password': password,
    };

    log('body: $body');

    final eitherType = await apiClient.post(
      ApiUrls.resetPassword,
      body: body,
    );

    return eitherType.fold(
      (exception) {
        return Left(exception);
      },
      (response) {
        return const Right(true);
      },
    );
  }
}

@riverpod
class AuthRepositoryProvider extends _$AuthRepositoryProvider {
  @override
  AuthRepository build() {
    return AuthRepository(apiClient: ref.watch(apiServiceProvider));
  }
}
