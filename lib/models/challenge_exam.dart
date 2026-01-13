import 'models.dart';

class ChallengeExam{
  String id;
  String subject;
  List<int> chapters;
  Level level;
  bool isAccepted;
  bool isDenied;
  DateTime dateTime;
  List<String> questionList;
  List<String> participants;
  ChallengeParticipant participant1;
  ChallengeParticipant participant2;

  ChallengeExam({
      this.subject,
      this.chapters,
      this.level,
      this.isAccepted,
      this.isDenied,
      this.dateTime,
      this.questionList,
      this.participants,
      this.participant1,
      this.participant2});


  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data["subject"] = this.subject;
    data["chapters"] = this.chapters;
    data["level"] = this.level.toJson();
    data["isAccepted"] = this.isAccepted;
    data["isDenied"] = this.isDenied;
    data["dateTime"] = this.dateTime;
    data["questionList"] = this.questionList;
    data["participants"] = this.participants;
    data["participant1"] = this.participant1.toJson();
    data["participant2"] = this.participant2.toJson();
    return data;
  }


  ChallengeExam.fromJson(Map<String, dynamic> data){
    this.subject = data["subject"];
    this.chapters = List<int>.from(data["chapters"].map((value) => value)).toList();
    this.level = data["level"]!=null?Level.fromJson(data["level"]):null;
    this.isAccepted = data["isAccepted"];
    this.isDenied = data["isDenied"];
    this.dateTime = data["dateTime"] !=null? data["dateTime"].toDate():null;
    this.questionList = List<String>.from(data["questionList"].map((value) => value)).toList();
    this.participants = List<String>.from(data["participants"].map((value) => value)).toList();
    this.participant1 = data["participant1"]!=null?ChallengeParticipant.fromJson(data["participant1"]):null;
    this.participant2 = data["participant2"]!=null?ChallengeParticipant.fromJson(data["participant2"]):null;
  }
}


class ChallengeParticipant{
  String uid;
  int totalAnswered;
  int correctAnswered;
  double gotNumber;
  bool isTaken;

  ChallengeParticipant({this.uid, this.totalAnswered, this.correctAnswered, this.gotNumber, this.isTaken});

  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data["uid"] = this.uid;
    data["totalAnswered"] = this.totalAnswered;
    data["correctAnswered"] = this.correctAnswered;
    data["gotNumber"] = this.gotNumber;
    data["isTaken"] = this.isTaken;
    return data;
  }


  ChallengeParticipant.fromJson(Map<String, dynamic> data){
    this.uid = data["uid"];
    this.totalAnswered = data["totalAnswered"];
    this.correctAnswered = data["correctAnswered"];
    this.gotNumber = data["gotNumber"]*1.0;
    this.isTaken = data["isTaken"];
  }
}

