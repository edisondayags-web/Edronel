import 'package:flutter/material.dart';

class CurvedNavBar extends StatelessWidget {
  final int index;
  final ValueChanged<int> onTap;
  const CurvedNavBar({super.key, required this.index, required this.onTap});

  static const _icons = [
    Icons.home_rounded,
    Icons.search_rounded,
    Icons.favorite_rounded,
    Icons.chat_bubble_outline_rounded,
    Icons.person_outline_rounded,
  ];

  @override
  Widget build(BuildContext context) {
    final inset = MediaQuery.of(context).padding.bottom;
    return SizedBox(
      height: 90 + inset,
      child: LayoutBuilder(builder: (context, c) {
        final w = c.maxWidth;
        return Stack(clipBehavior: Clip.none, children: [
          Positioned.fill(
            child: TweenAnimationBuilder<double>(
              tween: Tween<double>(end: index.toDouble()),
              duration: const Duration(milliseconds: 320),
              curve: Curves.easeOutCubic,
              builder: (_, v, __) => CustomPaint(painter: _BarPainter(v)),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            top: 40,
            height: 48,
            child: Row(children: [
              for (var i = 0; i < 5; i++)
                Expanded(
                  child: i == 2
                      ? const SizedBox()
                      : GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () => onTap(i),
                          child: Icon(_icons[i],
                              size: 26,
                              color: i == index
                                  ? Colors.white
                                  : const Color(0xFFC9AEF0)),
                        ),
                ),
            ]),
          ),
          Positioned(
            left: w / 2 - 26,
            top: 0,
            child: GestureDetector(
              onTap: () => onTap(2),
              child: Container(
                width: 52,
                height: 52,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [Color(0xFFFF5CA8), Color(0xFFB620E0)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: const Icon(Icons.favorite, color: Colors.white, size: 28),
              ),
            ),
          ),
        ]);
      }),
    );
  }
}

class _BarPainter extends CustomPainter {
  final double pos;
  _BarPainter(this.pos);
  static const double top = 26;

  Path _notch(double cx, double w, double d) {
    return Path()
      ..moveTo(cx - w, top - 1)
      ..lineTo(cx - w, top)
      ..cubicTo(cx - w * 0.57, top, cx - w * 0.65, top + d, cx, top + d)
      ..cubicTo(cx + w * 0.65, top + d, cx + w * 0.57, top, cx + w, top)
      ..lineTo(cx + w, top - 1)
      ..close();
  }

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final unit = w / 5;
    final bar = Path()
      ..addRRect(RRect.fromLTRBAndCorners(0, top, w, size.height,
          topLeft: const Radius.circular(22),
          topRight: const Radius.circular(22)));
    var shape = Path.combine(PathOperation.difference, bar, _notch(unit * 2.5, 46, 32));
    shape = Path.combine(PathOperation.difference, shape, _notch(unit * (pos + 0.5), 36, 16));
    canvas.drawPath(shape, Paint()..color = const Color(0xFF2B1042));
  }

  @override
  bool shouldRepaint(_BarPainter old) => old.pos != pos;
}
