import 'package:flutter/material.dart';
import 'package:get/get.dart';

// ─── Responsive Scaling ─────────────────────────────────────────────────────
// Design baseline: 375 logical pixels. Sizes scale to the window width, but
// on desktop we clamp harder so a wide window doesn't blow everything up.

double get _screenWidth {
  try {
    final w = Get.width;
    return w > 0 ? w : 375.0;
  } catch (_) {
    return 375.0;
  }
}

double get _scaleFactor => (_screenWidth / 375.0).clamp(0.75, 1.6);
double get _fontScale => (_screenWidth / 375.0).clamp(0.8, 1.35);

/// Scale any hardcoded value responsively (layout proportions).
double rs(double value) => value * _scaleFactor;

/// Scale specifically for font sizes.
double fs(double value) => value * _fontScale;

// ─── Accent Colors ───────────────────────────────────────────────────────────
const Color kPrimaryColor   = Color(0xFF6C5CE7); // vibrant purple
const Color kSecondaryColor = Color(0xFF00CEC9); // mint / aqua
const Color kRedColor       = Color(0xFFFF6348); // warm coral
const Color kYellowColor    = Color(0xFFFFD32A); // coins / shop
const Color kPinkColor      = Color(0xFFFF4D94); // word-search accent
const Color kGreenColor     = Color(0xFF2ED573); // success
const Color kOrangeColor    = Color(0xFFFFA502); // hints / highlights
const Color kErrorColor     = Color(0xFFFF4757);

// ─── Surface Colors ───────────────────────────────────────────────────────────
const Color kDarkBgColor    = Color(0xFF13103F);
const Color kDarkCardColor  = Color(0xFF1F1C6B);
const Color kLightBgColor   = Color(0xFFFFF8E7);
const Color kLightCardColor = Color(0xFFFFFFFF);

// ─── Reactive dark-mode flag ──────────────────────────────────────────────────
final RxBool isDarkObs = true.obs;
bool get _dark => isDarkObs.value;

bool isDarkCtx(BuildContext context) =>
    Theme.of(context).brightness == Brightness.dark;

// ─── Dynamic Surface / Text Colors ────────────────────────────────────────────
Color get kBgColor       => _dark ? kDarkBgColor   : kLightBgColor;
Color get kCardColor     => _dark ? kDarkCardColor : kLightCardColor;
Color get kTextPrimary   => _dark ? Colors.white   : const Color(0xFF13103F);
Color get kTextSecondary => _dark ? Colors.white70 : const Color(0xFF4A3F8A);
Color get kTextHint      => _dark ? Colors.white54 : const Color(0xFF7A72B0);
Color get kBorderColor   => _dark ? Colors.white24 : const Color(0xFFD4CEF5);

Color get kGradientTop => _dark
    ? const Color(0xFF0A0828)
    : const Color(0xFFEDE7FF);

const LinearGradient kBrandGradient =
    LinearGradient(colors: [kPrimaryColor, kPinkColor]);

// ─── Font Sizes (responsive) ───────────────────────────────────────────────────
double get kFontSizeDisplay   => fs(46.0);
double get kFontSizeH1        => fs(38.0);
double get kFontSizeH2        => fs(30.0);
double get kFontSizeH3        => fs(24.0);
double get kFontSizeH4        => fs(20.0);
double get kFontSizeBodyLarge => fs(17.0);
double get kFontSizeBody      => fs(15.0);
double get kFontSizeCaption   => fs(13.0);
double get kFontSizeTiny      => fs(12.0);

// ─── Local font families (bundled ttf — no network) ────────────────────────────
String fontFamilyFor(String lang) => lang == 'ar' ? 'Cairo' : 'Nunito';

/// Builds the full [ThemeData] for a given language and brightness.
ThemeData buildAppTheme(String lang, bool isDark) {
  final family = fontFamilyFor(lang);
  final base = isDark ? ThemeData.dark() : ThemeData.light();
  return ThemeData(
    brightness: isDark ? Brightness.dark : Brightness.light,
    scaffoldBackgroundColor: isDark ? kDarkBgColor : kLightBgColor,
    cardColor: isDark ? kDarkCardColor : kLightCardColor,
    fontFamily: family,
    colorScheme: isDark
        ? const ColorScheme.dark(
            primary: kPrimaryColor,
            secondary: kSecondaryColor,
            surface: kDarkCardColor,
            error: kErrorColor,
          )
        : const ColorScheme.light(
            primary: kPrimaryColor,
            secondary: kSecondaryColor,
            surface: kLightCardColor,
            error: kErrorColor,
          ),
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      foregroundColor: isDark ? Colors.white : const Color(0xFF13103F),
    ),
    textTheme: base.textTheme.apply(fontFamily: family),
    useMaterial3: true,
  );
}

const String kAppNameEn = 'WordHunt';
const String kAppNameAr = 'صيد الكلمات';
