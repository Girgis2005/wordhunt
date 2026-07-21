import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../constants.dart';
import '../services/settings_service.dart';
import '../services/sound_service.dart';
import '../widgets/coins_bar.dart';
import '../widgets/depth_card.dart';
import 'category_screen.dart';
import 'shop_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final s = SettingsService.to;
    return Obx(() {
      final isAr = s.isAr;
      return Directionality(
        textDirection: isAr ? TextDirection.rtl : TextDirection.ltr,
        child: Scaffold(
          backgroundColor: kBgColor,
          body: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [kGradientTop, kBgColor],
              ),
            ),
            child: SafeArea(
              child: Column(
                children: [
                  // Top bar: coins + toggles
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: rs(8)),
                    child: Row(
                      children: [
                        CoinsBar(onTap: () => Get.to(() => const ShopScreen())),
                        const Spacer(),
                        IconButton(
                          tooltip: s.t('الوضع', 'Theme'),
                          icon: Icon(
                            s.isDark.value
                                ? Icons.light_mode
                                : Icons.dark_mode,
                            color: kTextPrimary,
                          ),
                          onPressed: s.toggleDark,
                        ),
                        GestureDetector(
                          onTap: s.toggleLanguage,
                          child: Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: rs(12), vertical: rs(6)),
                            decoration: BoxDecoration(
                              color: kPrimaryColor.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(rs(20)),
                              border: Border.all(
                                  color:
                                      kPrimaryColor.withValues(alpha: 0.5)),
                            ),
                            child: Text(
                              isAr ? 'EN' : 'ع',
                              style: TextStyle(
                                  color: kTextPrimary,
                                  fontWeight: FontWeight.bold,
                                  fontSize: kFontSizeBody),
                            ),
                          ),
                        ),
                        SizedBox(width: rs(8)),
                      ],
                    ),
                  ),

                  const Spacer(),

                  // Logo + title
                  Text('🔤', style: TextStyle(fontSize: fs(72))),
                  SizedBox(height: rs(8)),
                  Text(
                    isAr ? kAppNameAr : kAppNameEn,
                    style: TextStyle(
                      color: kTextPrimary,
                      fontSize: kFontSizeDisplay,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: rs(6)),
                  Text(
                    s.t('دوّر على الكلمات المخبّية', 'Find the hidden words'),
                    style:
                        TextStyle(color: kTextHint, fontSize: kFontSizeBody),
                  ),

                  const Spacer(),

                  // Play button
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: rs(32)),
                    child: DepthCard(
                      accentColor: kPrimaryColor,
                      gradient: kBrandGradient,
                      padding: EdgeInsets.symmetric(vertical: rs(18)),
                      onTap: () {
                        SoundService().playClick();
                        Get.to(() => const CategoryScreen());
                      },
                      child: Center(
                        child: Text(
                          s.t('▶  إبدأ اللعب', '▶  Play'),
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: kFontSizeH3,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: rs(14)),
                  // Store button
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: rs(32)),
                    child: DepthCard(
                      accentColor: kYellowColor,
                      padding: EdgeInsets.symmetric(vertical: rs(14)),
                      onTap: () {
                        SoundService().playClick();
                        Get.to(() => const ShopScreen());
                      },
                      child: Center(
                        child: Text(
                          s.t('🪙  متجر الكوينز', '🪙  Coin Store'),
                          style: TextStyle(
                            color: kTextPrimary,
                            fontSize: kFontSizeH4,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),

                  const Spacer(),
                  Text(
                    'v${1.0}  •  WordHunt',
                    style: TextStyle(
                        color: kTextHint, fontSize: kFontSizeTiny),
                  ),
                  SizedBox(height: rs(10)),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }
}
