import 'package:auto_parts/src/common/app_widgets/pdf_preview_screen.dart';
import 'package:auto_parts/src/features/auth/domain/models/auth_user.dart';
import 'package:auto_parts/src/features/auth/presentation/providers/auth_user_provider.dart';
import 'package:auto_parts/src/features/auth/presentation/views/sign_in_screen.dart';
import 'package:auto_parts/src/features/bottom_navigation/bottom_navigation.dart';
import 'package:auto_parts/src/features/cart/presentation/views/cart_screen.dart';
import 'package:auto_parts/src/features/choose_customer/presentation/views/choose_customer_screen.dart';
import 'package:auto_parts/src/features/invoices/domain/models/invoice_model.dart';
import 'package:auto_parts/src/features/invoices/presentation/views/invoice_details/invoice_details_screen.dart';
import 'package:auto_parts/src/features/invoices/presentation/views/invoices_screen.dart';
import 'package:auto_parts/src/features/ledger/presentation/views/ledger_screen.dart';
import 'package:auto_parts/src/features/orders/presentation/views/order_screen.dart';
import 'package:auto_parts/src/features/outstanding/presentation/views/outstanding_screen.dart';
import 'package:auto_parts/src/features/product_stock_rate/presentation/views/product_stock_rate_screen.dart';
import 'package:auto_parts/src/features/profile/presentation/views/profile_screen.dart';
import 'package:auto_parts/src/features/reset_password/presentation/views/reset_password_screen.dart';
import 'package:auto_parts/src/features/search/presentation/views/search_screen.dart';
import 'package:auto_parts/src/features/splash/presentation/views/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_router.g.dart';

enum AppRoutes {
  initial(name: 'Initial', path: '/'),
  signIn(name: 'Sign In', path: '/signIn'),
  search(name: 'Search', path: '/search'),
  invoices(name: 'Invoices', path: '/invoices'),
  ledger(name: 'Ledger', path: '/ledger'),
  outstanding(name: 'Outstanding', path: '/outstanding'),
  profile(name: 'Profile', path: '/profile'),
  cart(name: 'Cart', path: '/cart'),
  resetPassword(name: 'Reset Password', path: '/resetPassword'),
  orders(name: 'Orders', path: '/orders'),
  chooseCustomer(name: 'Choose Customer', path: '/chooseCustomer'),
  invoiceDetails(name: 'Invoice Details', path: '/invoiceDetails'),
  productStockRate(name: 'Product Stock Rate', path: '/productStockRate'),
  pdfPreview(name: 'PDF Preview', path: '/pdfPreview');

  const AppRoutes({
    required this.name,
    required this.path,
  });

  final String name;
  final String path;
}

@riverpod
class AppRouterProvider extends _$AppRouterProvider {
  final _rootNavigatorKey = GlobalKey<NavigatorState>();
  final _searchTabNavigatorKey = GlobalKey<NavigatorState>();
  final _profileTabNavigatorKey = GlobalKey<NavigatorState>();
  final _invoicesTabNavigatorKey = GlobalKey<NavigatorState>();
  final _ledgerTabNavigatorKey = GlobalKey<NavigatorState>();
  final _outStandingTabNavigatorKey = GlobalKey<NavigatorState>();

  @override
  GoRouter build() {
    final authListenable = ValueNotifier<(AuthUser?, bool)>((null, false));

    ref.listen(
      authUserProvider,
      (_, user) {
        authListenable.value = (user.valueOrNull, true);
      },
    );

    final router = GoRouter(
      initialLocation: AppRoutes.initial.path,
      debugLogDiagnostics: true,
      refreshListenable: authListenable,
      navigatorKey: _rootNavigatorKey,
      redirect: (context, state) {
        final authState = ref.read(authUserProvider);

        final isLoggedIn = authState.valueOrNull != null;
        final customerSelected = authState.valueOrNull?.customerId != null;
        final isLoggingIn = state.fullPath == AppRoutes.signIn.path;
        final isInitialRoute = state.fullPath == AppRoutes.initial.path;
        final isGeneratePasswordRoute =
            state.fullPath == AppRoutes.resetPassword.path &&
                state.extra == true;
        final isChooseCustomerRoute =
            state.fullPath == AppRoutes.chooseCustomer.path;

        final loadingAuthUser = authState.isLoading;

        if (isGeneratePasswordRoute) {
          return null;
        }

        if (loadingAuthUser && isInitialRoute) {
          return AppRoutes.initial.path;
        }

        // If we're on the initial route, redirect based on auth state
        if (isInitialRoute) {
          return isLoggedIn
              ? customerSelected
                  ? AppRoutes.search.path
                  : AppRoutes.chooseCustomer.path
              : AppRoutes.signIn.path;
        }

        // For other routes, apply the previous logic
        if (!isLoggedIn && !isLoggingIn) {
          return AppRoutes.signIn.path;
        }

        if (isLoggedIn && customerSelected && isChooseCustomerRoute) {
          final fromProfile = state.extra == true;

          if (fromProfile) {
            return null;
          }

          return AppRoutes.search.path;
        }

        if (isLoggedIn && isLoggingIn) {
          return AppRoutes.chooseCustomer.path;
        }

        if (isLoggedIn && !customerSelected && !isChooseCustomerRoute) {
          return AppRoutes.chooseCustomer.path;
        }

        return null;
      },
      routes: [
        GoRoute(
          path: AppRoutes.initial.path,
          name: AppRoutes.initial.name,
          parentNavigatorKey: _rootNavigatorKey,
          builder: (context, state) => const SplashScreen(),
        ),
        GoRoute(
          path: AppRoutes.signIn.path,
          name: AppRoutes.signIn.name,
          parentNavigatorKey: _rootNavigatorKey,
          builder: (context, state) => const SignInScreen(),
        ),
        GoRoute(
          path: AppRoutes.cart.path,
          name: AppRoutes.cart.name,
          parentNavigatorKey: _rootNavigatorKey,
          builder: (context, state) => const CartScreen(),
        ),
        GoRoute(
          path: AppRoutes.resetPassword.path,
          name: AppRoutes.resetPassword.name,
          parentNavigatorKey: _rootNavigatorKey,
          builder: (context, state) => ResetPasswordScreen(
            generatePassword: state.extra as bool? ?? false,
          ),
        ),
        GoRoute(
          path: AppRoutes.orders.path,
          name: AppRoutes.orders.name,
          parentNavigatorKey: _rootNavigatorKey,
          builder: (context, state) => const OrderScreen(),
        ),
        GoRoute(
          path: AppRoutes.chooseCustomer.path,
          name: AppRoutes.chooseCustomer.name,
          parentNavigatorKey: _rootNavigatorKey,
          builder: (context, state) => ChooseCustomerScreen(
            fromProfile: state.extra as bool? ?? false,
          ),
        ),
        GoRoute(
          path: AppRoutes.invoiceDetails.path,
          name: AppRoutes.invoiceDetails.name,
          parentNavigatorKey: _rootNavigatorKey,
          builder: (context, state) => InvoiceDetailsScreen(
            invoice: state.extra! as Invoice,
          ),
        ),
        GoRoute(
          path: AppRoutes.productStockRate.path,
          name: AppRoutes.productStockRate.name,
          parentNavigatorKey: _rootNavigatorKey,
          builder: (context, state) => const ProductStockRateScreen(),
        ),
        GoRoute(
          path: AppRoutes.pdfPreview.path,
          name: AppRoutes.pdfPreview.name,
          parentNavigatorKey: _rootNavigatorKey,
          builder: (context, state) => PdfPreviewScreen(
            params: state.extra! as PdfPreviewParams,
          ),
        ),
        StatefulShellRoute.indexedStack(
          parentNavigatorKey: _rootNavigatorKey,
          branches: [
            StatefulShellBranch(
              navigatorKey: _searchTabNavigatorKey,
              routes: [
                GoRoute(
                  path: AppRoutes.search.path,
                  name: AppRoutes.search.name,
                  pageBuilder: (context, GoRouterState state) {
                    return MaterialPage(
                      key: state.pageKey,
                      child: const SearchScreen(),
                    );
                  },
                ),
              ],
            ),
            StatefulShellBranch(
              navigatorKey: _invoicesTabNavigatorKey,
              routes: [
                GoRoute(
                  path: AppRoutes.invoices.path,
                  name: AppRoutes.invoices.name,
                  pageBuilder: (context, GoRouterState state) {
                    return MaterialPage(
                      key: state.pageKey,
                      child: const InvoicesScreen(),
                    );
                  },
                ),
              ],
            ),
            StatefulShellBranch(
              navigatorKey: _ledgerTabNavigatorKey,
              routes: [
                GoRoute(
                  path: AppRoutes.ledger.path,
                  name: AppRoutes.ledger.name,
                  pageBuilder: (context, GoRouterState state) {
                    return MaterialPage(
                      key: state.pageKey,
                      child: const LedgerScreen(),
                    );
                  },
                ),
              ],
            ),
            StatefulShellBranch(
              navigatorKey: _outStandingTabNavigatorKey,
              routes: [
                GoRoute(
                  path: AppRoutes.outstanding.path,
                  name: AppRoutes.outstanding.name,
                  pageBuilder: (context, GoRouterState state) {
                    return MaterialPage(
                      key: state.pageKey,
                      child: const OutstandingScreen(),
                    );
                  },
                ),
              ],
            ),
            StatefulShellBranch(
              navigatorKey: _profileTabNavigatorKey,
              routes: [
                GoRoute(
                  path: AppRoutes.profile.path,
                  name: AppRoutes.profile.name,
                  pageBuilder: (context, state) {
                    return MaterialPage(
                      key: state.pageKey,
                      child: const ProfileScreen(),
                    );
                  },
                ),
              ],
            ),
          ],
          pageBuilder: (
            BuildContext context,
            GoRouterState state,
            StatefulNavigationShell navigationShell,
          ) {
            return MaterialPage(
              key: state.pageKey,
              child: BottomNavigationPage(
                child: navigationShell,
              ),
            );
          },
        ),
      ],
    );

    ref.onDispose(() {
      authListenable.dispose();
      router.dispose();
    });

    return router;
  }
}
