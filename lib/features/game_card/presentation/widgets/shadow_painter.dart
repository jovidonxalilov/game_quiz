// import 'dart:ui';

// import 'package:flutter/material.dart';

// class ShadowShapePainter extends CustomPainter {
//   final String shapeName;
//   final Color color;
//   final bool showResult;
//   final bool isCorrect;
//   final bool isMini;

//   ShadowShapePainter({
//     required this.shapeName,
//     this.color = const Color(0xFFB8C5D0),
//     this.showResult = false,
//     this.isCorrect = false,
//     this.isMini = false,
//   });

//   @override
//   void paint(Canvas canvas, Size size) {
//     final paint = Paint()
//       ..color = color
//       ..style = PaintingStyle.fill;

//     final centerX = size.width / 2;
//     final centerY = size.height / 2;

//     switch (shapeName.toLowerCase()) {
//       case 'fork':
//         _drawFork(canvas, size, paint);
//         break;
//       case 'knife':
//         _drawKnife(canvas, size, paint);
//         break;
//       case 'spoon':
//         _drawSpoon(canvas, size, paint);
//         break;
//       case 'cup':
//         _drawCup(canvas, size, paint);
//         break;
//       case 'plate':
//         _drawPlate(canvas, size, paint);
//         break;
//       case 'pot':
//         _drawPot(canvas, size, paint);
//         break;
//       case 'pan':
//         _drawPan(canvas, size, paint);
//         break;
//       case 'ball':
//         _drawBall(canvas, size, paint);
//         break;
//       case 'car':
//         _drawCar(canvas, size, paint);
//         break;
//       case 'phone':
//         _drawPhone(canvas, size, paint);
//         break;
//       case 'laptop':
//         _drawLaptop(canvas, size, paint);
//         break;
//       case 'crown':
//         _drawCrown(canvas, size, paint);
//         break;
//       default:
//         _drawDefault(canvas, size, paint);
//     }
//   }

//   void _drawFork(Canvas canvas, Size size, Paint paint) {
//     final path = Path();
//     final w = size.width;
//     final h = size.height;
    
//     // Handle
//     path.addRRect(RRect.fromRectAndRadius(
//       Rect.fromLTWH(w * 0.4, h * 0.5, w * 0.2, h * 0.45),
//       const Radius.circular(8),
//     ));
    
//     // Prongs
//     for (int i = 0; i < 4; i++) {
//       path.addRRect(RRect.fromRectAndRadius(
//         Rect.fromLTWH(w * 0.25 + i * w * 0.12, h * 0.05, w * 0.1, h * 0.5),
//         const Radius.circular(4),
//       ));
//     }
    
//     canvas.drawPath(path, paint);
//   }

//   void _drawKnife(Canvas canvas, Size size, Paint paint) {
//     final path = Path();
//     final w = size.width;
//     final h = size.height;
    
//     // Handle
//     path.addRRect(RRect.fromRectAndRadius(
//       Rect.fromLTWH(w * 0.35, h * 0.6, w * 0.3, h * 0.35),
//       const Radius.circular(8),
//     ));
    
//     // Blade
//     path.moveTo(w * 0.5, h * 0.05);
//     path.lineTo(w * 0.55, h * 0.6);
//     path.lineTo(w * 0.45, h * 0.6);
//     path.close();
    
//     canvas.drawPath(path, paint);
//   }

//   void _drawSpoon(Canvas canvas, Size size, Paint paint) {
//     final path = Path();
//     final w = size.width;
//     final h = size.height;
    
//     // Handle
//     path.addRRect(RRect.fromRectAndRadius(
//       Rect.fromLTWH(w * 0.4, h * 0.45, w * 0.2, h * 0.5),
//       const Radius.circular(8),
//     ));
    
//     // Bowl
//     path.addOval(Rect.fromLTWH(w * 0.3, h * 0.05, w * 0.4, h * 0.45));
    
//     canvas.drawPath(path, paint);
//   }

//   void _drawCup(Canvas canvas, Size size, Paint paint) {
//     final path = Path();
//     final w = size.width;
//     final h = size.height;
    
//     // Cup body
//     path.moveTo(w * 0.25, h * 0.3);
//     path.lineTo(w * 0.3, h * 0.8);
//     path.lineTo(w * 0.7, h * 0.8);
//     path.lineTo(w * 0.75, h * 0.3);
//     path.close();
    
//     // Handle
//     path.addOval(Rect.fromLTWH(w * 0.75, h * 0.4, w * 0.15, h * 0.3));
    
//     canvas.drawPath(path, paint);
//   }

//   void _drawPlate(Canvas canvas, Size size, Paint paint) {
//     final centerX = size.width / 2;
//     final centerY = size.height / 2;
//     final radius = size.width * 0.4;
    
//     // Outer circle
//     canvas.drawCircle(Offset(centerX, centerY), radius, paint);
    
//     // Inner circle (white)
//     final innerPaint = Paint()
//       ..color = Colors.white
//       ..style = PaintingStyle.fill;
//     canvas.drawCircle(Offset(centerX, centerY), radius * 0.7, innerPaint);
//   }

//   void _drawPot(Canvas canvas, Size size, Paint paint) {
//     final path = Path();
//     final w = size.width;
//     final h = size.height;
    
//     // Pot body
//     path.addRRect(RRect.fromRectAndRadius(
//       Rect.fromLTWH(w * 0.25, h * 0.3, w * 0.5, h * 0.5),
//       const Radius.circular(15),
//     ));
    
//     // Handles
//     path.addOval(Rect.fromLTWH(w * 0.1, h * 0.4, w * 0.15, h * 0.2));
//     path.addOval(Rect.fromLTWH(w * 0.75, h * 0.4, w * 0.15, h * 0.2));
    
//     canvas.drawPath(path, paint);
//   }

//   void _drawPan(Canvas canvas, Size size, Paint paint) {
//     final path = Path();
//     final w = size.width;
//     final h = size.height;
    
//     // Pan body
//     canvas.drawOval(Rect.fromLTWH(w * 0.15, h * 0.3, w * 0.5, h * 0.4), paint);
    
//     // Handle
//     path.addRRect(RRect.fromRectAndRadius(
//       Rect.fromLTWH(w * 0.65, h * 0.45, w * 0.3, h * 0.1),
//       const Radius.circular(4),
//     ));
    
//     canvas.drawPath(path, paint);
//   }

//   void _drawBall(Canvas canvas, Size size, Paint paint) {
//     final centerX = size.width / 2;
//     final centerY = size.height / 2;
//     final radius = size.width * 0.35;
    
//     canvas.drawCircle(Offset(centerX, centerY), radius, paint);
//   }

//   void _drawCar(Canvas canvas, Size size, Paint paint) {
//     final path = Path();
//     final w = size.width;
//     final h = size.height;
    
//     // Car body
//     path.addRRect(RRect.fromRectAndRadius(
//       Rect.fromLTWH(w * 0.15, h * 0.4, w * 0.7, h * 0.3),
//       const Radius.circular(8),
//     ));
    
//     // Car top
//     path.addRRect(RRect.fromRectAndRadius(
//       Rect.fromLTWH(w * 0.3, h * 0.2, w * 0.4, h * 0.25),
//       const Radius.circular(8),
//     ));
    
//     // Wheels
//     canvas.drawCircle(Offset(w * 0.3, h * 0.7), w * 0.1, paint);
//     canvas.drawCircle(Offset(w * 0.7, h * 0.7), w * 0.1, paint);
    
//     canvas.drawPath(path, paint);
//   }

//   void _drawPhone(Canvas canvas, Size size, Paint paint) {
//     final w = size.width;
//     final h = size.height;
    
//     canvas.drawRRect(
//       RRect.fromRectAndRadius(
//         Rect.fromLTWH(w * 0.3, h * 0.1, w * 0.4, h * 0.8),
//         const Radius.circular(15),
//       ),
//       paint,
//     );
//   }

//   void _drawLaptop(Canvas canvas, Size size, Paint paint) {
//     final path = Path();
//     final w = size.width;
//     final h = size.height;
    
//     // Screen
//     path.addRRect(RRect.fromRectAndRadius(
//       Rect.fromLTWH(w * 0.2, h * 0.1, w * 0.6, h * 0.4),
//       const Radius.circular(5),
//     ));
    
//     // Keyboard base
//     path.addRRect(RRect.fromRectAndRadius(
//       Rect.fromLTWH(w * 0.1, h * 0.5, w * 0.8, h * 0.15),
//       const Radius.circular(5),
//     ));
    
//     canvas.drawPath(path, paint);
//   }

//   void _drawCrown(Canvas canvas, Size size, Paint paint) {
//     final path = Path();
//     final w = size.width;
//     final h = size.height;
    
//     // Crown base
//     path.moveTo(w * 0.2, h * 0.7);
//     path.lineTo(w * 0.3, h * 0.3);
//     path.lineTo(w * 0.4, h * 0.5);
//     path.lineTo(w * 0.5, h * 0.2);
//     path.lineTo(w * 0.6, h * 0.5);
//     path.lineTo(w * 0.7, h * 0.3);
//     path.lineTo(w * 0.8, h * 0.7);
//     path.close();
    
//     canvas.drawPath(path, paint);
//   }

//   void _drawDefault(Canvas canvas, Size size, Paint paint) {
//     final centerX = size.width / 2;
//     final centerY = size.height / 2;
    
//     canvas.drawRRect(
//       RRect.fromRectAndRadius(
//         Rect.fromCenter(
//           center: Offset(centerX, centerY),
//           width: size.width * 0.6,
//           height: size.height * 0.6,
//         ),
//         const Radius.circular(20),
//       ),
//       paint,
//     );
//   }

//   @override
//   bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
// }