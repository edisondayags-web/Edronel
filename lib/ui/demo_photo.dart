import 'package:flutter/material.dart';

class DemoPhoto extends StatelessWidget {
  final int index;
  const DemoPhoto(this.index, {super.key});

  @override
  Widget build(BuildContext context) {
    final n = [44, 12, 68, 25, 33, 51, 9, 76][index % 8];
    return Image.network(
      'https://randomuser.me/api/portraits/women/$n.jpg',
      fit: BoxFit.cover,
      width: double.infinity,
      height: double.infinity,
      frameBuilder: (c, child, frame, sync) => AnimatedOpacity(
        opacity: frame == null ? 0 : 1,
        duration: const Duration(milliseconds: 600),
        child: child,
      ),
      errorBuilder: (c, e, s) => const SizedBox(),
    );
  }
}

class LiveBadge extends StatefulWidget {
  const LiveBadge({super.key});
  @override
  State<LiveBadge> createState() => _LiveBadgeState();
}

class _LiveBadgeState extends State<LiveBadge>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 900))
    ..repeat(reverse: true);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => FadeTransition(
        opacity: Tween(begin: 0.4, end: 1.0).animate(_c),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          decoration: BoxDecoration(
              color: Colors.red, borderRadius: BorderRadius.circular(10)),
          child: const Text('LIVE',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.bold)),
        ),
      );
}
