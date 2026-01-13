import 'package:prottoy/models/watched_video.dart';

class UserDaily{
  double points;
  int correctAns;
  int wrongAns;
  int totalQuestion;
  int timeSpent;
  DateTime date;
  List<dynamic> practiceExams;
  List<dynamic> challengeExams;
  List<dynamic> liveExams;
  List<TimeSpend> timeSpends;
  Map<String,WatchedVideo> watchedVideos;

  UserDaily({this.points,this.correctAns,this.wrongAns,this.totalQuestion,this.timeSpent,this.date,this.practiceExams,this.liveExams,this.challengeExams,this.timeSpends,this.watchedVideos});

  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data["points"] = this.points;
    data["correctAns"] = this.correctAns;
    data["wrongAns"] = this.wrongAns;
    data["totalQuestion"] = this.totalQuestion;
    data["date"] = this.date;
    data["timeSpent"] = this.timeSpent;
    data["practiceExams"] = this.practiceExams;
    data["challengeExams"] = this.challengeExams;
    data["liveExams"] = this.liveExams;
    if(this.timeSpends!=null) {
      data["timeSpends"] = this.timeSpends.map((e) => e.toJson()).toList();
    }

    if(this.watchedVideos !=null){
      var values = Map();

      this.watchedVideos.forEach((key, value) {
        values[key] = value.toJson();
      });

      data["watchedVideos"] = values;
    }

    return data;
  }


  UserDaily.fromJson(Map<String, dynamic> data) {
    this.points = data["points"]==null? 0 : data["points"]*1.0;
    this.correctAns = data["correctAns"];
    this.wrongAns = data["wrongAns"];
    this.totalQuestion = data["totalQuestion"];
    this.timeSpent = data["timeSpent"];
    this.date = data["date"].toDate();
    this.practiceExams = data["practiceExams"];
    this.challengeExams = data["challengeExams"];
    this.liveExams = data["liveExams"];
    if (data["timeSpends"] != null && data["timeSpends"].isNotEmpty) {
      timeSpends = [];
      data["timeSpends"].forEach((v) {
        timeSpends.add(new TimeSpend.fromJson(v));
      });
    }

    if(data["watchedVideos"]!=null){
      this.watchedVideos = new Map<String,WatchedVideo>();
      data["watchedVideos"].forEach((k,v) {
        WatchedVideo watchedVideo = WatchedVideo.fromJson(v);
        this.watchedVideos[k] = watchedVideo;
      });
    }
  }
}


class TimeSpend{
  DateTime startAt;
  DateTime endAt;


  TimeSpend(this.startAt, this.endAt);

  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data["startAt"] = this.startAt;
    data["endAt"] = this.endAt;

    return data;
  }


  TimeSpend.fromJson(Map<String, dynamic> data) {
    this.startAt = data["startAt"]!=null? data["startAt"].toDate():null;
    this.endAt =data["endAt"]!=null? data["endAt"].toDate():null;
  }
}