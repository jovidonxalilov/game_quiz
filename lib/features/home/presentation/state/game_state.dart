import 'package:flutter/foundation.dart';

enum Difficulty { easy, normal, hard }

class GameCard {
  final int id;
  final String name;
  final bool isCorrect;
  final String emoji;

  GameCard({
    required this.id,
    required this.name,
    required this.isCorrect,
    required this.emoji,
  });
}

class ThemeModel {
  final String key;
  final String name;
  final List<String> items;
  final int price;
  final String icon;
  final bool isUnlocked;

  ThemeModel({
    required this.key,
    required this.name,
    required this.items,
    required this.price,
    required this.icon,
    this.isUnlocked = false,
  });

  ThemeModel copyWith({bool? isUnlocked}) {
    return ThemeModel(
      key: key,
      name: name,
      items: items,
      price: price,
      icon: icon,
      isUnlocked: isUnlocked ?? this.isUnlocked,
    );
  }
}

class Achievement {
  final String id;
  final String name;
  final String description;
  final int target;
  final String icon;
  final bool isUnlocked;

  Achievement({
    required this.id,
    required this.name,
    required this.description,
    required this.target,
    required this.icon,
    this.isUnlocked = false,
  });

  Achievement copyWith({bool? isUnlocked}) {
    return Achievement(
      id: id,
      name: name,
      description: description,
      target: target,
      icon: icon,
      isUnlocked: isUnlocked ?? this.isUnlocked,
    );
  }
}

// ✅ COMPLETELY FIXED - NO MORE ASYNC ISSUES
class GameStateManager {
  // ValueNotifiers for reactive updates
  final ValueNotifier<int> scoreNotifier = ValueNotifier<int>(0);
  final ValueNotifier<int> coinsNotifier = ValueNotifier<int>(100);
  final ValueNotifier<int> streakNotifier = ValueNotifier<int>(0);
  final ValueNotifier<int> levelNotifier = ValueNotifier<int>(1);
  final ValueNotifier<int> skipsLeftNotifier = ValueNotifier<int>(3);
  final ValueNotifier<int> timerNotifier = ValueNotifier<int>(0);
  final ValueNotifier<Difficulty> difficultyNotifier = ValueNotifier<Difficulty>(Difficulty.normal);
  final ValueNotifier<bool> soundEnabledNotifier = ValueNotifier<bool>(true);
  final ValueNotifier<bool> hintsEnabledNotifier = ValueNotifier<bool>(true);
  final ValueNotifier<String> selectedThemeNotifier = ValueNotifier<String>('electronics');
  final ValueNotifier<List<ThemeModel>> themesNotifier = ValueNotifier<List<ThemeModel>>([]);
  final ValueNotifier<List<Achievement>> achievementsNotifier = ValueNotifier<List<Achievement>>([]);

  // ✅ DIRECT SETTERS - NO ASYNC, NO MICROTASK, NO POSTFRAMECALLBACK
  int get score => scoreNotifier.value;
  set score(int value) => scoreNotifier.value = value;

  int get coins => coinsNotifier.value;
  set coins(int value) => coinsNotifier.value = value;

  int get streak => streakNotifier.value;
  set streak(int value) => streakNotifier.value = value;

  int get level => levelNotifier.value;
  set level(int value) => levelNotifier.value = value;

  int get skipsLeft => skipsLeftNotifier.value;
  set skipsLeft(int value) => skipsLeftNotifier.value = value;

  int get timer => timerNotifier.value;
  set timer(int value) => timerNotifier.value = value;

  Difficulty get difficulty => difficultyNotifier.value;
  set difficulty(Difficulty value) => difficultyNotifier.value = value;

  bool get soundEnabled => soundEnabledNotifier.value;
  set soundEnabled(bool value) => soundEnabledNotifier.value = value;

  bool get hintsEnabled => hintsEnabledNotifier.value;
  set hintsEnabled(bool value) => hintsEnabledNotifier.value = value;

  String get selectedTheme => selectedThemeNotifier.value;
  set selectedTheme(String value) => selectedThemeNotifier.value = value;

  List<ThemeModel> get themes => themesNotifier.value;
  set themes(List<ThemeModel> value) => themesNotifier.value = value;

  List<Achievement> get achievements => achievementsNotifier.value;
  set achievements(List<Achievement> value) => achievementsNotifier.value = value;

  GameStateManager() {
    _initializeThemes();
    _initializeAchievements();
  }

  void _initializeThemes() {
    themes = [
      ThemeModel(
        key: 'electronics',
        name: 'Electronics',
        items: ['Phone', 'Laptop', 'Watch', 'Camera', 'Headset', 'Mouse', 'Keyboard', 'Tablet'],
        price: 0,
        icon: '📱',
        isUnlocked: true,
      ),
      ThemeModel(
        key: 'toys',
        name: 'Toys',
        items: ['Car', 'Blocks', 'Puzzle', 'Train', 'Robot'],
        price: 50,
        icon: '🧸',
      ),
      ThemeModel(
        key: 'castle',
        name: 'Castle',
        items: ['Crown', 'Sword', 'Shield', 'Scroll', 'Coin'],
        price: 100,
        icon: '👑',
      ),
    ];
  }

  void _initializeAchievements() {
    achievements = [
      Achievement(
        id: 'shadow_master',
        name: 'Shadow Master',
        description: '50 correct guesses in a row',
        target: 50,
        icon: '🎯',
      ),
      Achievement(
        id: 'sniper',
        name: 'Sniper',
        description: '10 levels without hints',
        target: 10,
        icon: '🎪',
      ),
      Achievement(
        id: 'speedster',
        name: 'Speedster',
        description: 'Complete quiz in <20 seconds',
        target: 20,
        icon: '⚡',
      ),
      Achievement(
        id: 'collector',
        name: 'Theme Collector',
        description: 'Unlock all theme packs',
        target: 4,
        icon: '📦',
      ),
      Achievement(
        id: 'iron_will',
        name: 'Iron Will',
        description: 'No skips for 15 games',
        target: 15,
        icon: '💪',
      ),
    ];
  }

  void resetGame() {
    score = 0;
    streak = 0;
    level = 1;
    skipsLeft = 3;
    timer = 0;
  }

  void dispose() {
    scoreNotifier.dispose();
    coinsNotifier.dispose();
    streakNotifier.dispose();
    levelNotifier.dispose();
    skipsLeftNotifier.dispose();
    timerNotifier.dispose();
    difficultyNotifier.dispose();
    soundEnabledNotifier.dispose();
    hintsEnabledNotifier.dispose();
    selectedThemeNotifier.dispose();
    themesNotifier.dispose();
    achievementsNotifier.dispose();
  }
}