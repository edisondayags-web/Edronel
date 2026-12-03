import 'package:flutter/material.dart';
import 'live_screen.dart';
import 'wallet.dart';

class LiveGift {
  final String name, emoji;
  final int price;
  const LiveGift(this.name, this.emoji, this.price);
}

const kLiveGifts = [
  LiveGift('Rose', '🌹', 1),
  LiveGift('Heart', '💖', 2),
  LiveGift('Teddy', '🧸', 3),
  LiveGift('Lion', '🦁', 5),
  LiveGift('Crown', '👑', 10),
  LiveGift('Car', '🏎️', 20),
];

class _Fly {
  final int id;
  final String emoji;
  _Fly(this.id, this.emoji);
}

class LiveScreen extends StatefulWidget {
  final String userID, userName, liveID;
  final bool isHost;
  const LiveScreen({
    super.key,
    required this.userID,
    required this.userName,
    required this.liveID,
    required this.isHost,
  });
  @override
  State<LiveScreen> createState() => _LiveScreenState();
}

class _LiveScreenState extends State<LiveScreen> {
  int _n = 0;
  final List<_Fly> _fly = [];

  void _send(LiveGift g) {
    if (Wallet.diamonds.value < g.price) {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Kulang ang diamonds')));
      return;
    }
    Wallet.diamonds.value -= g.price;
    final id = _n++;
    setState(() => _fly.add(_Fly(id, g.emoji)));
    Navigator.pop(context);
    Future.delayed(const Duration(milliseconds: 2200), () {
      if (mounted) setState(() => _fly.removeWhere((e) => e.id == id));
    });
  }

  void _openGifts() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1F1F1F),
      builder: (_) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Row(children: [
              ValueListenableBuilder<int>(
                valueListenable: Wallet.diamonds,
                builder: (_, d, __) => Text('💎 $d',
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w700)),
              ),
              const Spacer(),
              TextButton(
                  onPressed: () => Wallet.addDiamonds(100),
                  child: const Text('+100 💎 (test)')),
            ]),
            GridView.count(
              shrinkWrap: true,
              crossAxisCount: 3,
              childAspectRatio: 1,
              children: [
                for (final g in kLiveGifts)
                  InkWell(
                    onTap: () => _send(g),
                    child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(g.emoji, style: const TextStyle(fontSize: 40)),
                          Text(g.name,
                              style: const TextStyle(color: Colors.white)),
                          Text('💎 ${g.price}',
                              style: const TextStyle(color: Colors.white70)),
                        ]),
                  ),
              ],
            ),
          ]),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(children: [
        RawLive(
            userID: widget.userID,
            userName: widget.userName,
            liveID: widget.liveID,
            isHost: widget.isHost),
        Positioned(
          right: 16,
          bottom: 90,
          child: FloatingActionButton(
              onPressed: _openGifts,
              backgroundColor: const Color(0xFFFF5CA8),
              child: const Icon(Icons.card_giftcard, color: Colors.white)),
        ),
        for (final f in _fly)
          Positioned.fill(
            child: IgnorePointer(
              child: Align(
                alignment: Alignment.bottomCenter,
                child: TweenAnimationBuilder<double>(
                  key: ValueKey(f.id),
                  tween: Tween(begin: 0.0, end: 1.0),
                  duration: const Duration(milliseconds: 2000),
                  builder: (c, t, _) {
                    final o = t < 0.7 ? 1.0 : ((1 - t) / 0.3).clamp(0.0, 1.0);
                    return Padding(
                      padding: EdgeInsets.only(bottom: 140 + t * 320),
                      child: Opacity(
                        opacity: o,
                        child: Transform.scale(
                            scale: 1 + t * 0.8,
                            child: Text(f.emoji,
                                style: const TextStyle(fontSize: 64))),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
      ]),
    );
  }
}
