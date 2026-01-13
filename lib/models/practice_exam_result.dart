class PracticeExamResult{
  String id;
  String subject;
  String level;
  Set<int> chapters;
  int totalQuestion;
  int totalAnswered;
  int correctAnswered;
  double totalNumber;
  double gotNumber;
  DateTime dateTime;

  PracticeExamResult({
      this.subject,
      this.level,
      this.chapters,
      this.totalQuestion,
      this.totalAnswered,
      this.correctAnswered,
      this.totalNumber,
      this.gotNumber,
      this.dateTime});


  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data["subject"] = this.subject;
    data["level"] = this.level;
    data["chapters"] = this.chapters.toList();
    data["totalQuestion"] = this.totalQuestion;
    data["totalAnswered"] = this.totalAnswered;
    data["correctAnswered"] = this.correctAnswered;
    data["totalNumber"] = this.totalNumber;
    data["gotNumber"] = this.gotNumber;
    data["dateTime"] = this.dateTime;
    return data;
  }


  PracticeExamResult.fromJson(Map<String, dynamic> data){
    this.subject = data["subject"];
    this.level=  data["level"];
    this.chapters = List<int>.from(data["chapters"].map((value) => value)).toList().toSet();
    this.totalQuestion = data["totalQuestion"];
    this.totalAnswered = data["totalAnswered"];
    this.correctAnswered = data["correctAnswered"];
    this.totalNumber = data["totalNumber"]*1.0;
    this.gotNumber = data["gotNumber"]*1.0;
    this.dateTime = data["dateTime"]!=null? data["dateTime"].toDate():null;
  }


}