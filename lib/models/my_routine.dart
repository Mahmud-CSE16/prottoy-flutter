import 'package:intl/intl.dart';


class DailyRoutine{
  String id;
  DateTime date;
  List<MyRoutine> myRoutines;

  DailyRoutine(this.date, this.myRoutines);


  // Map<String, dynamic> toJson(){
  //   final Map<String, dynamic> data = new Map<String, dynamic>();
  //
  //   data["date"] = DateFormat("dd-MM-yyyy").format(this.date);
  //   if(this.myRoutines!=null) {
  //     data["myRoutines"] = this.myRoutines.map((e) => e.toJson()).toList();
  //   }
  //
  //   return data;
  // }

  DailyRoutine.fromJson(Map<String, dynamic> data) {

   // this.date = data["date"]!=null? DateFormat("dd-MM-yyyy").parse(data["date"]):null;

    if (data["myRoutines"] != null && data["myRoutines"].isNotEmpty) {
      myRoutines = <MyRoutine>[];
      Map<String, dynamic> values =  new Map<String, dynamic>.from(data["myRoutines"]);

      values.forEach((key, value) {
        MyRoutine myRoutine = MyRoutine.fromJson(new Map<String, dynamic>.from(value));
        myRoutine.id = key;
        myRoutines.add(myRoutine);
      });
    }
  }


}

class MyRoutine{
  String id;
  String subject;
  String chapterName;
  int chapterNumber;
  int noOfVideos;
  DateTime startAt;
  DateTime endAt;
  DateTime date;

  MyRoutine(this.subject, this.chapterName, this.chapterNumber, this.noOfVideos,
      this.startAt, this.endAt, this.date);

  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data["subject"] = this.subject;
    data["chapterName"] = this.chapterName;
    data["chapterNumber"] = this.chapterNumber;
    data["noOfVideos"] = this.noOfVideos;
    data["startAt"] = DateFormat.jm().format(this.startAt);
    data["endAt"] = DateFormat.jm().format(this.endAt);
    data["date"] = DateFormat("dd-MM-yyyy").format(this.date);


    return data;
  }


  MyRoutine.fromJson(Map<String, dynamic> data) {
    this.subject = data["subject"];
    this.chapterName = data["chapterName"];
    this.chapterNumber = data["chapterNumber"];
    this.noOfVideos = data["noOfVideos"]!=null? data["noOfVideos"]:null;
    this.startAt = data["startAt"]!=null? DateFormat.jm().parse(data["startAt"]):null;
    this.endAt = data["endAt"]!=null? DateFormat.jm().parse(data["endAt"]):null;
    this.date = data["date"]!=null? DateFormat("dd-MM-yyyy").parse(data["date"]):null;
  }
}