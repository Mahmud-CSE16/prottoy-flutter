import 'package:better_player/better_player.dart';
import 'package:flutter/material.dart';

class LocalVideoPlayer extends StatefulWidget {
  const LocalVideoPlayer({Key key,this.videoPath}) : super(key: key);

  final String videoPath;

  @override
  _LocalVideoPlayerState createState() => _LocalVideoPlayerState();
}

class _LocalVideoPlayerState extends State<LocalVideoPlayer> {

  @override
  initState(){
    super.initState();

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("better player example"),
      ),
      body: BetterPlayer.file(
        widget.videoPath,
        betterPlayerConfiguration: BetterPlayerConfiguration(autoPlay: true),
      ),
    );
  }
}
