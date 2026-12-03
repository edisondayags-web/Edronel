import 'package:flutter/material.dart';
import 'package:zego_uikit_prebuilt_live_streaming/zego_uikit_prebuilt_live_streaming.dart';
import '../zego_config.dart';

class LiveScreen extends StatelessWidget {
  final String userID;
  final String userName;
  final String liveID;
  final bool isHost;
  const LiveScreen({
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
