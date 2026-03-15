import 'package:flutter/material.dart';
import 'package:modulepractice1/core/modules/module_manager.dart';
import 'package:modulepractice1/core/router/app_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Simulate API response
  List<String> apiEnabledSlugs = ["home", "profile"];
  ModuleManager.setEnabledModules(apiEnabledSlugs);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(routerConfig: router);
  }
}
