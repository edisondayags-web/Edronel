import 'package:flutter/material.dart';
import 'theme.dart';

class GreetingScreen extends StatefulWidget {
  const GreetingScreen({super.key});

  @override
  State<GreetingScreen> createState() => _GreetingScreenState();
}

class _GreetingScreenState extends State<GreetingScreen> {
  final List<String> _greetings = [
    'Hi! Nice to meet you 😊',
    'Hello! How is your day going?',
    'Hey there! Want to chat?',
  ];
  int _selected = 0;

  void _addDialog() {
    final controller = TextEditingController();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.bar,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(26))),
      builder: (ctx) => Padding(
        padding: EdgeInsets.fromLTRB(
            20, 22, 20, MediaQuery.of(ctx).viewInsets.bottom + 22),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          const Text('New greeting',
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.text)),
          const SizedBox(height: 16),
          TextField(
            controller: controller,
            autofocus: true,
            maxLength: 80,
            style: const TextStyle(color: AppColors.text),
            decoration: InputDecoration(
              hintText: 'Type your greeting...',
              hintStyle: const TextStyle(color: AppColors.muted),
              counterStyle: const TextStyle(color: AppColors.muted),
              filled: true,
              fillColor: Colors.white.withValues(alpha: 0.08),
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                gradient: const LinearGradient(
                    colors: [Color(0xFFFF5CA8), Color(0xFF7B2FF7)]),
              ),
              child: TextButton(
                onPressed: () {
                  final t = controller.text.trim();
                  if (t.isNotEmpty) {
                    setState(() => _greetings.add(t));
                  }
                  Navigator.pop(ctx);
                },
                child: const Text('Save',
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Colors.white)),
              ),
            ),
          ),
        ]),
      ),
    );
  }

  Widget _tile(int i) {
    final active = i == _selected;
    return GestureDetector(
      onTap: () => setState(() => _selected = i),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.fromLTRB(16, 14, 8, 14),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: active ? 0.12 : 0.06),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
              color: active ? AppColors.pink : Colors.transparent, width: 1.5),
        ),
        child: Row(children: [
          Icon(
              active
                  ? Icons.check_circle_rounded
                  : Icons.radio_button_unchecked_rounded,
              color: active ? AppColors.pink : AppColors.muted),
          const SizedBox(width: 12),
          Expanded(
            child: Text(_greetings[i],
                style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: AppColors.text)),
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline_rounded,
                color: AppColors.muted),
            onPressed: () => setState(() {
              _greetings.removeAt(i);
              if (_selected >= _greetings.length) {
                _selected = _greetings.isEmpty ? 0 : _greetings.length - 1;
              }
            }),
          ),
        ]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppBackdrop(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: const Text('My Greeting Words',
              style: TextStyle(
                  fontWeight: FontWeight.w700, color: AppColors.text)),
        ),
        floatingActionButton: FloatingActionButton.extended(
          backgroundColor: AppColors.hot,
          onPressed: _addDialog,
          icon: const Icon(Icons.add_rounded, color: Colors.white),
          label: const Text('Add',
              style: TextStyle(
                  fontWeight: FontWeight.w700, color: Colors.white)),
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
          children: [
            const Padding(
              padding: EdgeInsets.only(bottom: 16, left: 4),
              child: Text(
                  'Pick the greeting that is sent when you say hi to someone new.',
                  style: TextStyle(fontSize: 14, color: AppColors.muted)),
            ),
            if (_greetings.isEmpty)
              const Padding(
                padding: EdgeInsets.only(top: 60),
                child: Center(
                  child: Text('No greetings yet. Tap Add!',
                      style: TextStyle(fontSize: 16, color: AppColors.muted)),
                ),
              ),
            for (int i = 0; i < _greetings.length; i++) _tile(i),
          ],
        ),
      ),
    );
  }
}
