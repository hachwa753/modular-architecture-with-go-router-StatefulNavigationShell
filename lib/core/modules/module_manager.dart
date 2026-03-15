import 'package:modulepractice1/core/modules/app_module.dart';
import 'package:modulepractice1/core/modules/chat_module.dart';
import 'package:modulepractice1/core/modules/home_module.dart';
import 'package:modulepractice1/core/modules/profile_module.dart';

class ModuleManager {
  static final allModules = [HomeModule(), ChatModule(), ProfileModule()];

  static List<AppModule> enabledModule = allModules;

  static void setEnabledModules(List<String> enabledSlugs) {
    enabledModule = allModules
        .where((e) => enabledSlugs.contains(e.slug))
        .toList();
  }
}
