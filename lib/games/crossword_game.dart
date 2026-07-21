import 'dart:math';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../constants.dart';
import '../data/crossword_data.dart';
import '../controllers/crossword_controller.dart';
import '../services/coins_service.dart';
import '../services/sound_service.dart';
import '../services/settings_service.dart';
import '../widgets/depth_card.dart';

/// The word-search board: a letter grid you drag across to find words.
class CrosswordGame extends StatelessWidget {
  final CrosswordCategory category;
  final String language;
  final int attempt;
  final VoidCallback onSolved;

  const CrosswordGame({
    super.key,
    required this.category,
    required this.language,
    required this.attempt,
    required this.onSolved,
  });

  String get _tag => 'cw_${category.id}_$attempt';

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(
      CrosswordController(category: category, language: language),
      tag: _tag,
    );
    final s = SettingsService.to;
    final isAr = language == 'ar';
    const accentColor = kPrimaryColor;

    // Fire once when all words are found.
    bool solvedFired = false;
    ever(ctrl.foundWords, (words) {
      if (!solvedFired && words.length == ctrl.wordsToFind.length) {
        solvedFired = true;
        SoundService().playWin();
        onSolved();
      }
    });

    return Directionality(
      textDirection: isAr ? TextDirection.rtl : TextDirection.ltr,
      child: Column(
        children: [
          // Hint bar
          Padding(
            padding: EdgeInsets.symmetric(horizontal: rs(16), vertical: rs(8)),
            child: Obx(() {
              final used = ctrl.hintUsed.value;
              return DepthCard(
                padding:
                    EdgeInsets.symmetric(horizontal: rs(14), vertical: rs(8)),
                borderRadius: 14,
                elevation: 0.6,
                accentColor: kOrangeColor,
                child: Row(
                  children: [
                    Obx(() => Text(
                          '${ctrl.foundWords.length} / ${ctrl.wordsToFind.length}'
                          ' ${s.t('كلمات', 'words')}',
                          style: TextStyle(
                              color: kTextSecondary, fontSize: kFontSizeBody),
                        )),
                    const Spacer(),
                    GestureDetector(
                      onTap: used
                          ? null
                          : () {
                              if (CoinsService.to.spend(CoinsService.hintCost)) {
                                SoundService().playClick();
                                ctrl.useHint();
                              } else {
                                Get.snackbar(
                                  s.t('مش كفاية', 'Not enough'),
                                  s.t('محتاج كوينز أكتر للتلميحة',
                                      'You need more coins for a hint'),
                                  snackPosition: SnackPosition.BOTTOM,
                                  backgroundColor:
                                      kErrorColor.withValues(alpha: 0.9),
                                  colorText: Colors.white,
                                );
                              }
                            },
                      child: Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: rs(12), vertical: rs(6)),
                        decoration: BoxDecoration(
                          color: used
                              ? kBorderColor.withValues(alpha: 0.2)
                              : kOrangeColor.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(rs(20)),
                          border: Border.all(
                              color: used
                                  ? kBorderColor
                                  : kOrangeColor.withValues(alpha: 0.6)),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.lightbulb,
                                size: rs(16),
                                color: used ? kTextHint : kOrangeColor),
                            SizedBox(width: rs(4)),
                            Text(
                              used
                                  ? s.t('اتستخدمت', 'Used')
                                  : '${s.t('تلميحة', 'Hint')} 🪙${CoinsService.hintCost}',
                              style: TextStyle(
                                color: used ? kTextHint : kTextPrimary,
                                fontSize: kFontSizeCaption,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),

          // Grid
          Expanded(
            flex: 3,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: rs(8)),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final cellSize =
                      min(constraints.maxWidth, constraints.maxHeight) /
                          ctrl.gridSize;
                  return Center(
                    child: Directionality(
                      textDirection: TextDirection.ltr,
                      child: GestureDetector(
                        onPanStart: (d) {
                          final cell = _getCellFromPosition(
                              d.localPosition, cellSize, ctrl.gridSize);
                          if (cell != null) ctrl.onDragStart(cell);
                        },
                        onPanUpdate: (d) {
                          final cell = _getCellFromPosition(
                              d.localPosition, cellSize, ctrl.gridSize);
                          if (cell != null) ctrl.onDragUpdate(cell);
                        },
                        onPanEnd: (_) {
                          final before = ctrl.foundWords.length;
                          ctrl.onDragEnd();
                          if (ctrl.foundWords.length > before) {
                            SoundService().playCorrect();
                          }
                        },
                        child: SizedBox(
                          width: cellSize * ctrl.gridSize,
                          height: cellSize * ctrl.gridSize,
                          child: Obx(() {
                            final found = ctrl.foundCells.toSet();
                            final dragging = ctrl.currentDragCells.toList();
                            final hints = ctrl.hintCells.toSet();
                            return GridView.builder(
                              padding: EdgeInsets.zero,
                              physics: const NeverScrollableScrollPhysics(),
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: ctrl.gridSize),
                              itemCount: ctrl.gridSize * ctrl.gridSize,
                              itemBuilder: (ctx, index) {
                                final row = index ~/ ctrl.gridSize;
                                final col = index % ctrl.gridSize;
                                final isFound = found.contains(index);
                                final isDragging = dragging.contains(index);
                                final isHint = hints.contains(index);
                                final isDark = isDarkCtx(context);

                                final Color cellBg;
                                final Color borderColor;
                                if (isFound) {
                                  cellBg =
                                      kSecondaryColor.withValues(alpha: 0.3);
                                  borderColor =
                                      kSecondaryColor.withValues(alpha: 0.6);
                                } else if (isHint) {
                                  cellBg = kOrangeColor.withValues(alpha: 0.35);
                                  borderColor =
                                      kOrangeColor.withValues(alpha: 0.8);
                                } else if (isDragging) {
                                  cellBg = accentColor.withValues(alpha: 0.3);
                                  borderColor =
                                      accentColor.withValues(alpha: 0.6);
                                } else {
                                  cellBg = kCardColor;
                                  borderColor = kBorderColor;
                                }

                                final shadowBase = isFound
                                    ? kSecondaryColor
                                    : isDragging
                                        ? accentColor
                                        : isHint
                                            ? kOrangeColor
                                            : (isDark
                                                ? Colors.black
                                                : Colors.grey);

                                return Container(
                                  margin: EdgeInsets.all(rs(1.5)),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(rs(6)),
                                    boxShadow: [
                                      BoxShadow(
                                        color: shadowBase.withValues(
                                            alpha: 0.35),
                                        offset: Offset(0, rs(2.5)),
                                        blurRadius: rs(0.5),
                                      ),
                                      BoxShadow(
                                        color: shadowBase.withValues(
                                            alpha: 0.12),
                                        blurRadius: rs(6),
                                        offset: Offset(0, rs(1)),
                                      ),
                                      if (isDragging || isFound || isHint)
                                        BoxShadow(
                                          color: (isDragging
                                                  ? accentColor
                                                  : isFound
                                                      ? kSecondaryColor
                                                      : kOrangeColor)
                                              .withValues(alpha: 0.4),
                                          blurRadius: rs(10),
                                          spreadRadius: rs(1),
                                        ),
                                    ],
                                  ),
                                  child: Container(
                                    decoration: BoxDecoration(
                                      borderRadius:
                                          BorderRadius.circular(rs(6)),
                                      gradient: LinearGradient(
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                        colors: [
                                          cellBg,
                                          HSLColor.fromColor(cellBg)
                                              .withLightness((HSLColor.fromColor(
                                                              cellBg)
                                                          .lightness -
                                                      0.04)
                                                  .clamp(0.0, 1.0))
                                              .toColor(),
                                        ],
                                      ),
                                      border: Border.all(
                                        color: borderColor,
                                        width: (isDragging || isFound)
                                            ? rs(1.5)
                                            : rs(1),
                                      ),
                                    ),
                                    child: Center(
                                      child: Text(
                                        ctrl.grid[row][col],
                                        style: TextStyle(
                                          color: isFound
                                              ? kSecondaryColor
                                              : isDragging
                                                  ? accentColor
                                                  : kTextSecondary,
                                          fontSize: cellSize * 0.45,
                                          fontWeight: isFound || isDragging
                                              ? FontWeight.bold
                                              : FontWeight.normal,
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            );
                          }),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          // Word list
          Expanded(
            flex: 1,
            child: Padding(
              padding: EdgeInsets.all(rs(8)),
              child: DepthCard(
                padding: EdgeInsets.all(rs(12)),
                borderRadius: 16,
                elevation: 0.7,
                child: Obx(() => SingleChildScrollView(
                      child: Wrap(
                        spacing: rs(8),
                        runSpacing: rs(6),
                        alignment: WrapAlignment.center,
                        children: ctrl.wordsToFind.map((word) {
                          final found = ctrl.foundWords.contains(word);
                          return Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: rs(10), vertical: rs(5)),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(rs(10)),
                              color: found
                                  ? kSecondaryColor.withValues(alpha: 0.18)
                                  : kBorderColor.withValues(alpha: 0.2),
                              border: Border.all(
                                color: found
                                    ? kSecondaryColor.withValues(alpha: 0.5)
                                    : kBorderColor,
                              ),
                            ),
                            child: Text(
                              word,
                              style: TextStyle(
                                color: found ? kSecondaryColor : kTextHint,
                                fontSize: kFontSizeCaption,
                                fontWeight:
                                    found ? FontWeight.bold : FontWeight.normal,
                                decoration: found
                                    ? TextDecoration.lineThrough
                                    : null,
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    )),
              ),
            ),
          ),
        ],
      ),
    );
  }

  int? _getCellFromPosition(Offset position, double cellSize, int gridSize) {
    final col = (position.dx / cellSize).floor();
    final row = (position.dy / cellSize).floor();
    if (row >= 0 && row < gridSize && col >= 0 && col < gridSize) {
      return row * gridSize + col;
    }
    return null;
  }
}
