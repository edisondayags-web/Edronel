import "demo_photo.dart";
import 'package:flutter/material.dart';
import 'theme.dart';
import 'live_room_screen.dart';

class _Room {
  final String name, lang, lv;
  final int viewers;
  final List<Color> colors;
  const _Room(this.name, this.lang, this.lv, this.viewers, this.colors);
}

class PartyScreen extends StatelessWidget {
  const PartyScreen({super.key});

  static const _rooms = [
    _Room('Kwentuhan Room', 'Filipino', 'Lv6', 89,
        [Color(0xFFFF5CA8), Color(0xFF7B2FF7)]),
    _Room('Chill Lang', 'English', 'Lv7', 10,
        [Color(0xFFB620E0), Color(0xFF4A1070)]),
    _Room('Game Night', 'Filipino', 'Lv6', 15,
        [Color(0xFFE91E8C), Color(0xFF7A1250)]),
    _Room('Lucky Room', 'Filipino', 'Lv6', 12,
        [Color(0xFF7B2FF7), Color(0xFFE05CC0)]),
  ];

  Widget _tab(String t, {bool on = false}) => Padding(
        padding: const EdgeInsets.only(right: 22),
        child: Text(t,
            style: TextStyle(
                fontSize: on ? 28 : 18,
                fontWeight: on ? FontWeight.w700 : FontWeight.w500,
                color: on ? AppColors.pink : AppColors.muted)),
      );

  Widget _chip(String t) => Container(
        margin: const EdgeInsets.only(right: 6),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.35),
            borderRadius: BorderRadius.circular(10)),
        child: Text(t,
            style: const TextStyle(fontSize: 12, color: Colors.white)),
      );

  Widget _card(_Room r) => ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Container(
          decoration: BoxDecoration(
              gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: r.colors)),
          child: Stack(children: [
Positioned.fill(child: Opacity(opacity: 0.6, child: ClipRRect(borderRadius: BorderRadius.circular(24), child: DemoPhoto(r.name.hashCode.abs())))), const Positioned(top: 10, left: 10, child: LiveBadge()),
            Positioned(
              top: 10,
              right: 10,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.35),
                    borderRadius: BorderRadius.circular(12)),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  const Icon(Icons.person, size: 14, color: Colors.white),
                  const SizedBox(width: 4),
                  Text('${r.viewers}',
                      style: const TextStyle(
                          fontSize: 13, color: Colors.white)),
                ]),
              ),
            ),
            Positioned(
              left: 12,
              right: 12,
              bottom: 12,
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(r.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white)),
                const SizedBox(height: 6),
                Wrap(spacing: 6, children: [_chip('PHL'), _chip(r.lang), _chip(r.lv)]),
              ]),
            ),
          ]),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: CustomScrollView(slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
            child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
              _tab('Nearby'),
              _tab('Party', on: true),
              _tab('Follow'),
            ]),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          sliver: SliverGrid.builder(
            itemCount: _rooms.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.78),
            itemBuilder: (ctx, i) => GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => Navigator.of(ctx).push(MaterialPageRoute(
                  builder: (_) => LiveRoomScreen(
                      name: _rooms[i].name,
                      viewers: _rooms[i].viewers,
                      colors: _rooms[i].colors))),
              child: _card(_rooms[i]),
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 120),
            child: Container(
              height: 84,
              padding: const EdgeInsets.symmetric(horizontal: 18),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: const LinearGradient(
                      colors: [Color(0xFF7B2FF7), Color(0xFFE91E8C)])),
              child: const Row(children: [
                Icon(Icons.diamond_outlined, color: Colors.white, size: 36),
                SizedBox(width: 12),
                Expanded(
                    child: Text('Invite friends and get diamonds',
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.white))),
              ]),
            ),
          ),
        ),
      ]),
    );
  }
}
