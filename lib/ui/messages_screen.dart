import 'package:flutter/material.dart';
import 'chat_screen.dart';

final List<ChatThread> mockThreads = [
  ChatThread(
    name: 'Edronel Team',
    colors: const [Color(0xFFFF5FA2), Color(0xFF7B3FF2)],
    unread: 1,
    messages: [ChatMsg('Welcome to Edronel! 💜', 'Now', false)],
  ),
  ChatThread(
    name: 'Maria',
    colors: const [Color(0xFFFFB02E), Color(0xFFFF5FA2)],
    unread: 1,
    messages: [
      ChatMsg('Hi! Kumusta ka?', '9:40 PM', false),
      ChatMsg('Okay lang ako! Ikaw kamusta?', '9:41 PM', true),
      ChatMsg('Mabuti naman! May free ka ba mamaya?', '9:41 PM', false),
      ChatMsg('Meron ako around 7pm, pwede magkape tayo?', '9:42 PM', true),
    ],
  ),
  ChatThread(
    name: 'Jenny',
    colors: const [Color(0xFF7B3FF2), Color(0xFF2EC4FF)],
    unread: 1,
    messages: [ChatMsg('Online ka pa ba?', 'Yesterday', false)],
  ),
];

class MessagesScreen extends StatefulWidget {
  const MessagesScreen({super.key});

  @override
  State<MessagesScreen> createState() => _MessagesScreenState();
}

class _MessagesScreenState extends State<MessagesScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBg(
        child: SafeArea(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 16, 8),
              child: Row(children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),
                const SizedBox(width: 8),
                const Text('Messages',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold)),
              ]),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                itemCount: mockThreads.length,
                itemBuilder: (_, i) => _tile(mockThreads[i]),
              ),
            ),
          ]),
        ),
      ),
    );
  }

  Widget _tile(ChatThread t) => GestureDetector(
        onTap: () async {
          setState(() => t.unread = 0);
          await Navigator.push(
              context, MaterialPageRoute(builder: (_) => ChatScreen(thread: t)));
          if (mounted) setState(() {});
        },
        child: Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color.fromRGBO(255, 255, 255, 0.10),
            borderRadius: BorderRadius.circular(28),
          ),
          child: Row(children: [
            Avatar(name: t.name, colors: t.colors, size: 72),
            const SizedBox(width: 16),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(t.name,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                Text(t.last,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Color(0xFFC3A6FF), fontSize: 17)),
              ]),
            ),
            const SizedBox(width: 8),
            Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
              Text(t.time,
                  style: const TextStyle(color: Color(0xFFC3A6FF), fontSize: 15)),
              const SizedBox(height: 10),
              if (t.unread > 0)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFF4D6D),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text('${t.unread}',
                      style: const TextStyle(
                          color: Colors.white, fontWeight: FontWeight.bold)),
                ),
            ]),
          ]),
        ),
      );
}
