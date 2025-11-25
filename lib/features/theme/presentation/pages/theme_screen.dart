import 'package:flutter/material.dart';
import 'package:game_quiz/features/home/presentation/state/game_state.dart';


import 'package:flutter/material.dart';
import 'package:game_quiz/features/home/presentation/state/game_state.dart';

class ThemesScreen extends StatefulWidget {
  final GameStateManager gameState;

  const ThemesScreen({Key? key, required this.gameState}) : super(key: key);

  @override
  State<ThemesScreen> createState() => _ThemesScreenState();
}

class _ThemesScreenState extends State<ThemesScreen> {
  bool _isProcessing = false; // Prevent multiple taps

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
                      'Themes',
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

              // Themes Grid
              Expanded(
                child: ValueListenableBuilder<List<ThemeModel>>(
                  valueListenable: widget.gameState.themesNotifier,
                  builder: (context, themes, _) {
                    return ValueListenableBuilder<String>(
                      valueListenable: widget.gameState.selectedThemeNotifier,
                      builder: (context, selectedTheme, _) {
                        return ValueListenableBuilder<int>(
                          valueListenable: widget.gameState.coinsNotifier,
                          builder: (context, coins, _) {
                            return GridView.builder(
                              padding: const EdgeInsets.symmetric(horizontal: 20),
                              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 15,
                                mainAxisSpacing: 15,
                                childAspectRatio: 0.85,
                              ),
                              itemCount: themes.length,
                              itemBuilder: (context, index) {
                                final theme = themes[index];
                                return _buildThemeCard(
                                  theme,
                                  selectedTheme,
                                  coins,
                                );
                              },
                            );
                          },
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildThemeCard(
    ThemeModel theme,
    String selectedTheme,
    int coins,
  ) {
    final isSelected = selectedTheme == theme.key;
    
    return GestureDetector(
      onTap: _isProcessing ? null : () => _handleThemeTap(theme, coins),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isSelected
                ? [const Color(0xFF3f51b5), const Color(0xFF7b1fa2)]
                : [
                    Colors.white.withOpacity(0.1),
                    Colors.white.withOpacity(0.05),
                  ],
          ),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? Colors.blue : Colors.white.withOpacity(0.2),
            width: isSelected ? 3 : 1,
          ),
        ),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    theme.icon,
                    style: const TextStyle(fontSize: 50),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    theme.name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    '${theme.items.length} items',
                    style: const TextStyle(
                      color: Color(0xFFc5b4e3),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            // Unlock/Selected Badge
            Positioned(
              top: 10,
              right: 10,
              child: theme.isUnlocked
                  ? Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.green,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(
                        Icons.check,
                        color: Colors.white,
                        size: 24,
                      ),
                    )
                  : Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.amber,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.monetization_on,
                            color: Colors.white,
                            size: 16,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '${theme.price}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  // ✅ COMPLETE FIX: Async method with proper state management
  Future<void> _handleThemeTap(ThemeModel theme, int coins) async {
    if (_isProcessing) return;

    if (theme.isUnlocked) {
      // Just select the theme - instant
      widget.gameState.selectedTheme = theme.key;
      return;
    }

    if (coins >= theme.price) {
      // Set processing flag
      setState(() {
        _isProcessing = true;
      });

      // Wait a tiny bit for UI to settle
      await Future.delayed(const Duration(milliseconds: 50));

      // Unlock theme
      final updatedThemes = List<ThemeModel>.from(widget.gameState.themes);
      final index = updatedThemes.indexWhere((t) => t.key == theme.key);
      
      if (index != -1 && mounted) {
        updatedThemes[index] = theme.copyWith(isUnlocked: true);
        
        // Update state
        widget.gameState.coins = coins - theme.price;
        widget.gameState.themes = updatedThemes;
        widget.gameState.selectedTheme = theme.key;
        
        // Wait for state to propagate
        await Future.delayed(const Duration(milliseconds: 100));
        
        // Show success message
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('🎉 ${theme.name} theme unlocked!'),
              backgroundColor: Colors.green.shade600,
              duration: const Duration(seconds: 2),
            ),
          );
        }
      }

      // Reset processing flag
      if (mounted) {
        setState(() {
          _isProcessing = false;
        });
      }
    } else {
      // Not enough coins
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('❌ You need ${theme.price - coins} more coins!'),
            backgroundColor: Colors.red.shade600,
            duration: const Duration(seconds: 2),
          ),
        );
      }
    }
  }
}

