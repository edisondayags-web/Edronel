import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'theme.dart';

const _grad = LinearGradient(colors: [Color(0xFFFF5CA8), Color(0xFF7B2FF7)]);

class ProfilePhoto {
  static final ValueNotifier<Uint8List?> bytes =
      ValueNotifier<Uint8List?>(null);
}

Future<void> _pick(BuildContext context, ImageSource source) async {
  final messenger = ScaffoldMessenger.of(context);
  try {
    if (source == ImageSource.camera) {
      final st = await Permission.camera.request();
      if (!st.isGranted) {
        messenger.hideCurrentSnackBar();
        messenger.showSnackBar(const SnackBar(
            content: Text('Kailangan ng camera permission')));
        if (st.isPermanentlyDenied) openAppSettings();
        return;
      }
    }
    final x = await ImagePicker().pickImage(
        source: source, maxWidth: 1080, maxHeight: 1080, imageQuality: 85);
    if (x == null) return;
    final b = await x.readAsBytes();
    ProfilePhoto.bytes.value = b;
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(const SnackBar(content: Text('Photo updated!')));
  } catch (e) {
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(const SnackBar(
        content: Text('Hindi nabuksan ang photo. Subukan ulit.')));
  }
}

Widget _sheetRow(IconData icon, String label, VoidCallback onTap) => ListTile(
      leading: Icon(icon, color: AppColors.pink),
      title: Text(label,
          style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.text)),
      onTap: onTap,
    );

void showPhotoSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    backgroundColor: AppColors.bar,
    shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(26))),
    builder: (ctx) => SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(8, 16, 8, 10),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          const Text('Profile photo',
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.text)),
          const SizedBox(height: 8),
          _sheetRow(Icons.photo_camera_rounded, 'Take photo', () {
            Navigator.pop(ctx);
            _pick(context, ImageSource.camera);
          }),
          _sheetRow(Icons.photo_library_rounded, 'Choose from gallery', () {
            Navigator.pop(ctx);
            _pick(context, ImageSource.gallery);
          }),
          if (ProfilePhoto.bytes.value != null)
            _sheetRow(Icons.delete_outline_rounded, 'Remove photo', () {
              Navigator.pop(ctx);
              ProfilePhoto.bytes.value = null;
            }),
        ]),
      ),
    ),
  );
}

class ProfileAvatar extends StatelessWidget {
  final double size;
  const ProfileAvatar({super.key, this.size = 104});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(children: [
        Positioned.fill(
          child: ValueListenableBuilder<Uint8List?>(
            valueListenable: ProfilePhoto.bytes,
            builder: (context, b, _) => GestureDetector(
              onTap: () {
                if (b == null) {
                  showPhotoSheet(context);
                } else {
                  Navigator.of(context).push(MaterialPageRoute(
                      builder: (_) => const PhotoViewScreen()));
                }
              },
              child: Container(
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: b == null ? _grad : null,
                  border: b == null
                      ? null
                      : Border.all(color: AppColors.pink, width: 3),
                ),
                child: b == null
                    ? Icon(Icons.person_rounded,
                        size: size * 0.58, color: Colors.white)
                    : Image.memory(b,
                        fit: BoxFit.cover, gaplessPlayback: true),
              ),
            ),
          ),
        ),
        Positioned(
          right: 0,
          bottom: 0,
          child: GestureDetector(
            onTap: () => showPhotoSheet(context),
            child: Container(
              width: size * 0.34,
              height: size * 0.34,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.bar,
                border: Border.all(color: Colors.white, width: 2),
              ),
              child: Icon(Icons.photo_camera_rounded,
                  size: size * 0.18, color: Colors.white),
            ),
          ),
        ),
      ]),
    );
  }
}

class PhotoViewScreen extends StatelessWidget {
  final bool owner;
  const PhotoViewScreen({super.key, this.owner = true});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ValueListenableBuilder<Uint8List?>(
        valueListenable: ProfilePhoto.bytes,
        builder: (context, b, _) {
          if (b == null) {
            return const Center(
                child: Text('No photo',
                    style: TextStyle(color: Colors.white70, fontSize: 16)));
          }
          return Stack(children: [
            Positioned.fill(
              child: InteractiveViewer(
                minScale: 1,
                maxScale: 4,
                child: Center(child: Image.memory(b, fit: BoxFit.contain)),
              ),
            ),
            if (owner)
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(40, 0, 40, 24),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(28),
                        onTap: () => showPhotoSheet(context),
                        child: Ink(
                          height: 50,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(28),
                              gradient: _grad),
                          child: const Center(
                            child: Text('Change photo',
                                style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white)),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ]);
        },
      ),
    );
  }
}
