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

enum Difficulty { easy, normal, hard }