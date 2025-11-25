import 'package:flutter/material.dart';
import 'package:game_quiz/features/home/presentation/state/game_state.dart';

class SettingsScreen extends StatelessWidget {
  final GameStateManager gameState;

  const SettingsScreen({Key? key, required this.gameState}) : super(key: key);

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
          child: CustomScrollView(
            slivers: [
              // Header
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Settings',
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
              ),

              // Settings List
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    // Difficulty Setting with ValueListenableBuilder
                    ValueListenableBuilder<Difficulty>(
                      valueListenable: gameState.difficultyNotifier,
                      builder: (context, difficulty, _) {
                        return _buildSettingCard(
                          title: 'Difficulty',
                          child: SizedBox(
                            width: 200,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Flexible(
                                  child: _buildDifficultyButton(
                                    'Easy',
                                    Difficulty.easy,
                                    difficulty == Difficulty.easy,
                                    () => gameState.difficulty = Difficulty.easy,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Flexible(
                                  child: _buildDifficultyButton(
                                    'Normal',
                                    Difficulty.normal,
                                    difficulty == Difficulty.normal,
                                    () => gameState.difficulty = Difficulty.normal,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Flexible(
                                  child: _buildDifficultyButton(
                                    'Hard',
                                    Difficulty.hard,
                                    difficulty == Difficulty.hard,
                                    () => gameState.difficulty = Difficulty.hard,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 15),

                    // Sound Setting with ValueListenableBuilder
                    ValueListenableBuilder<bool>(
                      valueListenable: gameState.soundEnabledNotifier,
                      builder: (context, soundEnabled, _) {
                        return _buildSettingCard(
                          title: 'Sound Effects',
                          child: Switch(
                            value: soundEnabled,
                            onChanged: (value) => gameState.soundEnabled = value,
                            activeColor: Colors.green,
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 15),

                    // Hints Setting with ValueListenableBuilder
                    ValueListenableBuilder<bool>(
                      valueListenable: gameState.hintsEnabledNotifier,
                      builder: (context, hintsEnabled, _) {
                        return _buildSettingCard(
                          title: 'Hints Enabled',
                          child: Switch(
                            value: hintsEnabled,
                            onChanged: (value) => gameState.hintsEnabled = value,
                            activeColor: Colors.green,
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 30),

                    // Info Card with ValueListenableBuilder
                    ValueListenableBuilder<int>(
                      valueListenable: gameState.coinsNotifier,
                      builder: (context, coins, _) {
                        return ValueListenableBuilder<int>(
                          valueListenable: gameState.scoreNotifier,
                          builder: (context, score, _) {
                            return ValueListenableBuilder<int>(
                              valueListenable: gameState.levelNotifier,
                              builder: (context, level, _) {
                                return Container(
                                  padding: const EdgeInsets.all(20),
                                  decoration: BoxDecoration(
                                    gradient: const LinearGradient(
                                      colors: [Color(0xFF3f51b5), Color(0xFF7b1fa2)],
                                    ),
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(color: Colors.white.withOpacity(0.3)),
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: const [
                                          Icon(Icons.info_outline, color: Colors.white, size: 24),
                                          SizedBox(width: 10),
                                          Text(
                                            'Game Info',
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 20,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 15),
                                      _buildInfoRow('Current Coins', '$coins', Icons.monetization_on),
                                      const SizedBox(height: 10),
                                      _buildInfoRow('Total Score', '$score', Icons.emoji_events),
                                      const SizedBox(height: 10),
                                      _buildInfoRow('Current Level', '$level', Icons.star),
                                    ],
                                  ),
                                );
                              },
                            );
                          },
                        );
                      },
                    ),
                    const SizedBox(height: 50),
                  ]),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, IconData icon) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Icon(icon, color: Colors.white70, size: 20),
            const SizedBox(width: 10),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 16,
              ),
            ),
          ],
        ),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildSettingCard({required String title, required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          child,
        ],
      ),
    );
  }

  Widget _buildDifficultyButton(
    String text,
    Difficulty difficulty,
    bool isSelected,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
        decoration: BoxDecoration(
          gradient: isSelected
              ? const LinearGradient(
                  colors: [Color(0xFF3f51b5), Color(0xFF7b1fa2)],
                )
              : null,
          color: isSelected ? null : Colors.white.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? Colors.blue : Colors.white.withOpacity(0.2),
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              color: isSelected ? Colors.white : const Color(0xFFc5b4e3),
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              fontSize: 13,
            ),
          ),
        ),
      ),
    );
  }
}