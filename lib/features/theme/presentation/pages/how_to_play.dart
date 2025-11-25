import 'package:flutter/material.dart';

class HowToPlayScreen extends StatelessWidget {
  const HowToPlayScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF1a1a2e),
              Color(0xFF16213e),
              Color(0xFF0f3460),
              Color(0xFF533483),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'How to Play',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.white, size: 30),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),

              // Content
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildRuleCard(
                        icon: '🎯',
                        title: 'Game Objective',
                        description: 'Guess the correct object by looking at its shadow. Each correct guess earns you points and coins!',
                      ),
                      const SizedBox(height: 15),
                      _buildRuleCard(
                        icon: '🃏',
                        title: 'Shadow Cards',
                        description: 'You will see 3-5 cards with shadows. Tap on the card you think matches the object. Shadows may be distorted or partially hidden.',
                      ),
                      const SizedBox(height: 15),
                      _buildRuleCard(
                        icon: '⚡',
                        title: 'Streak System',
                        description: 'Correct guesses in a row build your streak! The higher your streak, the more impressive. Wrong answers reset your streak to 0.',
                      ),
                      const SizedBox(height: 15),
                      _buildRuleCard(
                        icon: '💡',
                        title: 'Hints',
                        description: 'Stuck? Use a hint for 5 coins! The shadow becomes clearer for 2 seconds. Use wisely!',
                      ),
                      const SizedBox(height: 15),
                      _buildRuleCard(
                        icon: '⏭️',
                        title: 'Skip Cards',
                        description: 'You have 3 skips per game. Use them to pass difficult cards, but they are limited!',
                      ),
                      const SizedBox(height: 15),
                      _buildRuleCard(
                        icon: '🎮',
                        title: 'Quiz Mode',
                        description: 'In Quiz Mode, you get a question about the object. Find the shadow that matches the description. Race against time!',
                      ),
                      const SizedBox(height: 15),
                      _buildRuleCard(
                        icon: '🎨',
                        title: 'Themes',
                        description: 'Unlock new theme packs using coins: Electronics, Toys, and Castle. Each theme has unique objects!',
                      ),
                      const SizedBox(height: 15),
                      _buildRuleCard(
                        icon: '🏆',
                        title: 'Difficulty Levels',
                        description: '• Easy: 3 cards, 5 coins per win\n• Normal: 4 cards, 10 coins per win\n• Hard: 5 cards, 15 coins per win',
                      ),
                      const SizedBox(height: 15),
                      _buildRuleCard(
                        icon: '🎖️',
                        title: 'Achievements',
                        description: 'Complete special challenges to unlock achievements:\n• Shadow Master: 50 correct in a row\n• Sniper: 10 levels without hints\n• Speedster: Quiz in under 20s\n• Collector: Unlock all themes\n• Iron Will: 15 games with no skips',
                      ),
                      const SizedBox(height: 15),
                      _buildRuleCard(
                        icon: '💰',
                        title: 'Coins System',
                        description: 'Earn coins by playing games. Use coins to:\n• Buy new theme packs\n• Purchase hints during gameplay\n• Unlock special features',
                      ),
                      const SizedBox(height: 15),
                      _buildTipCard(
                        icon: '💡',
                        title: 'Pro Tips',
                        tips: [
                          'Look carefully at shadow shapes and outlines',
                          'Start with Easy mode to learn object shadows',
                          'Save coins for expensive theme packs',
                          'Build streaks for better scores',
                          'Use hints strategically on harder levels',
                          'Quiz mode is faster but requires speed',
                        ],
                      ),
                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRuleCard({
    required String icon,
    required String title,
    required String description,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            icon,
            style: const TextStyle(fontSize: 40),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  description,
                  style: const TextStyle(
                    color: Color(0xFFc5b4e3),
                    fontSize: 15,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTipCard({
    required String icon,
    required String title,
    required List<String> tips,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF00897b), Color(0xFF00695c)],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.3), width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                icon,
                style: const TextStyle(fontSize: 40),
              ),
              const SizedBox(width: 15),
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          ...tips.map((tip) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  '• ',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Expanded(
                  child: Text(
                    tip,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          )),
        ],
      ),
    );
  }
}
