class WatchedVideo{

  String videoId;
  DateTime watchedTime;

  WatchedVideo({this.videoId,this.watchedTime});

  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data["videoId"] = this.videoId;
    data["watchedTime"] = this.watchedTime;

    return data;
  }


  WatchedVideo.fromJson(Map<String, dynamic> data) {
    this.videoId = data["videoId"];
    this.watchedTime = data["watchedTime"].toDate();
  }
}