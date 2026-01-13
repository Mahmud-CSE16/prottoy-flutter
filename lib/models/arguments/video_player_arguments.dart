import 'package:prottoy/models/video.dart';
import 'package:prottoy/models/vimeo_video.dart';

class VideoPlayerArguments{
  Video video;
  VimeoVideo vimeoVideo;
  bool isOffline;

  VideoPlayerArguments({this.video, this.vimeoVideo, this.isOffline = false});
}