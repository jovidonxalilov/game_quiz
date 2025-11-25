import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:game_quiz/features/home/presentation/state/game_state.dart';


class GameScreen extends StatefulWidget {
  final GameStateManager gameState;
  final bool isQuizMode;

  const GameScreen({
    Key? key,
    required this.gameState,
    required this.isQuizMode,
  }) : super(key: key);

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  // ValueNotifiers for local game state
  final ValueNotifier<List<GameCard>> currentCardsNotifier = ValueNotifier<List<GameCard>>([]);
  final ValueNotifier<GameCard?> selectedCardNotifier = ValueNotifier<GameCard?>(null);
  final ValueNotifier<bool> showResultNotifier = ValueNotifier<bool>(false);
  final ValueNotifier<String> quizQuestionNotifier = ValueNotifier<String>('');
  final ValueNotifier<bool> isPausedNotifier = ValueNotifier<bool>(false);

  // SVG mapping - only available SVGs
  final Map<String, String> availableSvgs = {
    // Electronics (Case-insensitive)
    'Phone': 'assets/svg/phone.svg',
    'phone': 'assets/svg/phone.svg',
    'Laptop': 'assets/svg/laptop.svg',
    'laptop': 'assets/svg/laptop.svg',
    'Watch': 'assets/svg/watch.svg',
    'watch': 'assets/svg/watch.svg',
    'Camera': 'assets/svg/camera.svg',
    'camera': 'assets/svg/camera.svg',
    'Headset': 'assets/svg/headset.svg',
    'headset': 'assets/svg/headset.svg',
    'Mouse': 'assets/svg/mouse.svg',
    'mouse': 'assets/svg/mouse.svg',
    'Keyboard': 'assets/svg/keyboard.svg',
    'keyboard': 'assets/svg/keyboard.svg',
    'Tablet': 'assets/svg/tablet.svg',
    'tablet': 'assets/svg/tablet.svg',
    
    // Toys
    'Car': 'assets/svg/car.svg',
    'car': 'assets/svg/car.svg',
    'Blocks': 'assets/svg/blocks.svg',
    'blocks': 'assets/svg/blocks.svg',
    'Puzzle': 'assets/svg/puzzle.svg',
    'puzzle': 'assets/svg/puzzle.svg',
    'Train': 'assets/svg/train.svg',
    'train': 'assets/svg/train.svg',
    'Robot': 'assets/svg/robot.svg',
    'robot': 'assets/svg/robot.svg',
    
    // Castle
    'Crown': 'assets/svg/crown.svg',
    'crown': 'assets/svg/crown.svg',
    'Sword': 'assets/svg/sword.svg',
    'sword': 'assets/svg/sword.svg',
    'Shield': 'assets/svg/shield.svg',
    'shield': 'assets/svg/shield.svg',
    'Scroll': 'assets/svg/scroll.svg',
    'scroll': 'assets/svg/scroll.svg',
    'Coin': 'assets/svg/coins.svg',
    'coin': 'assets/svg/coins.svg',
    'Coins': 'assets/svg/coins.svg',
    'coins': 'assets/svg/coins.svg',
  };

  @override
  void initState() {
    super.initState();
    widget.gameState.resetGame();
    _initializeGame();
    
    if (widget.isQuizMode) {
      _startTimer();
    }
  }

  @override
  void dispose() {
    currentCardsNotifier.dispose();
    selectedCardNotifier.dispose();
    showResultNotifier.dispose();
    quizQuestionNotifier.dispose();
    isPausedNotifier.dispose();
    super.dispose();
  }

  void _initializeGame() {
    try {
      final theme = widget.gameState.themes.firstWhere(
        (t) => t.key == widget.gameState.selectedTheme,
        orElse: () => widget.gameState.themes.first,
      );

      final availableItems = theme.items
          .where((item) => availableSvgs.containsKey(item))
          .toList();

      if (availableItems.length < 3) {
        _showThemeError(theme.name);
        return;
      }

      _generateCards();
    } catch (e) {
      print('❌ Error initializing game: $e');
      // Fallback to first theme if error occurs
      widget.gameState.selectedTheme = widget.gameState.themes.first.key;
      _generateCards();
    }
  }

  void _showThemeError(String themeName) {
    // Delay to ensure context is ready
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('⚠️ $themeName theme needs more SVG icons!\nTry: Electronics, Toys, or Castle'),
          backgroundColor: Colors.orange.shade700,
          duration: const Duration(seconds: 3),
        ),
      );
      
      // Navigate back after showing error
      Future.delayed(const Duration(milliseconds: 800), () {
        if (mounted) {
          Navigator.of(context).pop();
        }
      });
    });
  }

  void _startTimer() {
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted && !isPausedNotifier.value && widget.isQuizMode) {
        widget.gameState.timer++;
        _startTimer();
      }
    });
  }

  void _generateCards() {
    if (!mounted) return; // Safety check
    
    try {
      final theme = widget.gameState.themes.firstWhere(
        (t) => t.key == widget.gameState.selectedTheme,
        orElse: () => widget.gameState.themes.first,
      );

      final availableItems = theme.items
          .where((item) => availableSvgs.containsKey(item))
          .toList();

      if (availableItems.isEmpty) {
        print('⚠️ No available items for theme ${theme.name}');
        return;
      }

      final numCards = widget.gameState.difficulty == Difficulty.easy
          ? 3
          : widget.gameState.difficulty == Difficulty.normal
              ? 4
              : 5;

      final actualNumCards = numCards > availableItems.length 
          ? availableItems.length 
          : numCards;

      final shuffled = List<String>.from(availableItems)..shuffle();
      final selectedItems = shuffled.take(actualNumCards).toList();
      final correctIndex = DateTime.now().millisecond % actualNumCards;

      final cards = List.generate(
        actualNumCards,
        (index) => GameCard(
          id: index,
          name: selectedItems[index],
          isCorrect: index == correctIndex,
          emoji: availableSvgs[selectedItems[index]]!,
        ),
      );

      currentCardsNotifier.value = cards;
      
      final correctCard = cards.firstWhere((c) => c.isCorrect);
      
      if (widget.isQuizMode) {
        quizQuestionNotifier.value = _getQuizQuestion(widget.gameState.selectedTheme);
      } else {
        quizQuestionNotifier.value = 'What is this object? Find the ${correctCard.name}';
      }

      selectedCardNotifier.value = null;
      showResultNotifier.value = false;
    } catch (e) {
      print('❌ Error generating cards: $e');
    }
  }

  String _getQuizQuestion(String themeKey) {
    final questions = {
      'electronics': [
        'What electronic device is this?',
        'Which gadget do you use?',
        'Find the tech device!',
      ],
      'toys': [
        'What children play with?',
        'What is a popular toy?',
        'Find the toy!',
      ],
      'castle': [
        'What can you find in a castle?',
        'What did knights use?',
        'Find the medieval item!',
      ],
    };

    final themeQuestions = questions[themeKey] ?? [
      'What is this object?',
      'Find the correct item!',
    ];

    return themeQuestions[DateTime.now().second % themeQuestions.length];
  }

  void _handleCardSelect(GameCard card) {
    if (selectedCardNotifier.value != null || showResultNotifier.value) return;
    if (!mounted) return;

    selectedCardNotifier.value = card;
    showResultNotifier.value = true;

    if (card.isCorrect) {
      final earnedCoins = widget.gameState.difficulty == Difficulty.easy
          ? 5
          : widget.gameState.difficulty == Difficulty.normal
              ? 10
              : 15;

      widget.gameState.score += 100;
      widget.gameState.coins += earnedCoins;
      widget.gameState.streak++;

      Future.delayed(const Duration(milliseconds: 1500), () {
        if (!mounted) return;
        widget.gameState.level++;
        _generateCards();
      });
    } else {
      widget.gameState.streak = 0;
      
      Future.delayed(const Duration(milliseconds: 1500), () {
        if (!mounted) return;
        _generateCards();
      });
    }
  }

  void _handleSkip() {
    if (widget.gameState.skipsLeft > 0) {
      widget.gameState.skipsLeft--;
      _generateCards();
    }
  }

  void _handleHint() {
    if (!mounted) return;
    
    if (widget.gameState.coins >= 5 && widget.gameState.hintsEnabled) {
      widget.gameState.coins -= 5;
      
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('💡 Hint: Look carefully at the icon shapes!'),
            duration: const Duration(seconds: 2),
            backgroundColor: Colors.blue.shade600,
            behavior: SnackBarBehavior.floating,
          ),
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE8F4F8),
      body: SafeArea(
        child: Column(
          children: [
            // Header with ValueListenableBuilder
            _buildHeader(),

            // Main Content
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      // Question Card
                      ValueListenableBuilder<String>(
                        valueListenable: quizQuestionNotifier,
                        builder: (context, question, _) {
                          return _buildQuestionCard(question);
                        },
                      ),
                      const SizedBox(height: 30),

                      // Answer Cards with ValueListenableBuilder
                      ValueListenableBuilder<List<GameCard>>(
                        valueListenable: currentCardsNotifier,
                        builder: (context, cards, _) {
                          return ValueListenableBuilder<GameCard?>(
                            valueListenable: selectedCardNotifier,
                            builder: (context, selectedCard, _) {
                              return ValueListenableBuilder<bool>(
                                valueListenable: showResultNotifier,
                                builder: (context, showResult, _) {
                                  return Column(
                                    children: cards.map((card) {
                                      final isSelected = selectedCard?.id == card.id;
                                      
                                      return Padding(
                                        padding: const EdgeInsets.only(bottom: 12),
                                        child: _buildSvgAnswerButton(
                                          svgPath: card.emoji,
                                          name: card.name,
                                          isSelected: isSelected,
                                          isCorrect: card.isCorrect,
                                          showResult: showResult,
                                          onTap: () => _handleCardSelect(card),
                                        ),
                                      );
                                    }).toList(),
                                  );
                                },
                              );
                            },
                          );
                        },
                      ),

                      const SizedBox(height: 100), // Space for bottom bar
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      // Bottom Navigation Bar with Skip and Hint
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  ValueListenableBuilder<int>(
                    valueListenable: widget.gameState.scoreNotifier,
                    builder: (context, score, _) => _buildHeaderStat('Score', score.toString(), const Color(0xFF2C3E50)),
                  ),
                  const SizedBox(width: 10),
                  ValueListenableBuilder<int>(
                    valueListenable: widget.gameState.streakNotifier,
                    builder: (context, streak, _) => _buildHeaderStat('Streak', streak.toString(), const Color(0xFF2C3E50)),
                  ),
                  const SizedBox(width: 10),
                  ValueListenableBuilder<int>(
                    valueListenable: widget.gameState.levelNotifier,
                    builder: (context, level, _) => _buildHeaderStat('Level', level.toString(), const Color(0xFF2C3E50)),
                  ),
                  const SizedBox(width: 10),
                  ValueListenableBuilder<int>(
                    valueListenable: widget.gameState.coinsNotifier,
                    builder: (context, coins, _) => _buildHeaderStat('Coins', coins.toString(), const Color(0xFF2C3E50)),
                  ),
                  if (widget.isQuizMode) ...[
                    const SizedBox(width: 10),
                    ValueListenableBuilder<int>(
                      valueListenable: widget.gameState.timerNotifier,
                      builder: (context, timer, _) => _buildHeaderStat('Time', '${timer}s', const Color(0xFF2C3E50)),
                    ),
                  ],
                ],
              ),
            ),
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              ValueListenableBuilder<bool>(
                valueListenable: isPausedNotifier,
                builder: (context, isPaused, _) {
                  return IconButton(
                    icon: Icon(
                      isPaused ? Icons.play_arrow : Icons.pause,
                      color: const Color(0xFF2C3E50),
                    ),
                    onPressed: () {
                      isPausedNotifier.value = !isPausedNotifier.value;
                    },
                  );
                },
              ),
              IconButton(
                icon: const Icon(Icons.home, color: Color(0xFF2C3E50)),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuestionCard(String question) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF5C6BC0), Color(0xFF3F51B5)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.indigo.withOpacity(0.4),
            blurRadius: 20,
            spreadRadius: 2,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.help_outline,
              color: Colors.white,
              size: 32,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            question,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
              height: 1.4,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Row(
            children: [
              // Skip Button
              Expanded(
                child: ValueListenableBuilder<int>(
                  valueListenable: widget.gameState.skipsLeftNotifier,
                  builder: (context, skipsLeft, _) {
                    final enabled = skipsLeft > 0;
                    return GestureDetector(
                      onTap: enabled ? _handleSkip : null,
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        decoration: BoxDecoration(
                          gradient: enabled
                              ? const LinearGradient(
                                  colors: [Color(0xFFFF9800), Color(0xFFF57C00)],
                                )
                              : null,
                          color: enabled ? null : Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: enabled ? [
                            BoxShadow(
                              color: const Color(0xFFFF9800).withOpacity(0.3),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ] : [],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.skip_next_rounded,
                              color: enabled ? Colors.white : Colors.grey.shade500,
                              size: 24,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Skip ($skipsLeft)',
                              style: TextStyle(
                                color: enabled ? Colors.white : Colors.grey.shade500,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(width: 12),
              // Hint Button
              Expanded(
                child: ValueListenableBuilder<int>(
                  valueListenable: widget.gameState.coinsNotifier,
                  builder: (context, coins, _) {
                    return ValueListenableBuilder<bool>(
                      valueListenable: widget.gameState.hintsEnabledNotifier,
                      builder: (context, hintsEnabled, _) {
                        final enabled = coins >= 5 && hintsEnabled;
                        return GestureDetector(
                          onTap: enabled ? _handleHint : null,
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            decoration: BoxDecoration(
                              gradient: enabled
                                  ? const LinearGradient(
                                      colors: [Color(0xFF2196F3), Color(0xFF1976D2)],
                                    )
                                  : null,
                              color: enabled ? null : Colors.grey.shade300,
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: enabled ? [
                                BoxShadow(
                                  color: const Color(0xFF2196F3).withOpacity(0.3),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ] : [],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.lightbulb_rounded,
                                  color: enabled ? Colors.white : Colors.grey.shade500,
                                  size: 24,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'Hint (5 💰)',
                                  style: TextStyle(
                                    color: enabled ? Colors.white : Colors.grey.shade500,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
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

  Widget _buildSvgAnswerButton({
    required String svgPath,
    required String name,
    required bool isSelected,
    required bool isCorrect,
    required bool showResult,
    required VoidCallback onTap,
  }) {
    Color buttonColor = Colors.white;
    Color borderColor = const Color(0xFFE0E0E0);
    
    if (showResult) {
      if (isCorrect) {
        buttonColor = Colors.green.shade50;
        borderColor = Colors.green.shade600;
      } else if (isSelected) {
        buttonColor = Colors.red.shade50;
        borderColor = Colors.red.shade600;
      }
    }

    return GestureDetector(
      onTap: showResult ? null : onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: buttonColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: borderColor,
            width: showResult && (isCorrect || isSelected) ? 3 : 2,
          ),
          boxShadow: [
            BoxShadow(
              color: showResult && isCorrect 
                  ? Colors.green.withOpacity(0.3)
                  : showResult && isSelected
                      ? Colors.red.withOpacity(0.3)
                      : Colors.grey.withOpacity(0.15),
              blurRadius: 12,
              spreadRadius: 2,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                color: showResult && isCorrect
                    ? Colors.green.shade100
                    : showResult && isSelected
                        ? Colors.red.shade100
                        : const Color(0xFFF5F5F5),
                borderRadius: BorderRadius.circular(15),
                border: Border.all(
                  color: showResult && (isCorrect || isSelected)
                      ? (isCorrect ? Colors.green.shade300 : Colors.red.shade300)
                      : const Color(0xFFE0E0E0),
                  width: 2,
                ),
              ),
              child: Center(
                child: ColorFiltered(
                  colorFilter: ColorFilter.mode(
                    showResult && (isCorrect || isSelected)
                        ? Colors.transparent
                        : Colors.grey.shade400,
                    showResult && (isCorrect || isSelected)
                        ? BlendMode.dst
                        : BlendMode.srcATop,
                  ),
                  child: SvgPicture.asset(
                    svgPath,
                    width: 45,
                    height: 45,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Text(
                name,
                style: TextStyle(
                  color: showResult && (isCorrect || isSelected)
                      ? (isCorrect ? Colors.green.shade800 : Colors.red.shade800)
                      : const Color(0xFF2C3E50),
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.3,
                ),
              ),
            ),
            const SizedBox(width: 8),
            if (showResult && isCorrect)
              Icon(Icons.check_circle, color: Colors.green.shade600, size: 32),
            if (showResult && isSelected && !isCorrect)
              Icon(Icons.cancel, color: Colors.red.shade600, size: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderStat(String label, String value, Color textColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.15),
            blurRadius: 5,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: TextStyle(
              color: textColor.withOpacity(0.7),
              fontSize: 10,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: TextStyle(
              color: textColor,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

