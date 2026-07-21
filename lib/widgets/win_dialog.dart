import 'package:flutter/material.dart';
import '../constants.dart';
import '../services/settings_service.dart';
import '../widgets/depth_card.dart';

/// Simple win dialog shown when a puzzle is completed.
class WinDialog {
  static void show({
    required BuildContext context,
    required int coinsEarned,
    required VoidCallback onPlayAgain,
    required VoidCallback onHome,
  }) {
    final s = SettingsService.to;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => Directionality(
        textDirection: s.isAr ? TextDirection.rtl : TextDirection.ltr,
        child: Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: EdgeInsets.all(rs(24)),
          child: DepthCard(
            accentColor: kGreenColor,
            padding: EdgeInsets.all(rs(24)),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('🎉', style: TextStyle(fontSize: fs(56))),
                SizedBox(height: rs(8)),
                Text(
                  s.t('أحسنت!', 'Well done!'),
                  style: TextStyle(
                    color: kTextPrimary,
                    fontSize: kFontSizeH2,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: rs(6)),
                Text(
                  s.t('لقيت كل الكلمات', 'You found all the words'),
                  style: TextStyle(color: kTextHint, fontSize: kFontSizeBody),
                  textAlign: TextAlign.center,
                ),
                if (coinsEarned > 0) ...[
                  SizedBox(height: rs(16)),
                  Container(
                    padding: EdgeInsets.symmetric(
                        horizontal: rs(16), vertical: rs(8)),
                    decoration: BoxDecoration(
                      color: kYellowColor.withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(rs(20)),
                      border:
                          Border.all(color: kYellowColor.withValues(alpha: 0.5)),
                    ),
                    child: Text(
                      '🪙 +$coinsEarned',
                      style: TextStyle(
                        color: kTextPrimary,
                        fontSize: kFontSizeH4,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
                SizedBox(height: rs(24)),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.of(ctx).pop();
                          onHome();
                        },
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(color: kBorderColor),
                          padding: EdgeInsets.symmetric(vertical: rs(12)),
                        ),
                        child: Text(s.t('القائمة', 'Menu'),
                            style: TextStyle(color: kTextPrimary)),
                      ),
                    ),
                    SizedBox(width: rs(12)),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.of(ctx).pop();
                          onPlayAgain();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: kPrimaryColor,
                          padding: EdgeInsets.symmetric(vertical: rs(12)),
                        ),
                        child: Text(s.t('العب تاني', 'Play again'),
                            style: const TextStyle(color: Colors.white)),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
