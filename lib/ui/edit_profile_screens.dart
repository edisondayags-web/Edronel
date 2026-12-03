import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'theme.dart';

class ProfileState {
  static final ValueNotifier<String> username = ValueNotifier('EdronelUser');
  static final ValueNotifier<String> location = ValueNotifier('Philippines');
  static final ValueNotifier<List<String>> languages =
      ValueNotifier<List<String>>(['Filipino', 'English']);
  static DateTime? usernameChangedAt;
}

const _grad =
    LinearGradient(colors: [Color(0xFFFF5CA8), Color(0xFF7B2FF7)]);
const _green = Color(0xFF3DDC97);
const _red = Color(0xFFFF4D6A);

AppBar _bar(String title) => AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      title: Text(title,
          style: const TextStyle(
              fontWeight: FontWeight.w700, color: AppColors.text)),
    );

Widget _radio(bool on) => on
    ? Container(
        width: 26,
        height: 26,
        decoration:
            const BoxDecoration(shape: BoxShape.circle, gradient: _grad),
        child: const Icon(Icons.check_rounded, size: 17, color: Colors.white),
      )
    : Container(
        width: 26,
        height: 26,
        decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
                color: AppColors.muted.withValues(alpha: 0.6), width: 1.5)),
      );

Widget _checkbox(bool on) => on
    ? Container(
        width: 26,
        height: 26,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8), gradient: _grad),
        child: const Icon(Icons.check_rounded, size: 17, color: Colors.white),
      )
    : Container(
        width: 26,
        height: 26,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
                color: AppColors.muted.withValues(alpha: 0.6), width: 1.5)),
      );

class _SaveButton extends StatelessWidget {
  final bool enabled;
  final VoidCallback onTap;
  const _SaveButton({required this.enabled, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: enabled ? 1 : 0.4,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(30),
          onTap: enabled ? onTap : null,
          child: Ink(
            height: 52,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30), gradient: _grad),
            child: const Center(
              child: Text('Save',
                  style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: Colors.white)),
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------- EDIT USERNAME ----------------

class EditUsernameScreen extends StatefulWidget {
  const EditUsernameScreen({super.key});
  @override
  State<EditUsernameScreen> createState() => _EditUsernameScreenState();
}

class _EditUsernameScreenState extends State<EditUsernameScreen> {
  final _ctrl = TextEditingController(text: ProfileState.username.value);

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  int get _daysLeft {
    final at = ProfileState.usernameChangedAt;
    if (at == null) return 0;
    final left = 30 - DateTime.now().difference(at).inDays;
    return left > 0 ? left : 0;
  }

  // 0 = same, 1 = invalid, 2 = taken, 3 = available
  int get _status {
    final t = _ctrl.text.trim();
    if (t == ProfileState.username.value) return 0;
    if (!RegExp(r'^[A-Za-z0-9_]{3,20}$').hasMatch(t)) return 1;
    const taken = ['admin', 'edronel', 'support', 'edronelofficial'];
    if (taken.contains(t.toLowerCase())) return 2;
    return 3;
  }

  void _save() {
    final messenger = ScaffoldMessenger.of(context);
    ProfileState.username.value = _ctrl.text.trim();
    ProfileState.usernameChangedAt = DateTime.now();
    Navigator.of(context).pop();
    messenger.showSnackBar(
        const SnackBar(content: Text('Username updated!')));
  }

  OutlineInputBorder _border(Color c, [double w = 1.2]) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(18),
      borderSide: BorderSide(color: c, width: w));

  @override
  Widget build(BuildContext context) {
    final s = _status;
    final locked = _daysLeft > 0;

    Widget status;
    if (locked) {
      status = Text('You can change again in $_daysLeft days',
          style: const TextStyle(fontSize: 13, color: AppColors.muted));
    } else if (s == 3) {
      status = const Row(mainAxisAlignment: MainAxisAlignment.center, children: [
        Icon(Icons.check_circle_rounded, size: 18, color: _green),
        SizedBox(width: 6),
        Text('Available',
            style: TextStyle(
                fontSize: 14, fontWeight: FontWeight.w600, color: _green)),
      ]);
    } else if (s == 2) {
      status = const Row(mainAxisAlignment: MainAxisAlignment.center, children: [
        Icon(Icons.cancel_rounded, size: 18, color: _red),
        SizedBox(width: 6),
        Text('Not available',
            style: TextStyle(
                fontSize: 14, fontWeight: FontWeight.w600, color: _red)),
      ]);
    } else if (s == 1) {
      status = const Text('3-20 letters, numbers or _ only',
          style: TextStyle(fontSize: 13, color: _red));
    } else {
      status = const SizedBox(height: 20);
    }

    return AppBackdrop(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: _bar('Edit Username'),
        body: SafeArea(
          top: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
            child: Column(children: [
              Container(
                width: 130,
                height: 130,
                decoration: const BoxDecoration(
                    shape: BoxShape.circle, gradient: _grad),
                child: const Icon(Icons.person_rounded,
                    size: 76, color: Colors.white),
              ),
              const SizedBox(height: 36),
              TextField(
                controller: _ctrl,
                enabled: !locked,
                maxLength: 20,
                onChanged: (_) => setState(() {}),
                cursorColor: AppColors.pink,
                style: const TextStyle(fontSize: 17, color: AppColors.text),
                decoration: InputDecoration(
                  counterText: '',
                  filled: true,
                  fillColor: Colors.white.withValues(alpha: 0.06),
                  contentPadding: const EdgeInsets.symmetric(
                      horizontal: 18, vertical: 16),
                  suffixIcon: const Icon(Icons.edit_rounded,
                      color: AppColors.pink, size: 20),
                  border: _border(const Color(0xFF9B4DDB)),
                  enabledBorder: _border(const Color(0xFF9B4DDB)),
                  disabledBorder:
                      _border(const Color(0xFF9B4DDB).withValues(alpha: 0.4)),
                  focusedBorder: _border(AppColors.pink, 2),
                ),
              ),
              const SizedBox(height: 14),
              status,
              const SizedBox(height: 12),
              const Text('You can change your username once every 30 days.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12.5, color: AppColors.muted)),
              const SizedBox(height: 32),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 36),
                child: _SaveButton(enabled: s == 3 && !locked, onTap: _save),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}

// ---------------- EDIT LOCATION ----------------

class EditLocationScreen extends StatefulWidget {
  const EditLocationScreen({super.key});
  @override
  State<EditLocationScreen> createState() => _EditLocationScreenState();
}

class _EditLocationScreenState extends State<EditLocationScreen> {
  static const _places = [
    'Philippines',
    'Manila',
    'Cebu',
    'Davao',
    'Cagayan de Oro',
    'Bukidnon',
  ];
  String _selected = ProfileState.location.value;
  String _query = '';

  void _save() {
    final messenger = ScaffoldMessenger.of(context);
    ProfileState.location.value = _selected;
    Navigator.of(context).pop();
    messenger.showSnackBar(
        const SnackBar(content: Text('Location updated!')));
  }

  @override
  Widget build(BuildContext context) {
    final shown = _places
        .where((p) => p.toLowerCase().contains(_query.toLowerCase()))
        .toList();

    return AppBackdrop(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: _bar('Edit Location'),
        body: SafeArea(
          top: false,
          child: Column(children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
              child: TextField(
                onChanged: (v) => setState(() => _query = v),
                cursorColor: AppColors.pink,
                style: const TextStyle(fontSize: 16, color: AppColors.text),
                decoration: InputDecoration(
                  hintText: 'Search city',
                  hintStyle: const TextStyle(color: AppColors.muted),
                  prefixIcon:
                      const Icon(Icons.search_rounded, color: AppColors.muted),
                  filled: true,
                  fillColor: Colors.white.withValues(alpha: 0.08),
                  contentPadding: const EdgeInsets.symmetric(vertical: 14),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: const BorderSide(color: Color(0xFF9B4DDB))),
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: const BorderSide(color: Color(0xFF9B4DDB))),
                  focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide:
                          const BorderSide(color: AppColors.pink, width: 2)),
                ),
              ),
            ),
            Expanded(
              child: shown.isEmpty
                  ? const Center(
                      child: Text('No city found',
                          style: TextStyle(color: AppColors.muted)))
                  : ListView.builder(
                      itemCount: shown.length,
                      itemBuilder: (context, i) {
                        final p = shown[i];
                        return Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: () => setState(() => _selected = p),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 22, vertical: 16),
                              child: Row(children: [
                                Expanded(
                                  child: Text(p,
                                      style: const TextStyle(
                                          fontSize: 17,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.text)),
                                ),
                                _radio(p == _selected),
                              ]),
                            ),
                          ),
                        );
                      },
                    ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 20),
              child: _SaveButton(enabled: true, onTap: _save),
            ),
          ]),
        ),
      ),
    );
  }
}

// ---------------- EDIT LANGUAGES ----------------

class EditLanguagesScreen extends StatefulWidget {
  const EditLanguagesScreen({super.key});
  @override
  State<EditLanguagesScreen> createState() => _EditLanguagesScreenState();
}

class _EditLanguagesScreenState extends State<EditLanguagesScreen> {
  static const _all = [
    'Filipino',
    'English',
    'Bisaya',
    'Spanish',
    'Japanese',
    'Korean',
  ];
  late final Set<String> _sel = {...ProfileState.languages.value};

  void _toggle(String l) {
    if (_sel.contains(l)) {
      setState(() => _sel.remove(l));
    } else if (_sel.length >= 3) {
      final m = ScaffoldMessenger.of(context);
      m.hideCurrentSnackBar();
      m.showSnackBar(const SnackBar(
          content: Text('Hanggang 3 languages lang pwede')));
    } else {
      setState(() => _sel.add(l));
    }
  }

  void _save() {
    final messenger = ScaffoldMessenger.of(context);
    ProfileState.languages.value = _all.where(_sel.contains).toList();
    Navigator.of(context).pop();
    messenger.showSnackBar(
        const SnackBar(content: Text('Languages updated!')));
  }

  @override
  Widget build(BuildContext context) {
    return AppBackdrop(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: _bar('Edit Languages'),
        body: SafeArea(
          top: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
            child: Column(children: [
              const Text('Piliin ang mga wika mo',
                  style: TextStyle(fontSize: 14, color: AppColors.muted)),
              const SizedBox(height: 16),
              Material(
                color: Colors.white.withValues(alpha: 0.07),
                borderRadius: BorderRadius.circular(18),
                clipBehavior: Clip.antiAlias,
                child: Column(children: [
                  for (int i = 0; i < _all.length; i++) ...[
                    InkWell(
                      onTap: () => _toggle(_all[i]),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 18, vertical: 16),
                        child: Row(children: [
                          Expanded(
                            child: Text(_all[i],
                                style: const TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.text)),
                          ),
                          _checkbox(_sel.contains(_all[i])),
                        ]),
                      ),
                    ),
                    if (i != _all.length - 1)
                      Divider(
                          height: 1,
                          color: Colors.white.withValues(alpha: 0.08)),
                  ],
                ]),
              ),
              const SizedBox(height: 14),
              const Row(children: [
                Icon(Icons.info_rounded, size: 16, color: AppColors.pink),
                SizedBox(width: 8),
                Expanded(
                  child: Text('Pwede pumili ng hanggang 3 languages',
                      style:
                          TextStyle(fontSize: 13, color: AppColors.muted)),
                ),
              ]),
              const SizedBox(height: 22),
              _SaveButton(enabled: _sel.isNotEmpty, onTap: _save),
            ]),
          ),
        ),
      ),
    );
  }
}
