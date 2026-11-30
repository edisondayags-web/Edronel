import 'package:flutter/material.dart';
import 'ui/nav_bar.dart';

void main() => runApp(const EdronelApp());

class EdronelApp extends StatelessWidget {
  const EdronelApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Edronel',
      theme: ThemeData(
        brightness: Brightness.dark,
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFF16081F),
        colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFFE91E8C), brightness: Brightness.dark),
      ),
      home: const Shell(),
    );
  }
}

class Shell extends StatefulWidget {
  const Shell({super.key});
  @override
  State<Shell> createState() => _ShellState();
}

class _ShellState extends State<Shell> {
  int _i = 0;
  static const _titles = ['Home', 'Discover', 'Random match', 'Messages', 'Profile'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: SafeArea(
        child: Center(
          child: Text(_titles[_i],
              style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFFF06AB8))),
        ),
      ),
      bottomNavigationBar:
          CurvedNavBar(index: _i, onTap: (i) => setState(() => _i = i)),
    );
  }
}
