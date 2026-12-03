import 'package:flutter/material.dart';
import 'wallet.dart';

class ChatMsg {
  final String text;
  final String time;
  final bool mine;
  ChatMsg(this.text, this.time, this.mine);
}

class ChatThread {
  final String name;
  final List<Color> colors;
  final bool online;
  int unread;
  final List<ChatMsg> messages;
  ChatThread({
    required this.name,
    required this.colors,
    required this.messages,
    this.online = true,
    this.unread = 0,
  });
  String get last => messages.isEmpty ? '' : messages.last.text;
  String get time => messages.isEmpty ? '' : messages.last.time;
}

String nowLabel() {
  final n = DateTime.now();
  final h = n.hour % 12 == 0 ? 12 : n.hour % 12;
  final m = n.minute.toString().padLeft(2, '0');
  return '$h:$m ${n.hour >= 12 ? 'PM' : 'AM'}';
}

class AppBg extends StatelessWidget {
  final Widget child;
  const AppBg({super.key, required this.child});

  Widget _heart(double s) =>
      Icon(Icons.favorite, size: s, color: const Color.fromRGBO(255, 77, 141, 0.07));

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF1B0A2E), Color(0xFF3A0B4A)],
        ),
      ),
      child: Stack(children: [
        Positioned(left: -30, top: 140, child: _heart(160)),
        Positioned(right: -40, top: 420, child: _heart(130)),
        Positioned(left: 50, bottom: 140, child: _heart(90)),
        child,
      ]),
    );
  }
}

class Avatar extends StatelessWidget {
  final String name;
  final List<Color> colors;
  final double size;
  const Avatar({super.key, required this.name, required this.colors, this.size = 56});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: colors,
        ),
      ),
      child: Text(
        name.isEmpty ? '?' : name[0].toUpperCase(),
        style: TextStyle(
            color: Colors.white, fontWeight: FontWeight.bold, fontSize: size * 0.42),
      ),
    );
  }
}

class ChatScreen extends StatefulWidget {
  final ChatThread thread;
  const ChatScreen({super.key, required this.thread});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final _ctrl = TextEditingController();
  final _scroll = ScrollController();
  final _replies = [
    'Talaga? 😄',
    'Sige, game ako!',
    'Hehe okay, kita tayo 💜',
    'Sige sige, update mo ko ha',
  ];
  int _r = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _toBottom(false));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void _toBottom([bool animate = true]) {
    if (!_scroll.hasClients) return;
    final max = _scroll.position.maxScrollExtent;
    if (animate) {
      _scroll.animateTo(max,
          duration: const Duration(milliseconds: 250), curve: Curves.easeOut);
    } else {
      _scroll.jumpTo(max);
    }
  }

  void _send() {
    final text = _ctrl.text.trim();
    if (text.isEmpty) return;
    setState(() => widget.thread.messages.add(ChatMsg(text, nowLabel(), true)));
    _ctrl.clear();
    WidgetsBinding.instance.addPostFrameCallback((_) => _toBottom());
    Future.delayed(const Duration(milliseconds: 1200), () {
      if (!mounted) return;
      setState(() => widget.thread.messages
          .add(ChatMsg(_replies[_r++ % _replies.length], nowLabel(), false)));
      WidgetsBinding.instance.addPostFrameCallback((_) => _toBottom());
    });
  }

  Future<void> _gift() async {
    final g = await Navigator.of(context).push<Gift>(MaterialPageRoute(
        builder: (_) => GiftShopScreen(
            toName: widget.thread.name, online: widget.thread.online)));
    if (g == null || !mounted) return;
    setState(() => widget.thread.messages
        .add(ChatMsg('🎁 Sent ${g.emoji} ${g.name}', nowLabel(), true)));
    WidgetsBinding.instance.addPostFrameCallback((_) => _toBottom());
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.thread;
    return Scaffold(
      body: AppBg(
        child: SafeArea(
          child: Column(children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 16, 8),
              child: Row(children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),
                Avatar(name: t.name, colors: t.colors, size: 48),
                const SizedBox(width: 12),
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(t.name,
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold)),
                  if (t.online)
                    Row(children: [
                      const Text('Online',
                          style: TextStyle(color: Color(0xFFC3B1E1), fontSize: 14)),
                      const SizedBox(width: 6),
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                            color: Color(0xFF3DDC84), shape: BoxShape.circle),
                      ),
                    ]),
                ]),
              ]),
            ),
            Expanded(
              child: ListView.builder(
                controller: _scroll,
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                itemCount: t.messages.length,
                itemBuilder: (_, i) => _Bubble(m: t.messages[i]),
              ),
            ),
            _inputBar(),
          ]),
        ),
      ),
    );
  }

  Widget _inputBar() => Container(
        margin: const EdgeInsets.fromLTRB(16, 8, 16, 16),
        padding: const EdgeInsets.fromLTRB(16, 6, 6, 6),
        decoration: BoxDecoration(
          color: const Color.fromRGBO(255, 255, 255, 0.06),
          borderRadius: BorderRadius.circular(32),
          border: Border.all(
              color: const Color.fromRGBO(195, 177, 225, 0.5), width: 1.5),
        ),
        child: Row(children: [
          const Icon(Icons.attach_file, color: Color(0xFFC3A6FF)),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: _ctrl,
              style: const TextStyle(color: Colors.white, fontSize: 16),
              onSubmitted: (_) => _send(),
              decoration: const InputDecoration(
                border: InputBorder.none,
                hintText: 'Magtype ng mensahe...',
                hintStyle: TextStyle(color: Color(0xFFB9A3E0)),
              ),
            ),
          ),
          GestureDetector(
            onTap: _gift,
            child: Container(
              width: 44,
              height: 44,
              decoration: const BoxDecoration(
                  shape: BoxShape.circle, color: Color(0x33FFC857)),
              child: const Icon(Icons.card_giftcard_rounded,
                  color: Color(0xFFFFC857), size: 22),
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: _send,
            child: Container(
              width: 48,
              height: 48,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                    colors: [Color(0xFFFF6B9D), Color(0xFF9B3DDB)]),
              ),
              child: const Icon(Icons.send_rounded, color: Colors.white, size: 22),
            ),
          ),
        ]),
      );
}

class _Bubble extends StatelessWidget {
  final ChatMsg m;
  const _Bubble({required this.m});

  @override
  Widget build(BuildContext context) {
    final maxW = MediaQuery.of(context).size.width * 0.75;
    return Align(
      alignment: m.mine ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(maxWidth: maxW),
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
        decoration: BoxDecoration(
          color: m.mine ? null : const Color(0xFFC3B1E1),
          gradient: m.mine
              ? const LinearGradient(colors: [Color(0xFFFF6B9D), Color(0xFF9B3DDB)])
              : null,
          borderRadius: BorderRadius.circular(22),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Text(m.text,
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: m.mine ? Colors.white : const Color(0xFF2A1240))),
            ),
            const SizedBox(height: 4),
            Text(m.time,
                style: TextStyle(
                    fontSize: 11,
                    color: m.mine ? Colors.white70 : const Color(0xFF6B5A85))),
          ],
        ),
      ),
    );
  }
}
