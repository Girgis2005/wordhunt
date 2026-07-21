import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../constants.dart';

/// Holds the app language + dark-mode preference and persists them.
class SettingsService extends GetxController {
  static SettingsService get to => Get.find();

  final _box = GetStorage();
  static const _kLang = 'lang';
  static const _kDark = 'dark';

  final language = 'en'.obs; // 'ar' or 'en'
  final isDark = true.obs;

  @override
  void onInit() {
    super.onInit();
    language.value = _box.read(_kLang) ?? 'en';
    isDark.value = _box.read(_kDark) ?? true;
    isDarkObs.value = isDark.value;
  }

  bool get isAr => language.value == 'ar';

  void setLanguage(String lang) {
    language.value = lang;
    _box.write(_kLang, lang);
    Get.changeTheme(buildAppTheme(lang, isDark.value));
  }

  void toggleLanguage() => setLanguage(isAr ? 'en' : 'ar');

  void toggleDark() {
    isDark.value = !isDark.value;
    isDarkObs.value = isDark.value;
    _box.write(_kDark, isDark.value);
    Get.changeTheme(buildAppTheme(language.value, isDark.value));
  }

  /// Simple bilingual helper.
  String t(String ar, String en) => isAr ? ar : en;
}
