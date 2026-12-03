import "live_screen.dart";
import 'package:flutter/material.dart';
import 'theme.dart';

class _Clip {
  final String name, lang;
  final int price;
  final List<Color> colors;
  const _Clip(this.name, this.lang, this.price, this.colors);
}

class ForYouScreen extends StatelessWidget {
  const ForYouScreen({super.key});

  static const _clips = [
    _Clip('Maya', 'Filipino', 3000, [Color(0xFF3A0B4A), Color(0xFFE91E8C)]),
    _Clip('Aira', 'English', 2500, [Color(0xFF1B0A2B), Color(0xFF7B2FF7)]),
    _Clip('Jhen', 'Filipino', 3500, [Color(0xFF4A1070), Color(0xFFFF5CA8)]),
    _Clip('Lia', 'Filipino', 2000, [Color(0xFF2B1042), Color(0xFFB620E0)]),
    _Clip('Nika', 'English', 4000, [Color(0xFF3A0B4A), Color(0xFFFF8A5C)]),
  ];

  Widget _chip(String t) => Container(
        margin: const EdgeInsets.only(right: 6),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.4),
            borderRadius: BorderRadius.circular(10)),
        child: Text(t,
            style: const TextStyle(fontSize: 12, color: Colors.white)),
      );

  Widget _side(IconData icon, String label) => Padding(
        padding: const EdgeInsets.only(bottom: 18),
        child: Column(children: [
          Icon(icon, color: Colors.white, size: 30),
          const SizedBox(height: 2),
          Text(label,
              style: const TextStyle(fontSize: 12, color: Colors.white)),
        ]),
      );

  Widget _page(_Clip c) => Container(
        decoration: BoxDecoration(
            gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: c.colors)),
        child: Stack(children: [
          Center(
              child: Icon(Icons.person_rounded,
                  size: 160, color: Colors.white.withValues(alpha: 0.2))),
          Positioned(
            right: 16,
            bottom: 200,
            child: Column(children: [
              _side(Icons.favorite_border_rounded, '1.2k'),
              _side(Icons.chat_bubble_outline_rounded, '11'),
              _side(Icons.more_horiz_rounded, ''),
            ]),
          ),
          Positioned(
            right: 16,
            bottom: 112,
            child: Container(
              width: 62,
              height: 62,
              decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                      colors: [Color(0xFFFF8A5C), Color(0xFFE91E8C)])),
              child: const Icon(Icons.call_rounded,
                  color: Colors.white, size: 30),
            ),
          ),
          Positioned(
            left: 16,
            right: 100,
            bottom: 112,
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(c.name,
                  style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: Colors.white)),
              const SizedBox(height: 8),
              Row(children: [_chip('PHL'), _chip(c.lang), _chip('Lv5')]),
              const SizedBox(height: 8),
              Row(children: [
                const Icon(Icons.diamond_outlined,
                    size: 16, color: Color(0xFFFFD54F)),
                const SizedBox(width: 4),
                Text('${c.price}/min',
                    style: const TextStyle(fontSize: 14, color: Colors.white)),
              ]),
            ]),
          ),
        ]),
      );

  @override
  Widget build(BuildContext context) {
    return Stack(children: [
      PageView.builder(
        scrollDirection: Axis.vertical,
        itemCount: _clips.length,
        itemBuilder: (_, i) => _page(_clips[i]),
      ),
      SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
          child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, crossAxisAlignment: CrossAxisAlignment.end, children: [
            const Text('For You',
                style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: Colors.white)),
            GestureDetector(onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const LiveScreen(userID: "user1", userName: "Host", liveID: "testlive", isHost: true))), child: Text("Live",
                style: TextStyle(
                    fontSize: 17, color: Colors.white.withValues(alpha: 0.6)))),
            Text('Follow',
                style: TextStyle(
                    fontSize: 17, color: Colors.white.withValues(alpha: 0.6))),
          ]),
        ),
      ),
    ]);
  }
}
