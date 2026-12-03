import 'package:flutter/material.dart';
import 'theme.dart';
import 'call_screen.dart';
import 'messages_screen.dart';
import 'tasks_screen.dart';
import 'invitation_screen.dart';

class LevelScreen extends StatelessWidget {
  const LevelScreen({super.key});

  Widget _way(BuildContext context, IconData icon, String title, String sub,
          String xp, Widget page) =>
      Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: () => Navigator.of(context)
                .push(MaterialPageRoute(builder: (_) => page)),
            child: Ink(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.07),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(children: [
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                      color: AppColors.hot.withValues(alpha: 0.2),
                      shape: BoxShape.circle),
                  child: Icon(icon, color: AppColors.pink),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(title,
                            style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: AppColors.text)),
                        const SizedBox(height: 3),
                        Text(sub,
                            style: const TextStyle(
                                fontSize: 13, color: AppColors.muted)),
                      ]),
                ),
                Text(xp,
                    style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFFFFC857))),
              ]),
            ),
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return AppBackdrop(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: const Text('My Level',
              style: TextStyle(
                  fontWeight: FontWeight.w700, color: AppColors.text)),
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: [
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(26),
                gradient: const LinearGradient(
                    colors: [Color(0xFFFF5CA8), Color(0xFF7B2FF7)]),
              ),
              child: Column(children: [
                const Icon(Icons.workspace_premium_rounded,
                    size: 56, color: Colors.white),
                const SizedBox(height: 8),
                const Text('Lv0',
                    style: TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.w800,
                        color: Colors.white)),
                const SizedBox(height: 14),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: 0.0,
                    minHeight: 10,
                    backgroundColor: Colors.white.withValues(alpha: 0.25),
                    valueColor: const AlwaysStoppedAnimation(Colors.white),
                  ),
                ),
                const SizedBox(height: 8),
                const Text('0 / 100 XP to Lv1',
                    style: TextStyle(fontSize: 13, color: Colors.white)),
              ]),
            ),
            const SizedBox(height: 22),
            const Text('How to level up',
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.text)),
            const SizedBox(height: 12),
            _way(context, Icons.chat_bubble_rounded, 'Send messages',
                'Chat with new friends', '+5 XP', const MessagesScreen()),
            _way(context, Icons.call_rounded, 'Make a call',
                'Voice or video call', '+10 XP', const CallScreen()),
            _way(context, Icons.task_alt_rounded, 'Finish tasks',
                'Complete your daily tasks', '+20 XP', const TasksScreen()),
            _way(context, Icons.card_giftcard_rounded, 'Invite friends',
                'Share your invitation', '+50 XP', const InvitationScreen()),
          ],
        ),
      ),
    );
  }
}
