import 'dart:async';
import 'dart:developer';

import 'package:auto_parts/src/common/app_widgets/app_text_button.dart';
import 'package:auto_parts/src/common/models/either.dart';
import 'package:auto_parts/src/features/api_services/api_client.dart';
import 'package:auto_parts/src/features/api_services/api_services.dart';
import 'package:auto_parts/src/features/api_services/domain/app_exceptions.dart';
import 'package:auto_parts/src/features/api_services/utils/api_urls.dart';
import 'package:auto_parts/src/features/auth/presentation/providers/auth_user_provider.dart';
import 'package:auto_parts/src/features/router/app_router.dart';
import 'package:auto_parts/src/features/search/domain/models/company_model.dart';
import 'package:auto_parts/src/features/search/domain/models/product_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'search_repository.g.dart';

class SearchRepository {
  SearchRepository({required this.apiClient, required this.ref});

  final ApiClient apiClient;
  final Ref ref;

  Future<Either<AppException, List<Product>>> fetchProducts(
    String searchText,
    List<Company> selectedCompanies,
  ) async {
    final packageInfo = await PackageInfo.fromPlatform();

    final body = {
      'ICCODEs': selectedCompanies.map((e) => e.id).join(','),
      'SearchText': searchText,
      'Version': packageInfo.version,
    };

    final eitherType = await apiClient.post(
      searchText.isEmpty && selectedCompanies.isEmpty
          ? ApiUrls.getProducts
          : ApiUrls.searchProducts,
      body: body,
    );

    return eitherType.fold(
      (exception) async {
        final statusCode = exception.statusCode;

        if (statusCode == 402) {
          final context = ref
              .read(appRouterProvider)
              .routerDelegate
              .navigatorKey
              .currentContext;

          if (context != null) {
            /// show dialog to update the app

            unawaited(
              showDialog<void>(
                context: context,
                barrierDismissible: false,
                builder: (context) {
                  return AlertDialog(
                    actionsPadding: EdgeInsets.zero,
                    title: const Text('Update Required'),
                    content: const Text(
                      'Please update the app to continue using it.',
                    ),
                    actions: [
                      AppTextButton(
                        onPressed: () {
                          ref.read(authUserProvider.notifier).removeAuthUser();
                        },
                        text: 'Login',
                      ),
                    ],
                  );
                },
              ),
            );
          }
        }

        log(exception.statusCode.toString());
        return Left(exception);
      },
      (response) {
        try {
          final data = response.data as List;

          final products = data
              .map((e) => Product.fromJson(e as Map<String, dynamic>))
              .toList();

          return Right(products);
        } catch (e) {
          log(e.toString());
          return const Right([]);
        }
      },
    );
  }

  Future<Either<AppException, List<Company>>> fetchCompanies() async {
    final eitherType = await apiClient.get(ApiUrls.getCompanies);

    return eitherType.fold(
      (exception) {
        log(exception.statusCode.toString());
        return Left(exception);
      },
      (response) {
        try {
          final data = response.data as List;

          final products = data
              .map((e) => Company.fromJson(e as Map<String, dynamic>))
              .toList();

          return Right(products);
        } catch (e) {
          log(e.toString());
          return const Right([]);
        }
      },
    );
  }
}

@riverpod
class SearchRepositoryProvider extends _$SearchRepositoryProvider {
  @override
  SearchRepository build() {
    return SearchRepository(apiClient: ref.watch(apiServiceProvider), ref: ref);
  }
}
