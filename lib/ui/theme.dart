import 'package:flutter/material.dart';

class AppColors {
  static const bgTop = Color(0xFF1B0A2B);
  static const bgBottom = Color(0xFF3A0B4A);
  static const bar = Color(0xFF2B1042);
  static const pink = Color(0xFFF06AB8);
  static const hot = Color(0xFFE91E8C);
  static const muted = Color(0xFFC9AEF0);
  static const text = Color(0xFFF3E8FF);
}

class AppBackdrop extends StatelessWidget {
  final Widget child;
  const AppBackdrop({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.bgTop, AppColors.bgBottom],
        ),
      ),
      child: Stack(fit: StackFit.expand, children: [
        const Positioned(
            left: -30,
            top: 120,
            child: Icon(Icons.favorite, size: 150, color: Color(0x1AE91E8C))),
        const Positioned(
            right: -20,
            top: 300,
            child: Icon(Icons.favorite, size: 90, color: Color(0x1AE91E8C))),
        const Positioned(
            left: 40,
            bottom: 160,
            child: Icon(Icons.favorite, size: 60, color: Color(0x14E91E8C))),
        child,
      ]),
    );
  }
}
