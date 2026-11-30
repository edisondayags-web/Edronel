import 'package:flutter/material.dart';
import 'ui/discover_screen.dart';
import 'ui/nav_bar.dart';
import 'ui/theme.dart';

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
        colorScheme: ColorScheme.fromSeed(
            seedColor: AppColors.hot, brightness: Brightness.dark),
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
  static const _titles = {0: 'Discover', 1: 'Party', 3: 'For You', 4: 'Me'};

  void _tap(int i) {
    if (i == 2) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text('Random Chat: coming soon'),
          duration: Duration(seconds: 1)));
      return;
    }
    setState(() => _i = i);
  }

  @override
  Widget build(BuildContext context) {
    return AppBackdrop(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        extendBody: true,
        body: _i == 0
            ? const DiscoverScreen()
            : SafeArea(
                child: Center(
                  child: Text(_titles[_i]!,
                      style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w500,
                          color: AppColors.pink)),
                ),
              ),
        bottomNavigationBar: CurvedNavBar(index: _i, onTap: _tap),
      ),
    );
  }
}
