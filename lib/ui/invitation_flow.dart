import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'theme.dart';
import 'wallet.dart';

const _grad = LinearGradient(colors: [Color(0xFFFF5CA8), Color(0xFF7B2FF7)]);
const _green = Color(0xFF3DDC97);
const _gold = Color(0xFFFFC857);
const _red = Color(0xFFFF4D6A);

class InvitedFriend {
  final String name, joined;
  bool claimed;
  InvitedFriend(this.name, this.joined, this.claimed);
}

class InviteState {
  static const String code = 'EDR-5821';
  static const String link = 'app.link/EDR-5821';
  static const int reward = 50;
  static const String message =
      'Hey! Join me on the app and we both can earn rewards. Use my invite code: $code to sign up and you\'ll get free beans when you join. → $link';

  static final ValueNotifier<List<InvitedFriend>> friends =
      ValueNotifier<List<InvitedFriend>>([
    InvitedFriend('Mariel K.', 'Joined just now', true),
    InvitedFriend('Daryl L.', 'Joined 2h ago', true),
    InvitedFriend('Rico S.', 'Joined yesterday', false),
  ]);
  static final ValueNotifier<int> beansEarned = ValueNotifier<int>(100);
  static final ValueNotifier<bool> codeUsed = ValueNotifier<bool>(false);

  static void claim(InvitedFriend f) {
    if (f.claimed) return;
    f.claimed = true;
    Wallet.beans.value += reward;
    beansEarned.value += reward;
    friends.value = List<InvitedFriend>.of(friends.value);
  }

  static void useCode() {
    if (codeUsed.value) return;
    codeUsed.value = true;
    Wallet.beans.value += reward;
    beansEarned.value += reward;
  }
}

void _snack(BuildContext c, String msg) {
  final m = ScaffoldMessenger.of(c);
  m.hideCurrentSnackBar();
  m.showSnackBar(SnackBar(content: Text(msg)));
}

void _copy(BuildContext c, String text, String msg) {
  Clipboard.setData(ClipboardData(text: text));
  _snack(c, msg);
}

AppBar _bar(String title) => AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      title: Text(title,
          style: const TextStyle(
              fontWeight: FontWeight.w700, color: AppColors.text)),
    );

Widget _gradBtn(IconData icon, String label, VoidCallback? onTap) => Opacity(
      opacity: onTap == null ? 0.4 : 1,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(28),
          onTap: onTap,
          child: Ink(
            height: 52,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(28), gradient: _grad),
            child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              Icon(icon, color: Colors.white, size: 20),
              const SizedBox(width: 8),
              Text(label,
                  style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Colors.white)),
            ]),
          ),
        ),
      ),
    );

Widget _outlineBtn(IconData icon, String label, VoidCallback onTap) => Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(28),
        onTap: onTap,
        child: Ink(
          height: 50,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(28),
              border: Border.all(color: const Color(0xFF9B4DDB), width: 1.5)),
          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(icon, color: AppColors.text, size: 19),
            const SizedBox(width: 8),
            Text(label,
                style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppColors.text)),
          ]),
        ),
      ),
    );

// ======================= SHARE YOUR CODE =======================

class ShareCodeScreen extends StatelessWidget {
  const ShareCodeScreen({super.key});

  Widget _tile(IconData icon, Color color, String label, VoidCallback onTap) =>
      Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: onTap,
          child: Ink(
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.07),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: const Color(0x558B5CC4)),
            ),
            child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(icon, size: 34, color: color),
                  const SizedBox(height: 8),
                  Text(label,
                      style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppColors.text)),
                ]),
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return AppBackdrop(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: _bar('Share Your Code'),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24), gradient: _grad),
              child: Column(children: [
                const Icon(Icons.share_rounded, color: Colors.white, size: 26),
                const SizedBox(height: 6),
                const Text('Your Invite Code',
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.white)),
                const SizedBox(height: 12),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.25),
                      borderRadius: BorderRadius.circular(16)),
                  child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(InviteState.code,
                            style: TextStyle(
                                fontSize: 24,
                                letterSpacing: 2,
                                fontWeight: FontWeight.w800,
                                color: Colors.white)),
                        GestureDetector(
                          onTap: () => _copy(
                              context, InviteState.code, 'Code copied!'),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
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
            const SizedBox(height: 22),
            const Text('Share to',
                style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: AppColors.text)),
            const SizedBox(height: 12),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.5,
              children: [
                _tile(
                    Icons.messenger_rounded,
                    const Color(0xFF4C8DFF),
                    'Messenger',
                    () => _copy(context, InviteState.message,
                        'Message copied. I-paste mo sa Messenger')),
                _tile(
                    Icons.chat_rounded,
                    const Color(0xFF3DDC84),
                    'WhatsApp',
                    () => _copy(context, InviteState.message,
                        'Message copied. I-paste mo sa WhatsApp')),
                _tile(
                    Icons.sms_rounded,
                    const Color(0xFF5BC0FF),
                    'SMS',
                    () => _copy(context, InviteState.message,
                        'Message copied. I-paste mo sa SMS')),
                _tile(
                    Icons.link_rounded,
                    Colors.white,
                    'Copy Link',
                    () => _copy(
                        context, InviteState.link, 'Link copied!')),
              ],
            ),
            const SizedBox(height: 22),
            const Text('Message preview',
                style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: AppColors.text)),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.07),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: const Color(0x558B5CC4)),
              ),
              child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(InviteState.message,
                        style: TextStyle(
                            fontSize: 14,
                            height: 1.4,
                            fontWeight: FontWeight.w600,
                            color: AppColors.text)),
                    SizedBox(height: 10),
                    Text(
                        'This message will be shared with your chosen app. Your code is included automatically.',
                        style:
                            TextStyle(fontSize: 11, color: AppColors.muted)),
                  ]),
            ),
          ],
        ),
      ),
    );
  }
}

// ======================= FRIEND SIGNS UP =======================

class EnterCodeScreen extends StatefulWidget {
  const EnterCodeScreen({super.key});
  @override
  State<EnterCodeScreen> createState() => _EnterCodeScreenState();
}

class _EnterCodeScreenState extends State<EnterCodeScreen> {
  final _ctrl = TextEditingController();

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  String get _t => _ctrl.text.trim().toUpperCase();

  // 0 empty, 1 invalid, 2 own code, 3 ok
  int get _status {
    final t = _t;
    if (t.isEmpty) return 0;
    if (!RegExp(r'^EDR-\d{4}$').hasMatch(t)) return 1;
    if (t == InviteState.code) return 2;
    return 3;
  }

  void _continue() {
    final m = ScaffoldMessenger.of(context);
    InviteState.useCode();
    Navigator.of(context).pop();
    m.hideCurrentSnackBar();
    m.showSnackBar(
        const SnackBar(content: Text('Code accepted! +50 Beans')));
  }

  OutlineInputBorder _border(Color c, [double w = 1.2]) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: c, width: w));

  @override
  Widget build(BuildContext context) {
    return AppBackdrop(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: _bar('Friend Signs Up'),
        body: ValueListenableBuilder<bool>(
          valueListenable: InviteState.codeUsed,
          builder: (context, used, _) {
            final s = _status;
            Widget box;
            if (used) {
              box = const Text(
                  'Nagamit mo na ang invite code. Isang beses lang pwede.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 13, color: Colors.white));
            } else if (s == 3) {
              box = Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    color: const Color(0xFFA8E6B0)),
                child: const Column(children: [
                  Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    Icon(Icons.check_circle_rounded,
                        size: 18, color: Color(0xFF0B5D2A)),
                    SizedBox(width: 6),
                    Text('Code Accepted',
                        style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF0B5D2A))),
                  ]),
                  SizedBox(height: 2),
                  Text("Your friend can now sign up.\nYou'll both receive 50 beans!",
                      textAlign: TextAlign.center,
                      style:
                          TextStyle(fontSize: 12.5, color: Color(0xFF0B5D2A))),
                ]),
              );
            } else if (s == 1) {
              box = const Text('Mali ang code. Dapat ganito: EDR-1234',
                  style: TextStyle(fontSize: 13, color: Colors.white));
            } else if (s == 2) {
              box = const Text('Hindi pwede ang sarili mong code',
                  style: TextStyle(fontSize: 13, color: Colors.white));
            } else {
              box = const SizedBox(height: 18);
            }

            return SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              child: Column(children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(26),
                      gradient: _grad),
                  child: Column(children: [
                    const Icon(Icons.phone_android_rounded,
                        size: 64, color: Colors.white),
                    const SizedBox(height: 8),
                    const Text('Enter Invitation Code',
                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: Colors.white)),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _ctrl,
                      enabled: !used,
                      maxLength: 8,
                      textCapitalization: TextCapitalization.characters,
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(
                            RegExp(r'[A-Za-z0-9-]')),
                      ],
                      onChanged: (_) => setState(() {}),
                      cursorColor: Colors.white,
                      style: const TextStyle(
                          fontSize: 20,
                          letterSpacing: 1.5,
                          fontWeight: FontWeight.w700,
                          color: Colors.white),
                      decoration: InputDecoration(
                        counterText: '',
                        labelText: 'Invite code',
                        labelStyle: const TextStyle(color: Colors.white70),
                        floatingLabelStyle:
                            const TextStyle(color: Colors.white),
                        hintText: 'EDR-1234',
                        hintStyle: const TextStyle(color: Colors.white38),
                        filled: true,
                        fillColor: Colors.black.withValues(alpha: 0.25),
                        suffixIcon: s == 3 && !used
                            ? const Icon(Icons.check_circle_rounded,
                                color: _green)
                            : null,
                        border: _border(Colors.white30),
                        enabledBorder: _border(Colors.white30),
                        disabledBorder: _border(Colors.white12),
                        focusedBorder: _border(Colors.white, 2),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Opacity(
                      opacity: (s == 3 && !used) ? 1 : 0.5,
                      child: Material(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(16),
                          onTap: (s == 3 && !used) ? _continue : null,
                          child: const SizedBox(
                            height: 50,
                            width: double.infinity,
                            child: Center(
                              child: Text('Continue',
                                  style: TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFF7B2FF7))),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    box,
                  ]),
                ),
                const SizedBox(height: 18),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      gradient: _grad),
                  child: const Text('Step 2 of 3 • Friend signs up',
                      style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Colors.white)),
                ),
              ]),
            );
          },
        ),
      ),
    );
  }
}

// ======================= INVITE FRIENDS / GET REWARDS =======================

class RewardsScreen extends StatelessWidget {
  const RewardsScreen({super.key});

  String _initials(String n) {
    final parts = n.split(' ').where((p) => p.isNotEmpty).toList();
    if (parts.isEmpty) return '?';
    if (parts.length == 1) return parts[0][0].toUpperCase();
    return (parts[0][0] + parts[1][0]).toUpperCase();
  }

  Widget _friend(BuildContext context, InvitedFriend f) => Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.07),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(children: [
          Container(
            width: 46,
            height: 46,
            decoration: const BoxDecoration(
                shape: BoxShape.circle, color: Color(0x667B2FF7)),
            child: Center(
              child: Text(_initials(f.name),
                  style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.pink)),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(f.name,
                      style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: AppColors.text)),
                  const SizedBox(height: 2),
                  Text(
                      f.claimed
                          ? '${f.joined} • +50 Beans earned'
                          : '${f.joined} • Pending',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          fontSize: 12, color: AppColors.muted)),
                ]),
          ),
          const SizedBox(width: 8),
          if (f.claimed)
            const Row(mainAxisSize: MainAxisSize.min, children: [
              Icon(Icons.check_circle_rounded, size: 16, color: _green),
              SizedBox(width: 4),
              Text('Claimed',
                  style: TextStyle(fontSize: 12, color: _green)),
            ])
          else
            GestureDetector(
              onTap: () {
                InviteState.claim(f);
                _snack(context, '+50 Beans claimed!');
              },
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14), color: _gold),
                child: const Text('Claim +50',
                    style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF3A0B4A))),
              ),
            ),
        ]),
      );

  @override
  Widget build(BuildContext context) {
    return AppBackdrop(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: _bar('Invite Friends · Get Rewards'),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24), gradient: _grad),
              child: Column(children: [
                const Icon(Icons.group_add_rounded,
                    size: 44, color: Colors.white),
                const SizedBox(height: 8),
                const Text('+50 Beans for each friend',
                    style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w800,
                        color: Colors.white)),
                const SizedBox(height: 4),
                const Text(
                    'Invite your friends and earn 50 Beans when they join',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 12.5, color: Colors.white)),
                const SizedBox(height: 14),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text('Your Invite Code',
                      style: TextStyle(fontSize: 12, color: Colors.white)),
                ),
                const SizedBox(height: 6),
                GestureDetector(
                  onTap: () =>
                      _copy(context, InviteState.code, 'Code copied!'),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 12),
                    decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.25),
                        borderRadius: BorderRadius.circular(14)),
                    child: const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(InviteState.code,
                              style: TextStyle(
                                  fontSize: 18,
                                  letterSpacing: 1.5,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.white)),
                          Icon(Icons.copy_rounded,
                              color: Colors.white, size: 20),
                        ]),
                  ),
                ),
              ]),
            ),
            const SizedBox(height: 16),
            _gradBtn(
                Icons.share_rounded,
                'Share Invite Link',
                () => Navigator.of(context).push(MaterialPageRoute(
                    builder: (_) => const ShareCodeScreen()))),
            const SizedBox(height: 10),
            _outlineBtn(Icons.copy_rounded, 'Copy Code',
                () => _copy(context, InviteState.code, 'Code copied!')),
            const SizedBox(height: 22),
            ValueListenableBuilder<List<InvitedFriend>>(
              valueListenable: InviteState.friends,
              builder: (context, list, _) => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Invited Friends (${list.length})',
                        style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                            color: AppColors.text)),
                    const SizedBox(height: 12),
                    if (list.isEmpty)
                      const Padding(
                        padding: EdgeInsets.only(top: 20),
                        child: Center(
                          child: Text('Wala pang naimbitahan',
                              style: TextStyle(color: AppColors.muted)),
                        ),
                      ),
                    for (final f in list) _friend(context, f),
                  ]),
            ),
          ],
        ),
      ),
    );
  }
}
