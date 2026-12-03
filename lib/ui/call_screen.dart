import 'package:flutter/material.dart';
import 'theme.dart';

class CallScreen extends StatelessWidget {
  const CallScreen({super.key});

  static const _green = Color(0xFF3DDC97);

  void _call(BuildContext context, String name, String type) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('Calling $name ($type)...')));
  }

  Widget _btn(VoidCallback onTap, IconData icon, String label, bool filled) =>
      Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: onTap,
          child: Ink(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              gradient: filled
                  ? const LinearGradient(
                      colors: [Color(0xFFFF5CA8), Color(0xFFE91E8C)])
                  : null,
              border:
                  filled ? null : Border.all(color: const Color(0xFF7B5CC4)),
            ),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              Icon(icon,
                  size: 16, color: filled ? Colors.white : AppColors.pink),
              const SizedBox(width: 4),
              Text(label,
                  style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: filled ? Colors.white : AppColors.pink)),
            ]),
          ),
        ),
      );

  Widget _contact(BuildContext context, String name) => Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.07),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(children: [
          Container(
            width: 46,
            height: 46,
            decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                    colors: [Color(0xFFFF5CA8), Color(0xFF7B2FF7)])),
            child: Center(
              child: Text(name[0],
                  style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: Colors.white)),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name,
                      style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: AppColors.text)),
                  const SizedBox(height: 4),
                  Row(children: [
                    Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                            color: _green, shape: BoxShape.circle)),
                    const SizedBox(width: 6),
                    const Text('Online',
                        style: TextStyle(fontSize: 13, color: _green)),
                  ]),
                ]),
          ),
          _btn(() => _call(context, name, 'voice'), Icons.call_rounded,
              'Voice', false),
          const SizedBox(width: 8),
          _btn(() => _call(context, name, 'video'), Icons.videocam_rounded,
              'Video', true),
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
          title: const Text('Make a Call',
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
                    size: 52, color: Colors.white),
                const SizedBox(height: 8),
                const Text('+10 XP',
                    style: TextStyle(
                        fontSize: 38,
                        fontWeight: FontWeight.w800,
                        color: Colors.white)),
                const SizedBox(height: 8),
                const Text('Earn 10 XP for every completed call',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 14, color: Colors.white)),
                const SizedBox(height: 14),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(14)),
                  child: const Text('Duration: 1+ min to earn XP',
                      style: TextStyle(fontSize: 12, color: Colors.white)),
                ),
              ]),
            ),
            const SizedBox(height: 22),
            const Text('Contacts • 2',
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.text)),
            const SizedBox(height: 12),
            _contact(context, 'Mia Chen'),
            _contact(context, 'Jake Lim'),
          ],
        ),
      ),
    );
  }
}
