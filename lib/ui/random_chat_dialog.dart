import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'theme.dart';

Future<void> showRandomChat(BuildContext context) {
  return showDialog(
    context: context,
    builder: (ctx) => Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 28),
      child: Container(
        padding: const EdgeInsets.fromLTRB(20, 28, 20, 24),
        decoration: BoxDecoration(
          color: AppColors.bar,
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: const Color(0x33E91E8C)),
        ),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          SizedBox(
            height: 84,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (var i = 0; i < 5; i++)
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 2),
                    width: i == 2 ? 60 : 40,
                    height: i == 2 ? 60 : 40,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: const LinearGradient(
                          colors: [Color(0xFFFF5CA8), Color(0xFF7B2FF7)]),
                      border: Border.all(color: AppColors.pink, width: 2),
                    ),
                    child: Icon(Icons.person_rounded,
                        color: Colors.white70, size: i == 2 ? 34 : 22),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          const Text('Random Chat',
              style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  color: AppColors.text)),
          const SizedBox(height: 6),
          const Text('Meet friends from all over the world',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 15, color: AppColors.muted)),
          const SizedBox(height: 22),
          GestureDetector(
            onTap: () {
              Navigator.pop(ctx);
              _startMatch(context);
            },
            child: Container(
              height: 52,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(26),
                gradient: const LinearGradient(
                    colors: [Color(0xFFFF8A5C), Color(0xFFE91E8C)]),
              ),
              child: const Text('Start Match',
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.white)),
            ),
          ),
        ]),
      ),
    ),
  );
}

Future<void> _startMatch(BuildContext context) async {
  final status = await Permission.camera.request();
  if (!context.mounted) return;
  final msg = status.isGranted
      ? 'Camera ready. Matching soon'
      : 'Camera permission needed';
  ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), duration: const Duration(seconds: 2)));
  if (status.isPermanentlyDenied) openAppSettings();
}
