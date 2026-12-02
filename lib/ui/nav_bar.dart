import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'theme.dart';

class CurvedNavBar extends StatefulWidget {
  final int index;
  final ValueChanged<int> onTap;
  const CurvedNavBar({super.key, required this.index, required this.onTap});

  @override
  State<CurvedNavBar> createState() => _CurvedNavBarState();
}

class _CurvedNavBarState extends State<CurvedNavBar>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
      vsync: this, duration: const Duration(seconds: 3))
    ..repeat();

  static const _icons = <IconData>[
    Icons.favorite_border_rounded,
    Icons.groups_outlined,
    Icons.add_rounded,
    Icons.play_circle_outline_rounded,
    Icons.person_outline_rounded,
  ];

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  Widget _tabIcon(int i) {
    final icon = Icon(_icons[i],
        size: 26, color: i == widget.index ? Colors.white : AppColors.muted);
    return i == 4 ? Badge(label: const Text('3'), child: icon) : icon;
  }

  Widget _tab(int i) {
    final sel = i == widget.index;
    return Center(
      child: AnimatedSlide(
        offset: Offset(0, sel ? -0.12 : 0),
        duration: const Duration(milliseconds: 280),
        curve: Curves.easeOutBack,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _tabIcon(i),
            const SizedBox(height: 4),
            AnimatedContainer(
              duration: const Duration(milliseconds: 280),
              width: sel ? 18 : 0,
              height: 3,
              decoration: BoxDecoration(
                color: AppColors.pink,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _plus() {
    return Center(
      child: Container(
        width: 46,
        height: 46,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            colors: [Color(0xFFFF5CA8), Color(0xFFB620E0)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: const Icon(Icons.add_rounded, color: Colors.white, size: 30),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final inset = MediaQuery.of(context).padding.bottom;
    return Padding(
      padding: EdgeInsets.fromLTRB(16, 0, 16, 12 + inset),
      child: AnimatedBuilder(
        animation: _c,
        builder: (_, child) =>
            CustomPaint(foregroundPainter: _ScanPainter(_c.value), child: child),
        child: Container(
          height: 64,
          decoration: BoxDecoration(
            color: AppColors.bar,
            borderRadius: BorderRadius.circular(32),
            border: Border.all(color: const Color(0x33E91E8C)),
            boxShadow: const [
              BoxShadow(
                  color: Color(0x66000000),
                  blurRadius: 16,
                  offset: Offset(0, 6)),
            ],
          ),
          child: Row(children: [
            for (var i = 0; i < 5; i++)
              Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => widget.onTap(i),
                  child: i == 2 ? _plus() : _tab(i),
                ),
              ),
          ]),
        ),
      ),
    );
  }
}

class _ScanPainter extends CustomPainter {
  final double t;
  _ScanPainter(this.t);

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final rrect = RRect.fromRectAndRadius(
        rect.deflate(1), const Radius.circular(32));
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..shader = SweepGradient(
        colors: const [
          Color(0x00FF5CA8),
          Color(0x00FF5CA8),
          Color(0xFFFF5CA8),
          Color(0xFFFFFFFF),
          Color(0x00FF5CA8),
        ],
        stops: const [0.0, 0.65, 0.9, 0.98, 1.0],
        transform: GradientRotation(t * 2 * math.pi),
      ).createShader(rect);
    canvas.drawRRect(rrect, paint);
  }

  @override
  bool shouldRepaint(_ScanPainter old) => old.t != t;
}
