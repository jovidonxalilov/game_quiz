import 'package:flutter/material.dart';
import 'package:game_quiz/features/game_card/presentation/pages/game_page.dart';
import 'package:game_quiz/features/home/presentation/state/game_state.dart';
import 'package:game_quiz/features/theme/presentation/pages/achievement_page.dart';
import 'package:game_quiz/features/theme/presentation/pages/how_to_play.dart';
import 'package:game_quiz/features/theme/presentation/pages/theme_screen.dart';
import 'package:game_quiz/features/theme/presentation/settings_page.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  // ✅ FIXED: Initialize without any async operations
  late final GameStateManager gameState;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    
    // ✅ Initialize gameState SYNCHRONOUSLY
    gameState = GameStateManager();
    
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeIn,
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    gameState.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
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
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: MediaQuery.of(context).size.height - 
                      MediaQuery.of(context).padding.top - 
                      MediaQuery.of(context).padding.bottom,
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Title
                      const Text(
                        'Shadow Cards',
                        style: TextStyle(
                          fontSize: 56,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          letterSpacing: 2,
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'Guess the object from its shadow',
                        style: TextStyle(
                          fontSize: 18,
                          color: Color(0xFFc5b4e3),
                        ),
                      ),
                      const SizedBox(height: 60),

                      // Stats Row with ValueListenableBuilder
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ValueListenableBuilder<int>(
                            valueListenable: gameState.coinsNotifier,
                            builder: (context, coins, _) {
                              return _buildStatCard(
                                icon: Icons.monetization_on,
                                value: '$coins',
                                color: Colors.amber,
                              );
                            },
                          ),
                          const SizedBox(width: 20),
                          ValueListenableBuilder<int>(
                            valueListenable: gameState.scoreNotifier,
                            builder: (context, score, _) {
                              return _buildStatCard(
                                icon: Icons.emoji_events,
                                value: '$score',
                                color: Colors.orange,
                              );
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 50),

                      // Main Buttons
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 40),
                        child: Column(
                          children: [
                            _buildMainButton(
                              context,
                              'Play Game',
                              Icons.play_arrow_rounded,
                              [const Color(0xFF3f51b5), const Color(0xFF7b1fa2)],
                              () => _navigateToGame(false),
                            ),
                            const SizedBox(height: 15),
                            _buildMainButton(
                              context,
                              'Quiz Mode',
                              Icons.quiz_outlined,
                              [const Color(0xFF00897b), const Color(0xFF00695c)],
                              () => _navigateToGame(true),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 40),

                      // Secondary Buttons
                      Wrap(
                        spacing: 15,
                        runSpacing: 15,
                        alignment: WrapAlignment.center,
                        children: [
                          _buildSecondaryButton(
                            context,
                            'Themes',
                            Icons.palette_outlined,
                            () => _navigateToThemes(),
                          ),
                          _buildSecondaryButton(
                            context,
                            'Achievements',
                            Icons.emoji_events_outlined,
                            () => _navigateToAchievements(),
                          ),
                          _buildSecondaryButton(
                            context,
                            'Settings',
                            Icons.settings_outlined,
                            () => _navigateToSettings(),
                          ),
                          _buildSecondaryButton(
                            context,
                            'How to Play',
                            Icons.help_outline,
                            () => _navigateToHowToPlay(),
                          ),
                        ],
                      ),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required String value,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(width: 10),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMainButton(
    BuildContext context,
    String text,
    IconData icon,
    List<Color> colors,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: colors),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: colors[0].withOpacity(0.5),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white, size: 32),
            const SizedBox(width: 12),
            Text(
              text,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSecondaryButton(
    BuildContext context,
    String text,
    IconData icon,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.1),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Colors.white.withOpacity(0.2)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.white, size: 24),
            const SizedBox(height: 5),
            Text(
              text,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _navigateToGame(bool isQuizMode) {
    if (!mounted) return;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => GameScreen(
          gameState: gameState,
          isQuizMode: isQuizMode,
        ),
      ),
    );
  }

  void _navigateToThemes() {
    if (!mounted) return;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ThemesScreen(gameState: gameState),
      ),
    );
  }

  void _navigateToAchievements() {
    if (!mounted) return;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AchievementsScreen(gameState: gameState),
      ),
    );
  }

  void _navigateToSettings() {
    if (!mounted) return;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SettingsScreen(gameState: gameState),
      ),
    );
  }

  void _navigateToHowToPlay() {
    if (!mounted) return;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const HowToPlayScreen(),
      ),
    );
  }
}