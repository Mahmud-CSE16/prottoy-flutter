class LiveClass{
  String id;
  String tutorId;
  String level;
  String subject;
  String title;
  String shortDescription;
  int totalSit;
  List<dynamic> students;
  DateTime startAt;
  bool isFinished;
  bool isPublished;
  bool isLive;
  bool isPremium;
  String classLink;
  String videoId;

  LiveClass({
      this.tutorId,
      this.level,
      this.subject,
      this.title,
      this.shortDescription,
      this.totalSit,
      this.students,
      this.startAt,
      this.isFinished,
      this.isPublished,
      this.isLive,
      this.isPremium,
      this.classLink,
      this.videoId});


  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data["tutorId"] = this.tutorId;
    data["level"] = this.level;
    data["subject"] = this.subject;
    data["title"] = this.title;
    data["shortDescription"] = this.shortDescription;
    data["totalSit"] = this.totalSit;
    data["students"] = this.students;
    data["startAt"] = this.startAt;
    data["isFinished"] = this.isFinished??false;
    data["isPublished"] = this.isPublished??false;
    data["isLive"] = this.isLive??false;
    data["isPremium"] = this.isPremium??false;
    data["classLink"] = this.classLink;
    data["videoId"] = this.videoId;

    return data;
  }


  LiveClass.fromJson(Map<String, dynamic> data) {
    this.tutorId = data["tutorId"];
    this.level = data["level"];
    this.subject = data["subject"];
    this.title = data["title"];
    this.shortDescription = data["shortDescription"];
    this.totalSit = data["totalSit"];
    this.students = data["students"];
    this.startAt = data["startAt"] !=null ? data["startAt"].toDate() : null;
    this.isFinished = data["isFinished"];
    this.isPublished = data["isPublished"];
    this.isLive = data["isLive"];
    this.isPremium = data["isPremium"];
    this.classLink = data["classLink"];
    this.videoId = data["videoId"];
  }
}