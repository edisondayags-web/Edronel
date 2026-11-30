import 'package:flutter/material.dart';
import 'theme.dart';

class CurvedNavBar extends StatelessWidget {
  final int index;
  final ValueChanged<int> onTap;
  const CurvedNavBar({super.key, required this.index, required this.onTap});

  static const _icons = <IconData>[
    Icons.favorite_border_rounded,
    Icons.groups_outlined,
    Icons.add_rounded,
    Icons.play_circle_outline_rounded,
    Icons.person_outline_rounded,
  ];

  Widget _tabIcon(int i) {
    final icon = Icon(_icons[i],
        size: 26, color: i == index ? Colors.white : AppColors.muted);
    return i == 4 ? Badge(label: const Text('3'), child: icon) : icon;
  }

  Widget _tab(int i) {
    final sel = i == index;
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
      child: Container(
        height: 64,
        decoration: BoxDecoration(
          color: AppColors.bar,
          borderRadius: BorderRadius.circular(32),
          border: Border.all(color: const Color(0x33E91E8C)),
          boxShadow: const [
            BoxShadow(
                color: Color(0x66000000), blurRadius: 16, offset: Offset(0, 6)),
          ],
        ),
        child: Row(children: [
          for (var i = 0; i < 5; i++)
            Expanded(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => onTap(i),
                child: i == 2 ? _plus() : _tab(i),
              ),
            ),
        ]),
      ),
    );
  }
}
