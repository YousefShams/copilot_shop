import 'package:ai_operator_app/core/navigation/app_routes.dart';
import 'package:ai_operator_app/modules/main/presentation/view/main_page.dart';
import 'package:ai_operator_app/modules/agent/presentation/view/agent_page.dart';
import 'package:ai_operator_app/modules/home/presentation/home_page.dart';
import 'package:ai_operator_app/modules/products/presentation/view/product_details_page.dart';
import 'package:ai_operator_app/modules/products/presentation/view/products_page.dart';
import 'package:ai_operator_app/modules/profile/presentation/view/profile_page.dart';
import 'package:ai_operator_app/modules/settings/presentation/view/settings_page.dart';
import 'package:go_router/go_router.dart';

final appRouter = GoRouter(
  initialLocation: AppRoutes.home,
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) =>
          MainPage(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.home,
              builder: (context, state) => const HomePage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.profile,
              builder: (context, state) => const ProfilePage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.settings,
              builder: (context, state) => const SettingsPage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.products,
              builder: (context, state) => const ProductsPage(),
            ),
          ],
        ),
      ],
    ),
    // Outside the shell so these pushed pages cover the bottom navigation.
    GoRoute(
      path: AppRoutes.agent,
      builder: (context, state) => const AgentPage(),
    ),
    GoRoute(
      path: AppRoutes.productDetails,
      builder: (context, state) => ProductDetailsPage(
        productId: state.pathParameters[AppRoutes.productDetailsParameter] ?? '',
      ),
    ),
  ],
);
