import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../constants.dart';
import '../data/crossword_data.dart';
import '../controllers/crossword_controller.dart';
import '../games/crossword_game.dart';
import '../services/coins_service.dart';
import '../services/settings_service.dart';
import '../widgets/coins_bar.dart';
import '../widgets/win_dialog.dart';

/// Plays a single category. Owns the attempt counter (for "play again")
/// and shows the win dialog + awards coins on completion.
class PlayScreen extends StatefulWidget {
  final CrosswordCategory category;
  final String language;
  const PlayScreen(
      {super.key, required this.category, required this.language});

  @override
  State<PlayScreen> createState() => _PlayScreenState();
}

class _PlayScreenState extends State<PlayScreen> {
  int _attempt = 0;

  void _restart() {
    Get.delete<CrosswordController>(
        tag: 'cw_${widget.category.id}_$_attempt');
    setState(() => _attempt++);
  }

  void _onSolved() {
    final earned = CoinsService.to.completeCategory(widget.category.id);
    WinDialog.show(
      context: context,
      coinsEarned: earned,
      onPlayAgain: _restart,
      onHome: () => Get.back(),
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
          title: Text('${widget.category.emoji} ${widget.category.name}'),
          centerTitle: true,
          actions: const [CoinsBar()],
        ),
        body: CrosswordGame(
          key: ValueKey(_attempt),
          category: widget.category,
          language: widget.language,
          attempt: _attempt,
          onSolved: _onSolved,
        ),
      ),
    );
  }
}
