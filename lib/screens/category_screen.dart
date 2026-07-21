import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../constants.dart';
import '../data/crossword_data.dart';
import '../services/coins_service.dart';
import '../services/settings_service.dart';
import '../services/sound_service.dart';
import '../widgets/coins_bar.dart';
import 'play_screen.dart';
import 'shop_screen.dart';

/// Lists all puzzle categories for the current language.
class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});

  static const _accents = [
    kPinkColor,
    Color(0xFF45B7D1),
    kPrimaryColor,
    kSecondaryColor,
    kRedColor,
    kYellowColor,
  ];

  @override
  Widget build(BuildContext context) {
    final s = SettingsService.to;
    final categories = CrosswordData.getCategories(s.language.value);

    return Directionality(
      textDirection: s.isAr ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: kBgColor,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          foregroundColor: kTextPrimary,
          title: Text(s.t('اختر تصنيف', 'Choose a category')),
          centerTitle: true,
          actions: [CoinsBar(onTap: () => Get.to(() => const ShopScreen()))],
        ),
        body: ListView.builder(
          padding: EdgeInsets.all(rs(16)),
          itemCount: categories.length,
          itemBuilder: (ctx, index) {
            final cat = categories[index];
            final accent = _accents[index % _accents.length];
            return Obx(() {
              final solved = CoinsService.to.isSolved(cat.id);
              return GestureDetector(
                onTap: () {
                  SoundService().playClick();
                  Get.to(() =>
                      PlayScreen(category: cat, language: s.language.value));
                },
                child: Container(
                  margin: EdgeInsets.only(bottom: rs(10)),
                  padding: EdgeInsets.all(rs(14)),
                  decoration: BoxDecoration(
                    color: kCardColor,
                    borderRadius: BorderRadius.circular(rs(14)),
                    border:
                        Border.all(color: accent.withValues(alpha: 0.3)),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: rs(46),
                        height: rs(46),
                        decoration: BoxDecoration(
                          color: accent.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(rs(12)),
                        ),
                        child: Center(
                            child: Text(cat.emoji,
                                style: TextStyle(fontSize: fs(24)))),
                      ),
                      SizedBox(width: rs(12)),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(cat.name,
                                style: TextStyle(
                                    color: kTextPrimary,
                                    fontSize: kFontSizeBody,
                                    fontWeight: FontWeight.bold)),
                            SizedBox(height: rs(2)),
                            Text(
                              '${cat.words.length} ${s.t('كلمة', 'words')}',
                              style: TextStyle(
                                  color: kTextHint,
                                  fontSize: kFontSizeCaption),
                            ),
                          ],
                        ),
                      ),
                      if (solved)
                        Icon(Icons.check_circle,
                            color: kGreenColor, size: rs(22))
                      else
                        Icon(Icons.arrow_forward_ios,
                            color: accent, size: rs(16)),
                    ],
                  ),
                ),
              );
            });
          },
        ),
      ),
    );
  }
}
