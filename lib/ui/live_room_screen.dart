import 'package:flutter/material.dart';
import 'theme.dart';
import 'wallet.dart';

class LiveRoomScreen extends StatefulWidget {
  final String name;
  final int viewers;
  final List<Color> colors;
  const LiveRoomScreen(
      {super.key,
      required this.name,
      required this.viewers,
      required this.colors});
  @override
  State<LiveRoomScreen> createState() => _LiveRoomScreenState();
}

class _LiveRoomScreenState extends State<LiveRoomScreen> {
  final _ctrl = TextEditingController();
  final List<List<String>> _chat = [
    ['Rey', 'Hello po!'],
    ['Jhen', 'Ganda ng vibes dito'],
    ['Marco', 'Kumusta kayo?'],
  ];
  String _giftEmoji = '';
  bool _showGift = false;
  int _token = 0;

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _send() {
    final t = _ctrl.text.trim();
    if (t.isEmpty) return;
    setState(() => _chat.add(['You', t]));
    _ctrl.clear();
  }

  Future<void> _gift() async {
    final g = await Navigator.of(context).push<Gift>(MaterialPageRoute(
        builder: (_) => GiftShopScreen(toName: widget.name)));
    if (g == null || !mounted) return;
    final tok = ++_token;
    setState(() {
      _chat.add(['You', 'sent ${g.emoji} ${g.name}']);
      _giftEmoji = g.emoji;
      _showGift = true;
    });
    Future.delayed(const Duration(milliseconds: 1800), () {
      if (mounted && tok == _token) setState(() => _showGift = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(children: [
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: widget.colors),
            ),
          ),
        ),
        Positioned.fill(
          child: IgnorePointer(
            child: Center(
              child: Icon(Icons.person_rounded,
                  size: 180, color: Colors.white.withValues(alpha: 0.15)),
            ),
          ),
        ),
        SafeArea(
          child: Column(children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(4, 6, 12, 6),
              child: Row(children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () => Navigator.of(context).pop(),
                ),
                Expanded(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(widget.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: Colors.white)),
                        Container(
                          margin: const EdgeInsets.only(top: 3),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                              color: const Color(0xFFFF4D6A),
                              borderRadius: BorderRadius.circular(8)),
                          child: const Text('LIVE',
                              style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.white)),
                        ),
                      ]),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.35),
                      borderRadius: BorderRadius.circular(14)),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    const Icon(Icons.person, size: 15, color: Colors.white),
                    const SizedBox(width: 4),
                    Text('${widget.viewers}',
                        style: const TextStyle(
                            fontSize: 13, color: Colors.white)),
                  ]),
                ),
              ]),
            ),
            const Expanded(child: SizedBox()),
            SizedBox(
              height: 190,
              child: ListView.builder(
                reverse: true,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: _chat.length,
                itemBuilder: (_, i) {
                  final c = _chat[_chat.length - 1 - i];
                  return Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 6),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 7),
                      decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.35),
                          borderRadius: BorderRadius.circular(16)),
                      child: Text.rich(TextSpan(children: [
                        TextSpan(
                            text: '${c[0]}  ',
                            style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFFFFC857))),
                        TextSpan(
                            text: c[1],
                            style: const TextStyle(
                                fontSize: 14, color: Colors.white)),
                      ])),
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 6, 12, 12),
              child: Row(children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.35),
                        borderRadius: BorderRadius.circular(28)),
                    child: TextField(
                      controller: _ctrl,
                      onSubmitted: (_) => _send(),
                      cursorColor: AppColors.pink,
                      style: const TextStyle(color: Colors.white),
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        hintText: 'Say something...',
                        hintStyle: TextStyle(color: Colors.white54),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: _send,
                  child: Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.black.withValues(alpha: 0.35)),
                    child: const Icon(Icons.send_rounded,
                        color: Colors.white, size: 21),
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: _gift,
                  child: Container(
                    width: 46,
                    height: 46,
                    decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(colors: [
                          Color(0xFFFF5CA8),
                          Color(0xFF7B2FF7)
                        ])),
                    child: const Icon(Icons.card_giftcard_rounded,
                        color: Colors.white, size: 22),
                  ),
                ),
              ]),
            ),
          ]),
        ),
        Positioned.fill(
          child: IgnorePointer(
            child: Center(
              child: AnimatedOpacity(
                opacity: _showGift ? 1 : 0,
                duration: const Duration(milliseconds: 300),
                child: AnimatedScale(
                  scale: _showGift ? 1.4 : 0.6,
                  duration: const Duration(milliseconds: 300),
                  child: Text(_giftEmoji,
                      style: const TextStyle(fontSize: 90)),
                ),
              ),
            ),
          ),
        ),
      ]),
    );
  }
}
