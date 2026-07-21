import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../constants.dart';
import '../services/coins_service.dart';

/// A small coin counter chip for app bars.
class CoinsBar extends StatelessWidget {
  final VoidCallback? onTap;
  const CoinsBar({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: rs(8), vertical: rs(8)),
        padding: EdgeInsets.symmetric(horizontal: rs(12), vertical: rs(6)),
        decoration: BoxDecoration(
          color: kYellowColor.withValues(alpha: 0.18),
          borderRadius: BorderRadius.circular(rs(20)),
          border: Border.all(color: kYellowColor.withValues(alpha: 0.5)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('🪙', style: TextStyle(fontSize: fs(16))),
            SizedBox(width: rs(6)),
            Obx(() => Text(
                  '${CoinsService.to.coins.value}',
                  style: TextStyle(
                    color: kTextPrimary,
                    fontSize: kFontSizeBody,
                    fontWeight: FontWeight.bold,
                  ),
                )),
            if (onTap != null) ...[
              SizedBox(width: rs(4)),
              Icon(Icons.add_circle, color: kYellowColor, size: rs(18)),
            ],
          ],
        ),
      ),
    );
  }
}
