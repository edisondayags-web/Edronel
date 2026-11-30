import 'package:flutter/material.dart';

class AppColors {
  static const bgTop = Color(0xFF1B0A2B);
  static const bgBottom = Color(0xFF3A0B4A);
  static const bar = Color(0xFF2B1042);
  static const pink = Color(0xFFF06AB8);
  static const hot = Color(0xFFE91E8C);
  static const muted = Color(0xFFC9AEF0);
  static const text = Color(0xFFF3E8FF);
}

class AppBackdrop extends StatelessWidget {
  final Widget child;
  const AppBackdrop({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.bgTop, AppColors.bgBottom],
        ),
      ),
      child: Stack(fit: StackFit.expand, children: [
        const Positioned(
            left: -30,
            top: 120,
            child: Icon(Icons.favorite, size: 150, color: Color(0x1AE91E8C))),
        const Positioned(
            right: -20,
            top: 300,
            child: Icon(Icons.favorite, size: 90, color: Color(0x1AE91E8C))),
        const Positioned(
            left: 40,
            bottom: 160,
            child: Icon(Icons.favorite, size: 60, color: Color(0x14E91E8C))),
        child,
      ]),
    );
  }
}
EOFcat > lib/main.dart << 'EOF'
import 'package:flutter/material.dart';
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
        body: SafeArea(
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
