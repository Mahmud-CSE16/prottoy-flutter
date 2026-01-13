class UserSubscription{
  bool isFreeSubscriptionUsed = false;
  UserSubscriptionCourse app;
  UserSubscriptionCourse questionBank;

  Map<String,UserSubscriptionCourse> courses;
  // Map<String,Course> chapters;


  UserSubscription({this.isFreeSubscriptionUsed,this.app, this.questionBank, this.courses});

  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data["isFreeSubscriptionUsed"] = this.isFreeSubscriptionUsed;

    if(this.app != null) data["app"] =  this.app.toJson();
    if(this.questionBank!=null) data["questionBank"] = this.questionBank.toJson();

    if(this.courses !=null){
      var values = Map();

      this.courses.forEach((key, value) {
        values[key] = value.toJson();
      });

      data["subjects"] = values;
    }

    return data;
  }


  UserSubscription.fromJson(Map<String, dynamic> data) {
    this.isFreeSubscriptionUsed = data["isFreeSubscriptionUsed"] != null? data["isFreeSubscriptionUsed"] : false;
    this.app = data["app"] != null? UserSubscriptionCourse.fromJson(data["app"]):null;
    this.questionBank = data["questionBank"] != null? UserSubscriptionCourse.fromJson(data["questionBank"]):null;

    if(data["subjects"]!=null){
      this.courses = new Map<String,UserSubscriptionCourse>();
      data["subjects"].forEach((k,v) {
        UserSubscriptionCourse course = UserSubscriptionCourse.fromJson(v);
        this.courses[k] = course;
      });
    }

  }
}


class UserSubscriptionCourse{
  String courseId;
  String name;
  DateTime startAt;
  DateTime endAt;


  UserSubscriptionCourse({this.courseId,this.name, this.startAt, this.endAt});

  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data["courseId"] = this.courseId;
    data["name"] = this.name;
    data["startAt"] = this.startAt;
    data["endAt"] = this.endAt;
    return data;
  }


  UserSubscriptionCourse.fromJson(Map<String, dynamic> data) {

    courseId = data["courseId"];
    name = data["name"];
    startAt = data["startAt"]!=null? data["startAt"].toDate():null;
    endAt = data["endAt"]!=null? data["endAt"].toDate():null;
  }
}