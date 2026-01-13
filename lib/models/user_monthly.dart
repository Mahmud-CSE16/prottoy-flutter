import 'package:prottoy/models/watched_video.dart';

class UserMonthly{
  String uid;
  double points;
  int rank;
  Map<String,WatchedVideo> watchedVideos;

  UserMonthly({this.points,this.rank,this.watchedVideos});

  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data["points"] = this.points;
    data["rank"] = this.rank;

    if(this.watchedVideos !=null){
      var values = Map();

      this.watchedVideos.forEach((key, value) {
        values[key] = value.toJson();
      });

      data["watchedVideos"] = values;
    }

    return data;
  }


  UserMonthly.fromJson(Map<String, dynamic> data) {
    this.points = data["points"]*1.0;
    this.rank = (data["rank"]??0).toInt();

    if(data["watchedVideos"]!=null){
      this.watchedVideos = new Map<String,WatchedVideo>();
      data["watchedVideos"].forEach((k,v) {
        WatchedVideo watchedVideo = WatchedVideo.fromJson(v);
        this.watchedVideos[k] = watchedVideo;
      });
    }
  }
}