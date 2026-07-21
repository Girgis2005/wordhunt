import 'package:audioplayers/audioplayers.dart';

/// Lightweight sound effects. Failures are swallowed so a missing audio
/// backend (e.g. on some Windows setups) never crashes the game.
class SoundService {
  SoundService._();
  static final SoundService _instance = SoundService._();
  factory SoundService() => _instance;

  bool enabled = true;

  Future<void> _play(String asset) async {
    if (!enabled) return;
    try {
      final player = AudioPlayer();
      await player.play(AssetSource(asset));
      player.onPlayerComplete.listen((_) => player.dispose());
    } catch (_) {
      // ignore audio errors — sound is non-essential
    }
  }

  void playClick() => _play('sounds/click.mp3');
  void playCorrect() => _play('sounds/correct.mp3');
  void playWrong() => _play('sounds/wrong.mp3');
  void playWin() => _play('sounds/level_complete.mp3');
  void playReward() => _play('sounds/reward.mp3');
}
