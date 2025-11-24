import 'package:better_player_plus/better_player_plus.dart';
import 'package:flutter/material.dart';

class VodPlayPage extends StatefulWidget {
  const VodPlayPage({Key? key}) : super(key: key);

  @override
  State<VodPlayPage> createState() => _VodPlayPageState();
}

class _VodPlayPageState extends State<VodPlayPage> {
  late BetterPlayerController controller;

  @override
  void initState() {
    super.initState();

    final dataSource = BetterPlayerDataSource(
      BetterPlayerDataSourceType.network,
      'http://iptv.huuc.edu.cn/hls/sdhd.m3u8',
    );

    controller = BetterPlayerController(
      const BetterPlayerConfiguration(),
      betterPlayerDataSource: dataSource,
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BetterPlayer(controller: controller);
  }
}
