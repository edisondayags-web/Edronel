import "demo_photo.dart";
import 'package:flutter/material.dart';
import 'theme.dart';

class _Profile {
  final String name, bio, country, lang;
  final int level;
  final double h;
  final List<Color> colors;
  const _Profile(this.name, this.bio, this.country, this.lang, this.level,
      this.h, this.colors);
}

const _profiles = <_Profile>[
  _Profile('Maya', 'Hi, kwentuhan tayo', 'PHL', 'Filipino', 6, 230,
      [Color(0xFFFF5CA8), Color(0xFF7B2FF7)]),
  _Profile('Aira', 'Your lucky charm', 'PHL', 'English', 7, 290,
      [Color(0xFFB620E0), Color(0xFF3A0B4A)]),
  _Profile('Sema', 'Looking for friends', 'TUR', 'Turkish', 6, 270,
      [Color(0xFFE91E8C), Color(0xFF2B1042)]),
  _Profile('Luna', 'Welcome, new friend', 'PHL', 'Filipino', 6, 220,
      [Color(0xFF7B2FF7), Color(0xFFFF5CA8)]),
  _Profile('Riya', 'Come chat with me', 'IND', 'Hindi', 5, 250,
      [Color(0xFFFF5CA8), Color(0xFF3A0B4A)]),
  _Profile('Kai', 'Music and good vibes', 'PHL', 'Filipino', 4, 280,
      [Color(0xFF3A0B4A), Color(0xFFE91E8C)]),
];

class DiscoverScreen extends StatefulWidget {
  const DiscoverScreen({super.key});
  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen> {
  int _tab = 1;
  static const _tabs = ['Nearby', 'Discover', 'Friends'];

  Widget _chip(IconData icon, String label) {
    return Expanded(
      child: Container(
        height: 40,
        decoration: BoxDecoration(
          color: const Color(0x22FFFFFF),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(icon, size: 18, color: AppColors.muted),
          const SizedBox(width: 6),
          Text(label, style: const TextStyle(color: AppColors.text)),
          const Icon(Icons.arrow_drop_down, color: AppColors.muted),
        ]),
      ),
    );
  }

  Widget _pill(String t) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
        decoration: BoxDecoration(
          color: const Color(0x66000000),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(t,
            style: const TextStyle(color: Colors.white, fontSize: 11)),
      );

  Widget _level(int lv) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
              colors: [Color(0xFFFF5CA8), Color(0xFFB620E0)]),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text('Lv$lv',
            style: const TextStyle(color: Colors.white, fontSize: 11)),
      );

  Widget _card(_Profile p) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Container(
            height: p.h,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: p.colors,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Stack(children: [
Positioned.fill(child: ClipRRect(borderRadius: BorderRadius.circular(20), child: DemoPhoto(p.name.hashCode.abs()))),
              Positioned(
                left: 8,
                right: 8,
                bottom: 8,
                child: Wrap(spacing: 4, runSpacing: 4, children: [
                  _pill(p.country),
                  _pill(p.lang),
                  _level(p.level),
                ]),
              ),
            ]),
          ),
        ),
        const SizedBox(height: 6),
        Text(p.bio,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: AppColors.text, fontSize: 15)),
        const SizedBox(height: 4),
        Row(children: [
          Container(
            width: 28,
            height: 28,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                  colors: [Color(0xFFFF5CA8), Color(0xFFB620E0)]),
            ),
            child:
                const Icon(Icons.call_rounded, size: 16, color: Colors.white),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(p.name,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(color: AppColors.muted)),
          ),
        ]),
      ]),
    );
  }

  @override
  Widget build(BuildContext context) {
    final left = <Widget>[];
    final right = <Widget>[];
    for (var i = 0; i < _profiles.length; i++) {
      (i.isEven ? left : right).add(_card(_profiles[i]));
    }
    return SafeArea(
      child: Column(children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
            for (var i = 0; i < _tabs.length; i++)
              GestureDetector(
                onTap: () => setState(() => _tab = i),
                child: Padding(
                  padding: const EdgeInsets.only(right: 18),
                  child: AnimatedDefaultTextStyle(
                    duration: const Duration(milliseconds: 200),
                    style: TextStyle(
                      fontSize: i == _tab ? 28 : 18,
                      fontWeight:
                          i == _tab ? FontWeight.w700 : FontWeight.w500,
                      color: i == _tab ? AppColors.pink : AppColors.muted,
                    ),
                    child: Text(_tabs[i]),
                  ),
                ),
              ),
          ]),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          child: Row(children: [
            _chip(Icons.translate_rounded, 'All'),
            const SizedBox(width: 10),
            _chip(Icons.location_on_rounded, 'All'),
          ]),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 120),
            child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: Column(children: left)),
                  const SizedBox(width: 10),
                  Expanded(child: Column(children: right)),
                ]),
          ),
        ),
      ]),
    );
  }
}
