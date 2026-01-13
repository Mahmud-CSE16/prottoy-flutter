import 'package:prottoy/models/watched_video.dart';

class UserResult{
  String uid;
  double points=0;
  int rank;
  int correctAns=0;
  int wrongAns=0;
  int totalQuestion=0;
  int timeSpent=0;
  List<dynamic> monthlyBadges;
  Map<String,WatchedVideo> watchedVideos;
  DateTime notificationSeenAt;
  DateTime askQuestionSeenAt;

  UserResult({this.points,this.rank,this.monthlyBadges,this.correctAns,this.wrongAns,this.totalQuestion,this.timeSpent,this.watchedVideos});

  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data["points"] = this.points;
    data["rank"] = this.rank;
    data["correctAns"] = this.correctAns;
    data["wrongAns"] = this.wrongAns;
    data["totalQuestion"] = this.totalQuestion;
    data["timeSpent"] = this.timeSpent;
    data["monthlyBadges"] = this.monthlyBadges;
    data["notificationSeenAt"] = this.notificationSeenAt;
    data["askQuestionSeenAt"] = this.askQuestionSeenAt;

    if(this.watchedVideos !=null){
      var values = Map();

      this.watchedVideos.forEach((key, value) {
        values[key] = value.toJson();
      });

      data["watchedVideos"] = values;
    }


    return data;
  }


  UserResult.fromJson(Map<String, dynamic> data) {
    this.points = data["points"]==null? 0 : data["points"]*1.0;
    this.rank = data["rank"] == null? 0: data["rank"];
    this.correctAns = data["correctAns"] == null? 0 : data["correctAns"];
    this.wrongAns = data["wrongAns"] == null? 0 : data["wrongAns"];
    this.totalQuestion = data["totalQuestion"] == null? 0 : data["totalQuestion"];
    this.timeSpent = data["timeSpent"] == null? 0 : data["timeSpent"];
    this.monthlyBadges = data["monthlyBadges"];
    this.notificationSeenAt = data["notificationSeenAt"]!=null? data["notificationSeenAt"].toDate():null;
    this.askQuestionSeenAt = data["askQuestionSeenAt"]!=null? data["askQuestionSeenAt"].toDate():null;

    if(data["watchedVideos"]!=null){
      this.watchedVideos = new Map<String,WatchedVideo>();
      data["watchedVideos"].forEach((k,v) {
        WatchedVideo watchedVideo = WatchedVideo.fromJson(v);
        this.watchedVideos[k] = watchedVideo;
      });
    }
  }
}