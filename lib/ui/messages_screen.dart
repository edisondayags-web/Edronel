import 'package:flutter/material.dart';
import 'theme.dart';

class _Chat {
  final String name, last, time;
  final int unread;
  final List<Color> colors;
  const _Chat(this.name, this.last, this.time, this.unread, this.colors);
}

class MessagesScreen extends StatelessWidget {
  const MessagesScreen({super.key});

  static const _chats = [
    _Chat('Edronel Team', 'Welcome to Edronel! 💜', 'Now', 1,
        [Color(0xFFFF5CA8), Color(0xFF7B2FF7)]),
    _Chat('Maria', 'Hi! Kumusta ka?', '9:40 PM', 1,
        [Color(0xFFFFB020), Color(0xFFFF5CA8)]),
    _Chat('Jenny', 'Online ka pa ba?', 'Yesterday', 1,
        [Color(0xFF7B2FF7), Color(0xFF29B6F6)]),
  ];

  Widget _tile(_Chat c) => Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.07),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(children: [
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(colors: c.colors)),
            child: Center(
              child: Text(c.name[0],
                  style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: Colors.white)),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(c.name,
                      style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                          color: AppColors.text)),
                  const SizedBox(height: 4),
                  Text(c.last,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          fontSize: 14, color: AppColors.muted)),
                ]),
          ),
          const SizedBox(width: 8),
          Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Text(c.time,
                style:
                    const TextStyle(fontSize: 12, color: AppColors.muted)),
            const SizedBox(height: 8),
            if (c.unread > 0)
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                    color: const Color(0xFFFF4D6A),
                    borderRadius: BorderRadius.circular(10)),
                child: Text('${c.unread}',
                    style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Colors.white)),
              ),
          ]),
        ]),
      );

  @override
  Widget build(BuildContext context) {
    return AppBackdrop(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: const Text('Messages',
              style: TextStyle(
                  fontWeight: FontWeight.w700, color: AppColors.text)),
        ),
        body: ListView.separated(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          itemCount: _chats.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (_, i) => _tile(_chats[i]),
        ),
      ),
    );
  }
}
