import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

/// Manages the player's coin balance + solved-puzzle progress.
///
/// For now coins live locally. When the Microsoft Store IAP layer is added,
/// `addCoins()` is exactly where purchased coins get credited after a
/// successful purchase is confirmed.
class CoinsService extends GetxController {
  static CoinsService get to => Get.find();

  final _box = GetStorage();
  static const _kCoins = 'coins';
  static const _kSolved = 'solved_categories';

  static const int startingCoins = 100;
  static const int rewardPerPuzzle = 15;
  static const int hintCost = 20;

  final coins = 0.obs;
  final solved = <String>{}.obs; // category ids already completed

  @override
  void onInit() {
    super.onInit();
    coins.value = _box.read(_kCoins) ?? startingCoins;
    final saved = (_box.read(_kSolved) as List?)?.cast<String>() ?? const [];
    solved.addAll(saved);
  }

  void _persist() {
    _box.write(_kCoins, coins.value);
    _box.write(_kSolved, solved.toList());
  }

  void addCoins(int amount) {
    coins.value += amount;
    _persist();
  }

  bool canAfford(int amount) => coins.value >= amount;

  /// Returns true if the spend succeeded.
  bool spend(int amount) {
    if (coins.value < amount) return false;
    coins.value -= amount;
    _persist();
    return true;
  }

  bool isSolved(String categoryId) => solved.contains(categoryId);

  /// Award coins the first time a category is completed. Returns coins earned.
  int completeCategory(String categoryId) {
    if (solved.contains(categoryId)) return 0;
    solved.add(categoryId);
    coins.value += rewardPerPuzzle;
    _persist();
    return rewardPerPuzzle;
  }
}
