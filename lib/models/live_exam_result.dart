class LiveExamResult{
  String id;
  String title;
  String subTitle;
  String level;
  int totalQuestion;
  int totalAnswered;
  int correctAnswered;
  double totalNumber;
  double gotNumber;
  DateTime dateTime;

  LiveExamResult({
      this.id,
      this.title,
      this.subTitle,
      this.level,
      this.totalQuestion,
      this.totalAnswered,
      this.correctAnswered,
      this.totalNumber,
      this.gotNumber,
      this.dateTime});


  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data["title"] = this.title;
    data["subTitle"] = this.subTitle;
    data["level"] = this.level;
    data["totalQuestion"] = this.totalQuestion;
    data["totalAnswered"] = this.totalAnswered;
    data["correctAnswered"] = this.correctAnswered;
    data["totalNumber"] = this.totalNumber;
    data["gotNumber"] = this.gotNumber;
    data["dateTime"] = this.dateTime;
    return data;
  }


  LiveExamResult.fromJson(Map<String, dynamic> data){
    this.title = data["title"];
    this.subTitle=  data["subTitle"];
    print(data[level]);
    this.level=  data["level"];
    this.totalQuestion = data["totalQuestion"];
    this.totalAnswered = data["totalAnswered"];
    this.correctAnswered = data["correctAnswered"];
    this.totalNumber = data["totalNumber"];
    this.gotNumber = data["gotNumber"];
    this.dateTime = data["dateTime"]!=null? data["dateTime"].toDate():null;
  }


}