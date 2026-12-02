import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});
  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool notif = true;

  void _confirm(String title) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(title),
        content: const Text('Are you sure?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Yes')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const w = TextStyle(color: Colors.white);
    return Scaffold(
      backgroundColor: const Color(0xFF1A0B2E),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('Settings', style: w),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView(children: [
        SwitchListTile(
          title: const Text('Notifications', style: w),
          value: notif,
          onChanged: (v) => setState(() => notif = v),
        ),
        const ListTile(title: Text('Privacy', style: w), trailing: Icon(Icons.chevron_right, color: Colors.white)),
        const ListTile(title: Text('Language', style: w), trailing: Text('English', style: TextStyle(color: Colors.white70))),
        const ListTile(title: Text('About', style: w), trailing: Text('v1.0.0', style: TextStyle(color: Colors.white70))),
        ListTile(title: const Text('Logout', style: w), onTap: () => _confirm('Logout')),
        ListTile(
          title: const Text('Delete account', style: TextStyle(color: Colors.redAccent)),
          onTap: () => _confirm('Delete account'),
        ),
      ]),
    );
  }
}
