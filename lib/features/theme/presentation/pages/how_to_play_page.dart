// import 'package:flutter/material.dart';
// import 'package:game_quiz/features/game_card/data/model/game_model.dart';

// class ShadowCardWidget extends StatefulWidget {
//   final GameCard card;
//   final bool isSelected;
//   final bool showResult;
//   final VoidCallback onTap;

//   const ShadowCardWidget({
//     Key? key,
//     required this.card,
//     required this.isSelected,
//     required this.showResult,
//     required this.onTap,
//   }) : super(key: key);

//   @override
//   State<ShadowCardWidget> createState() => _ShadowCardWidgetState();
// }

// class _ShadowCardWidgetState extends State<ShadowCardWidget>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _controller;
//   late Animation<double> _scaleAnimation;
//   bool _isHovered = false;

//   @override
//   void initState() {
//     super.initState();
//     _controller = AnimationController(
//       duration: const Duration(milliseconds: 200),
//       vsync: this,
//     );
//     _scaleAnimation = Tween<double>(begin: 1.0, end: 1.05).animate(
//       CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
//     );
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     Color cardColor;
//     if (widget.showResult && widget.isSelected) {
//       cardColor = widget.card.isCorrect ? Colors.green : Colors.red;
//     } else {
//       cardColor = const Color(0xFF2d1b69);
//     }

//     return GestureDetector(
//       onTapDown: (_) {
//         setState(() => _isHovered = true);
//         _controller.forward();
//       },
//       onTapUp: (_) {
//         setState(() => _isHovered = false);
//         _controller.reverse();
//         widget.onTap();
//       },
//       onTapCancel: () {
//         setState(() => _isHovered = false);
//         _controller.reverse();
//       },
//       child: ScaleTransition(
//         scale: _scaleAnimation,
//         child: Container(
//           width: 120,
//           height: 160,
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//               colors: [
//                 cardColor,
//                 cardColor.withOpacity(0.7),
//               ],
//             ),
//             borderRadius: BorderRadius.circular(15),
//             border: Border.all(
//               color: Colors.white.withOpacity(0.3),
//               width: 2,
//             ),
//             boxShadow: [
//               BoxShadow(
//                 color: cardColor.withOpacity(0.5),
//                 blurRadius: widget.isSelected ? 30 : 15,
//                 spreadRadius: widget.isSelected ? 5 : 0,
//               ),
//             ],
//           ),
//           child: Stack(
//             children: [
//               // Shadow Effect - ANIQ KO'RINADI
//               if (!widget.showResult)
//                 Center(
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       // Qora soya quti
//                       Container(
//                         width: 80,
//                         height: 80,
//                         decoration: BoxDecoration(
//                           color: Colors.black.withOpacity(0.9),
//                           borderRadius: BorderRadius.circular(12),
//                           boxShadow: [
//                             BoxShadow(
//                               color: Colors.black.withOpacity(0.5),
//                               blurRadius: 10,
//                               spreadRadius: 2,
//                             ),
//                           ],
//                         ),
//                         child: Center(
//                           child: Text(
//                             widget.card.emoji,
//                             style: TextStyle(
//                               fontSize: 50,
//                               color: Colors.white.withOpacity(
//                                 _isHovered ? 0.4 : 0.15,
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),
//                       const SizedBox(height: 10),
//                       // "TAP TO GUESS" matn
//                       Container(
//                         padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                         decoration: BoxDecoration(
//                           color: Colors.white.withOpacity(0.1),
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                         child: const Text(
//                           'TAP TO GUESS',
//                           style: TextStyle(
//                             color: Colors.white70,
//                             fontSize: 9,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               // Natija ko'rsatish
//               if (widget.showResult && widget.isSelected)
//                 Center(
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       // Emoji to'liq ko'rinadi
//                       Text(
//                         widget.card.emoji,
//                         style: const TextStyle(
//                           fontSize: 55,
//                         ),
//                       ),
//                       const SizedBox(height: 8),
//                       // Check yoki X belgisi
//                       Container(
//                         padding: const EdgeInsets.all(8),
//                         decoration: BoxDecoration(
//                           color: Colors.white.withOpacity(0.2),
//                           shape: BoxShape.circle,
//                         ),
//                         child: Text(
//                           widget.card.isCorrect ? '✓' : '✗',
//                           style: const TextStyle(
//                             fontSize: 30,
//                             color: Colors.white,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ),
//                       const SizedBox(height: 5),
//                       // Nom
//                       Text(
//                         widget.card.name,
//                         style: const TextStyle(
//                           color: Colors.white,
//                           fontSize: 14,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }