class CourseContent{
  String id;
  String liveClassId;
  String liveExamId;
  String type; //Live Exam or Live Class or Cheatsheet
  int serialNumber;
  String cheatSheetTitle;
  String cheatSheetPdfLink;
  String cheatSheetSubTitle;
  bool isPremium;
  DateTime dateTime;



  CourseContent({this.liveClassId, this.liveExamId, this.type,this.serialNumber,this.cheatSheetPdfLink,this.cheatSheetTitle,this.cheatSheetSubTitle,this.isPremium,this.dateTime});

  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data["liveClassId"] = this.liveClassId;
    data["liveExamId"] = this.liveExamId;
    data["type"] = this.type;
    data["serialNumber"] = this.serialNumber;
    data["cheatSheetTitle"] = this.cheatSheetTitle;
    data["cheatSheetPdfLink"] = this.cheatSheetPdfLink;
    data["cheatSheetSubTitle"] = this.cheatSheetSubTitle;
    data["isPremium"] = this.isPremium??false;
    data["dateTime"] = this.dateTime;

    return data;
  }


  CourseContent.fromJson(Map<String, dynamic> data) {
    this.liveClassId = data["liveClassId"];
    this.liveExamId = data["liveExamId"];
    this.type = data["type"];
    this.serialNumber = data["serialNumber"];
    this.cheatSheetTitle = data["cheatSheetTitle"];
    this.cheatSheetPdfLink = data["cheatSheetPdfLink"];
    this.cheatSheetSubTitle = data["cheatSheetSubTitle"];
    this.isPremium = data["isPremium"]??false;
    this.dateTime = data["dateTime"] !=null ? data["dateTime"].toDate() : DateTime.now();
  }

}