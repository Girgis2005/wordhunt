import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../constants.dart';
import '../services/coins_service.dart';
import '../services/settings_service.dart';
import '../widgets/coins_bar.dart';
import '../widgets/depth_card.dart';

/// Coin store. Right now it's a UI placeholder — the packages are defined here
/// and the buttons are wired to a stub. When Microsoft Store IAP is added,
/// `_buy()` will call the native purchase channel and, on success, credit coins
/// via CoinsService.addCoins().
class ShopScreen extends StatelessWidget {
  const ShopScreen({super.key});

  static const _packs = [
    _CoinPack(coins: 100, priceLabel: '\$0.99', emoji: '🪙'),
    _CoinPack(coins: 500, priceLabel: '\$3.99', emoji: '💰', bestValue: false),
    _CoinPack(coins: 1000, priceLabel: '\$6.99', emoji: '💎', bestValue: true),
  ];

  void _buy(BuildContext context, _CoinPack pack) {
    final s = SettingsService.to;
    // TODO: replace with Microsoft Store purchase flow (native channel).
    // For now this is a stub so the UI/economy can be tested locally.
    Get.defaultDialog(
      title: s.t('قريباً', 'Coming soon'),
      middleText: s.t(
        'الشراء الحقيقي هيتفعّل بعد ربط اللعبة بمتجر مايكروسوفت.',
        'Real purchases activate once the game is linked to Microsoft Store.',
      ),
      textConfirm: s.t('تجربة (+كوينز)', 'Test (+coins)'),
      textCancel: s.t('إغلاق', 'Close'),
      confirmTextColor: Colors.white,
      onConfirm: () {
        CoinsService.to.addCoins(pack.coins);
        Get.back();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = SettingsService.to;
    return Directionality(
      textDirection: s.isAr ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: kBgColor,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          foregroundColor: kTextPrimary,
          title: Text(s.t('متجر الكوينز', 'Coin Store')),
          centerTitle: true,
          actions: const [CoinsBar()],
        ),
        body: ListView(
          padding: EdgeInsets.all(rs(16)),
          children: [
            for (final pack in _packs)
              Padding(
                padding: EdgeInsets.only(bottom: rs(12)),
                child: DepthCard(
                  accentColor: pack.bestValue ? kYellowColor : kPrimaryColor,
                  padding: EdgeInsets.all(rs(16)),
                  onTap: () => _buy(context, pack),
                  child: Row(
                    children: [
                      Text(pack.emoji, style: TextStyle(fontSize: fs(34))),
                      SizedBox(width: rs(14)),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('${pack.coins} ${s.t('كوين', 'Coins')}',
                                style: TextStyle(
                                    color: kTextPrimary,
                                    fontSize: kFontSizeH4,
                                    fontWeight: FontWeight.bold)),
                            if (pack.bestValue)
                              Text(s.t('أفضل قيمة', 'Best value'),
                                  style: TextStyle(
                                      color: kYellowColor,
                                      fontSize: kFontSizeCaption,
                                      fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: rs(16), vertical: rs(8)),
                        decoration: BoxDecoration(
                          color: kPrimaryColor,
                          borderRadius: BorderRadius.circular(rs(20)),
                        ),
                        child: Text(pack.priceLabel,
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: kFontSizeBody,
                                fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                ),
              ),
            SizedBox(height: rs(8)),
            Text(
              s.t(
                'الدفع هيتم من خلال شاشة مايكروسوفت الرسمية (رصيد حسابك أو بطاقتك).',
                'Payment goes through the official Microsoft checkout (your account balance or card).',
              ),
              textAlign: TextAlign.center,
              style: TextStyle(color: kTextHint, fontSize: kFontSizeCaption),
            ),
          ],
        ),
      ),
    );
  }
}

class _CoinPack {
  final int coins;
  final String priceLabel;
  final String emoji;
  final bool bestValue;
  const _CoinPack({
    required this.coins,
    required this.priceLabel,
    required this.emoji,
    this.bestValue = false,
  });
}
