import 'package:flutter/material.dart';
import 'package:game_quiz/features/game_card/data/model/game_model.dart';

class ShadowCardWidget extends StatelessWidget {
  final GameCard card;
  final bool isSelected;
  final bool showResult;
  final VoidCallback onTap;

  const ShadowCardWidget({
    Key? key,
    required this.card,
    required this.isSelected,
    required this.showResult,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      height: 100,
      child: Center(
        child: Text('Deprecated', style: TextStyle(color: Colors.grey)),
      ),
    );
  }
}
