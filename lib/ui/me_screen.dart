import 'tasks_screen.dart';
import 'profile_screen.dart';
import 'settings_screen.dart';
import 'package:flutter/material.dart';
import 'theme.dart';
import 'greeting_screen.dart';
import 'invitation_screen.dart';
import 'level_screen.dart';
import 'messages_screen.dart';
import 'edit_profile_screens.dart';
import 'wallet.dart';

class MeScreen extends StatelessWidget {
  const MeScreen({super.key});

  void _go(BuildContext c, Widget p) =>
      Navigator.of(c).push(MaterialPageRoute(builder: (_) => p));

  Widget _pill(String t, VoidCallback onTap) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(18),
            onTap: onTap,
            child: Ink(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(18)),
              child: Text(t,
                  style:
                      const TextStyle(fontSize: 14, color: AppColors.text)),
            ),
          ),
        ),
      );

  Widget _stat(String label) => Expanded(
        child: Column(children: [
          const Text('0',
              style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: AppColors.text)),
          const SizedBox(height: 2),
          Text(label,
              style: const TextStyle(fontSize: 14, color: AppColors.muted)),
        ]),
      );

  Widget _wallet(String title, ValueNotifier<int> n, Color bg, Color fg,
          IconData icon, VoidCallback onTap) =>
      Expanded(
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: onTap,
            child: Ink(
              height: 100,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                  color: bg, borderRadius: BorderRadius.circular(20)),
              child: Row(children: [
                Expanded(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(title,
                            style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: fg)),
                        const SizedBox(height: 6),
                        ValueListenableBuilder<int>(
                          valueListenable: n,
                          builder: (context, v, _) => Text(fmtNum(v),
                              style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.text)),
                        ),
                      ]),
                ),
                Icon(icon, size: 30, color: fg),
              ]),
            ),
          ),
        ),
      );

  Widget _row(BuildContext context, IconData icon, String title,
          {String? trailing, bool dot = false, int? badge}) =>
      InkWell(
        onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => title == 'Messages' ? const MessagesScreen() : title == 'My Level' ? const LevelScreen() : title == 'My Invitation' ? const InvitationScreen() : title == 'My Greeting Words' ? const GreetingScreen() : title == 'My Tasks' ? const TasksScreen() : title == 'My Profile' ? const ProfileScreen() : title == 'Settings' ? const SettingsScreen() : _SimplePage(title))),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Row(children: [
            Icon(icon, color: AppColors.pink, size: 26),
            const SizedBox(width: 18),
            Expanded(
                child: Text(title,
                    style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                        color: AppColors.text))),
            if (trailing != null)
              Text(trailing,
                  style:
                      const TextStyle(fontSize: 14, color: AppColors.muted)),
            if (dot)
              Container(
                  margin: const EdgeInsets.only(left: 8),
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                      color: Color(0xFFFF4D6A), shape: BoxShape.circle)),
            if (badge != null)
              Container(
                  margin: const EdgeInsets.only(left: 8),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                  decoration: BoxDecoration(
                      color: const Color(0xFFFF4D6A),
                      borderRadius: BorderRadius.circular(10)),
                  child: Text('$badge',
                      style: const TextStyle(
                          fontSize: 12, color: Colors.white))),
            const SizedBox(width: 6),
            const Icon(Icons.chevron_right_rounded, color: AppColors.muted),
          ]),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 120),
        child: Column(children: [
          const SizedBox(height: 24),
          Container(
            width: 104,
            height: 104,
            decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                    colors: [Color(0xFFFF5CA8), Color(0xFF7B2FF7)])),
            child: const Icon(Icons.person_rounded,
                size: 60, color: Colors.white),
          ),
          const SizedBox(height: 14),
          ValueListenableBuilder<String>(
            valueListenable: ProfileState.username,
            builder: (context, name, _) => Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () => _go(context, const EditUsernameScreen()),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  child: Text(name,
                      style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          color: AppColors.text)),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
              alignment: WrapAlignment.center,
              runSpacing: 8,
              children: [
                ValueListenableBuilder<String>(
                  valueListenable: ProfileState.location,
                  builder: (context, loc, _) => _pill(loc,
                      () => _go(context, const EditLocationScreen())),
                ),
                ValueListenableBuilder<List<String>>(
                  valueListenable: ProfileState.languages,
                  builder: (context, langs, _) => _pill(langs.join(' · '),
                      () => _go(context, const EditLanguagesScreen())),
                ),
              ]),
          const SizedBox(height: 18),
          Row(children: [
            _stat('Friends'),
            _stat('Following'),
            _stat('Followers'),
          ]),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(children: [
              _wallet('My Diamonds', Wallet.diamonds, const Color(0x33B620E0),
                  const Color(0xFFD9A6FF), Icons.diamond_outlined,
                  () => _go(context, const BuyDiamondsScreen())),
              const SizedBox(width: 12),
              _wallet('My Beans', Wallet.beans, const Color(0x33FFB020),
                  const Color(0xFFFFC857), Icons.circle_outlined,
                  () => _go(context, const ConvertScreen())),
            ]),
          ),
          const SizedBox(height: 10),
          _row(context, Icons.chat_bubble_rounded, 'Messages', badge: 3),
          _row(context, Icons.workspace_premium_rounded, 'My Level', trailing: 'Lv0'),
          _row(context, Icons.card_giftcard_rounded, 'My Invitation',
              trailing: 'Get Rewards', dot: true),
          _row(context, Icons.waving_hand_rounded, 'My Greeting Words', dot: true),
          _row(context, Icons.task_alt_rounded, 'My Tasks', trailing: '100'),
          _row(context, Icons.account_circle_rounded, 'My Profile', dot: true),
          _row(context, Icons.settings_rounded, 'Settings'),
        ]),
      ),
    );
  }
}

class _SimplePage extends StatelessWidget {
  final String title;
  const _SimplePage(this.title);
  @override
  Widget build(BuildContext context) {
    return AppBackdrop(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: Text(title),
        ),
        body: Center(
          child: Text(title,
              style: const TextStyle(fontSize: 22, color: AppColors.text)),
        ),
      ),
    );
  }
}
