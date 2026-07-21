# WordHunt

A crossword puzzle game built in Flutter. Fill the grid from a set of letters, work through
themed categories, and earn coins as you clear puzzles.

## Features

- Crossword grid with word validation as you play
- Puzzles grouped into themed categories
- Coin economy — earn on completion, spend in the shop
- Sound effects with a settings screen to control them
- Progress and coins persisted locally
- Fully offline

## Structure

```
lib/
├── controllers/   # crossword game logic and state
├── data/          # puzzle and category definitions
├── games/         # the crossword game itself
├── screens/       # home, category select, play, shop
├── services/      # coins, settings, sound
└── widgets/       # coins bar, cards, win dialog
```

## Build & run

```bash
flutter pub get
flutter analyze
flutter build apk --release   # -> build/app/outputs/flutter-apk/app-release.apk
```

Requires the Flutter SDK.
