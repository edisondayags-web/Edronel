import 'package:flutter/material.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});
  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  int beans = 1000;
  final List<Map<String, dynamic>> tasks = [
    {'t': 'Daily check-in', 'r': 20, 'c': false},
    {'t': 'Complete your profile', 'r': 50, 'c': false},
    {'t': 'Send 3 greetings', 'r': 30, 'c': false},
    {'t': 'Invite a friend', 'r': 100, 'c': false},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A0B2E),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('My Tasks', style: TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Beans: $beans',
              style: const TextStyle(color: Color(0xFFFFC857), fontSize: 20)),
          const SizedBox(height: 16),
          for (final t in tasks)
            Card(
              color: const Color(0xFF2D1250),
              child: ListTile(
                title: Text(t['t'], style: const TextStyle(color: Colors.white)),
                subtitle: Text('+${t['r']} Beans',
                    style: const TextStyle(color: Color(0xFFFFC857))),
                trailing: ElevatedButton(
                  onPressed: t['c']
                      ? null
                      : () => setState(() {
                            t['c'] = true;
                            beans += t['r'] as int;
                          }),
                  child: Text(t['c'] ? 'Claimed' : 'Claim'),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
