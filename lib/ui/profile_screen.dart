import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String name = 'Your Name';
  String bio = 'Write something about yourself.';
  final interests = ['Music', 'Travel', 'Movies', 'Food'];

  void _edit() {
    final n = TextEditingController(text: name);
    final b = TextEditingController(text: bio);
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Edit Profile'),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          TextField(controller: n, decoration: const InputDecoration(labelText: 'Name')),
          TextField(controller: b, decoration: const InputDecoration(labelText: 'Bio')),
        ]),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                name = n.text;
                bio = b.text;
              });
              Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A0B2E),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('My Profile', style: TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Center(
            child: CircleAvatar(radius: 50, child: Icon(Icons.person, size: 50)),
          ),
          const SizedBox(height: 16),
          Text(name, style: const TextStyle(color: Colors.white, fontSize: 24)),
          const SizedBox(height: 8),
          Text(bio, style: const TextStyle(color: Colors.white70)),
          const SizedBox(height: 16),
          Wrap(spacing: 8, children: [for (final i in interests) Chip(label: Text(i))]),
          const Spacer(),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(onPressed: _edit, child: const Text('Edit Profile')),
          ),
        ]),
      ),
    );
  }
}
