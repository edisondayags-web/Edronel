import "live_gifts.dart";
import 'package:flutter/material.dart';
import 'package:zego_uikit_prebuilt_live_streaming/zego_uikit_prebuilt_live_streaming.dart';
import '../zego_config.dart';

class RawLive extends StatelessWidget {
  final String userID;
  final String userName;
  final String liveID;
  final bool isHost;
  const RawLive({
    super.key,
    required this.userID,
    required this.userName,
    required this.liveID,
    required this.isHost,
  });

  @override
  Widget build(BuildContext context) {
    return ZegoUIKitPrebuiltLiveStreaming(
      appID: zegoAppID,
      appSign: zegoAppSign,
      userID: userID,
      userName: userName,
      liveID: liveID,
      config: isHost
          ? ZegoUIKitPrebuiltLiveStreamingConfig.host()
          : ZegoUIKitPrebuiltLiveStreamingConfig.audience(),
    );
  }
}

void showLiveChooser(BuildContext context) {
  final id = 'u${DateTime.now().millisecondsSinceEpoch % 100000}';
  void open(bool host) {
    Navigator.pop(context);
    Navigator.push(
        context,
        MaterialPageRoute(
            builder: (_) => LiveScreen(
                userID: id,
                userName: host ? 'Host' : 'Viewer',
                liveID: 'testlive',
                isHost: host)));
  }

  showModalBottomSheet(
    context: context,
    builder: (_) => SafeArea(
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        ListTile(
            leading: const Icon(Icons.videocam),
            title: const Text('Go Live'),
            onTap: () => open(true)),
        ListTile(
            leading: const Icon(Icons.visibility),
            title: const Text('Watch'),
            onTap: () => open(false)),
      ]),
    ),
  );
}
