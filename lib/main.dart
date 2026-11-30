import 'package:flutter/material.dart';
import 'ui/discover_screen.dart';
import 'ui/for_you_screen.dart';
import 'ui/me_screen.dart';
import 'ui/nav_bar.dart';
import 'ui/party_screen.dart';
import 'ui/random_chat_dialog.dart';
import 'ui/theme.dart';

void main() => runApp(const EdronelApp());

class EdronelApp extends StatelessWidget {
  const EdronelApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'DATING APP',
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

  void _tap(int i) {
    if (i == 2) {
      showRandomChat(context);
      return;
    }
    setState(() => _i = i);
  }

  Widget _body() {
    switch (_i) {
      case 0:
        return const DiscoverScreen();
      case 1:
        return const PartyScreen();
      case 3:
        return const ForYouScreen();
      default:
        return const MeScreen();
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppBackdrop(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        extendBody: true,
        body: AnimatedSwitcher(
          duration: const Duration(milliseconds: 220),
          child: KeyedSubtree(key: ValueKey(_i), child: _body()),
        ),
        bottomNavigationBar: CurvedNavBar(index: _i, onTap: _tap),
      ),
    );
  }
}
