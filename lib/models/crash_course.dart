class CrashCourse{
  String id;
  String title;
  String subTitle;
  String type;
  bool isPublished;
  bool isComingSoon;
  bool withFreeAppSubscription;
  String surveyLink;
  String surveyButtonText;
  int amount;
  DateTime dateTime;



  CrashCourse({this.title, this.subTitle, this.type, this.isPublished, this.isComingSoon, this.withFreeAppSubscription, this.surveyLink,this.surveyButtonText, this.amount,this.dateTime});

  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data["title"] = this.title;
    data["subTitle"] = this.subTitle;
    data["type"] = this.type;
    data["isPublished"] = this.isPublished;
    data["isComingSoon"] = this.isComingSoon;
    data["withFreeAppSubscription"] = this.withFreeAppSubscription;
    data["surveyLink"] = this.surveyLink;
    data["surveyButtonText"] = this.surveyButtonText;
    data["amount"] = this.amount;
    data["dateTime"] = this.dateTime;

    return data;
  }


  CrashCourse.fromJson(Map<String, dynamic> data) {
    this.title = data["title"];
    this.subTitle = data["subTitle"];
    this.type = data["type"];
    this.isPublished = data["isPublished"]??false;
    this.isComingSoon = data["isComingSoon"]??false;
    this.withFreeAppSubscription = data["withFreeAppSubscription"]??false;
    this.surveyLink = data["surveyLink"];
    this.surveyButtonText = data["surveyButtonText"];
    this.amount = data["amount"]??0;
    this.dateTime = data["dateTime"] !=null ? data["dateTime"].toDate() : null;
  }

}