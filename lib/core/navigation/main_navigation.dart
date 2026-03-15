import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:modulepractice1/core/modules/module_manager.dart';

class MainNavigation extends StatelessWidget {
  final StatefulNavigationShell navigationShell;
  const MainNavigation({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: navigationShell.currentIndex,
        items: ModuleManager.enabledModule
            .map(
              (e) =>
                  BottomNavigationBarItem(icon: Icon(e.icon), label: e.label),
            )
            .toList(),
        onTap: (value) {
          navigationShell.goBranch(value);
        },
      ),
    );
  }
}
