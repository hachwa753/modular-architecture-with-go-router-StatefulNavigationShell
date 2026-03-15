import 'package:go_router/go_router.dart';
import 'package:modulepractice1/core/modules/module_manager.dart';

import 'package:modulepractice1/core/navigation/main_navigation.dart';

final router = GoRouter(
  initialLocation: '/home',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return MainNavigation(navigationShell: navigationShell);
      },
      branches: ModuleManager.enabledModule.map((e) {
        return StatefulShellBranch(routes: e.routes);
      }).toList(),
    ),
  ],
);
