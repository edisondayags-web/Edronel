import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'theme.dart';

class InvitationScreen extends StatelessWidget {
  const InvitationScreen({super.key});

  static const _code = 'EDR-5821';

  Widget _stat(String value, String label, Color color) => Expanded(
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 18),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.07),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(children: [
            Text(value,
                style: TextStyle(
                    fontSize: 26, fontWeight: FontWeight.w800, color: color)),
            const SizedBox(height: 4),
            Text(label,
                style:
                    const TextStyle(fontSize: 13, color: AppColors.muted)),
          ]),
        ),
      );

  Widget _step(int n, String title, String sub) => Padding(
        padding: const EdgeInsets.only(bottom: 14),
        child: Row(children: [
          Container(
            width: 36,
            height: 36,
            decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                    colors: [Color(0xFFFF5CA8), Color(0xFF7B2FF7)])),
            child: Center(
              child: Text('$n',
                  style: const TextStyle(
                      fontWeight: FontWeight.w700, color: Colors.white)),
            ),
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
                  const SizedBox(height: 2),
                  Text(sub,
                      style: const TextStyle(
                          fontSize: 13, color: AppColors.muted)),
                ]),
          ),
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
          title: const Text('My Invitation',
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
                const Icon(Icons.card_giftcard_rounded,
                    size: 52, color: Colors.white),
                const SizedBox(height: 8),
                const Text('Invite friends, get rewards',
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Colors.white)),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 18, vertical: 12),
                  decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.25),
                      borderRadius: BorderRadius.circular(16)),
                  child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(_code,
                            style: TextStyle(
                                fontSize: 24,
                                letterSpacing: 2,
                                fontWeight: FontWeight.w800,
                                color: Colors.white)),
                        GestureDetector(
                          onTap: () {
                            Clipboard.setData(const ClipboardData(text: _code));
                            ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content: Text('Code copied!')));
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 8),
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(14)),
                            child: const Text('Copy',
                                style: TextStyle(
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF7B2FF7))),
                          ),
                        ),
                      ]),
                ),
              ]),
            ),
            const SizedBox(height: 16),
            Row(children: [
              _stat('0', 'Invited', AppColors.pink),
              const SizedBox(width: 12),
              _stat('0', 'Beans earned', const Color(0xFFFFC857)),
            ]),
            const SizedBox(height: 22),
            const Text('How it works',
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.text)),
            const SizedBox(height: 14),
            _step(1, 'Share your code', 'Send it to your friends'),
            _step(2, 'Friend signs up', 'They enter your code'),
            _step(3, 'Get rewards', 'You both get free beans'),
          ],
        ),
      ),
    );
  }
}
