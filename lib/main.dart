import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'constants.dart';
import 'services/settings_service.dart';
import 'services/coins_service.dart';
import 'screens/home_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();

  final settings = Get.put(SettingsService());
  Get.put(CoinsService());

  runApp(WordHuntApp(settings: settings));
}

class WordHuntApp extends StatelessWidget {
  final SettingsService settings;
  const WordHuntApp({super.key, required this.settings});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'WordHunt',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(settings.language.value, settings.isDark.value),
      home: const HomeScreen(),
    );
  }
}
