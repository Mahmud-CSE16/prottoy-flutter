class SubscriptionPlan{
  AppTrial appTrial;
  SubscriptionPlanCourse app;
  SubscriptionPlanCourse questionBank;

  List<Benefit> benefits;

  Map<String,SubscriptionPlanCourse> subjects;
  // Map<String,Course> chapters;


  SubscriptionPlan({this.app, this.appTrial, this.questionBank, this.subjects, this.benefits});

  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data["appTrial"] = this.appTrial.toJson();
    if(this.benefits!=null) {
      data["benefits"] = this.benefits.map((e) => e.toJson()).toList();
    }

    data["app"] = this.app.toJson();
    data["questionBank"] = this.questionBank.toJson();

    var values = Map();

    this.subjects.forEach((key, value) {
      values[key] = value.toJson();
    });

    data["subjects"] = values;

    return data;
  }


  SubscriptionPlan.fromJson(Map<String, dynamic> data) {

    this.appTrial = data["appTrial"] != null? AppTrial.fromJson(data["appTrial"]):null;
    benefits = <Benefit>[];
    if (data["benefits"] != null && data["benefits"].isNotEmpty) {
      data["benefits"].forEach((v) {
        benefits.add(new Benefit.fromJson(v));
      });
    }

    this.app = data["app"] != null? SubscriptionPlanCourse.fromJson(data["app"]):null;
    if(this.app != null) this.app.id = "app";
    this.questionBank = data["questionBank"] != null? SubscriptionPlanCourse.fromJson(data["questionBank"]):null;
    if(this.questionBank!=null) this.questionBank.id = "questionBank";

    if(data["subjects"]!=null){
      this.subjects = new Map<String,SubscriptionPlanCourse>();
      data["subjects"].forEach((k,v) {
        SubscriptionPlanCourse course = SubscriptionPlanCourse.fromJson(v);
        course.id = k;
        this.subjects[k] = course;
      });
    }

  }
}


class SubscriptionPlanCourse{
  String id;
  String name;
  double price;
  double discountPrice;
  double discountRate;
  double priceHalfYearly;
  double priceYearly;

  SubscriptionPlanCourse({this.id,this.name,this.price,this.discountRate});

  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data["name"] = this.name;
    data["price"] = this.price;
    data["discountPrice"] = this.discountPrice;
    data["discountRate"] = this.discountRate;
    data["priceHalfYearly"] = this.priceHalfYearly;
    data["priceYearly"] = this.priceYearly;
    return data;
  }


  SubscriptionPlanCourse.fromJson(Map<String, dynamic> data) {
    name = data["name"];
    price = data["price"]!=null?data["price"]*1.0 : 0;
    discountRate = data["discountRate"]!=null? data["discountRate"]*1.0 :0;
    discountPrice = data["discountPrice"]!=null? data["discountPrice"]*1.0 :0;
    priceHalfYearly = data["priceHalfYearly"]!=null? data["priceHalfYearly"]*1.0 :0;
    priceYearly = data["priceYearly"]!=null? data["priceYearly"]*1.0 :0;
  }
}


class AppTrial{
  int days;
  double discountPrice;
  int subscriptionMonth;

  AppTrial({this.days,this.discountPrice,this.subscriptionMonth});

  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data["days"] = this.days;
    data["discountPrice"] = this.discountPrice;
    data["subscriptionMonth"] = this.subscriptionMonth;
    return data;
  }


  AppTrial.fromJson(Map<String, dynamic> data) {
    days = data["days"];
    subscriptionMonth = data["subscriptionMonth"];
    discountPrice = data["discountPrice"]!=null?data["discountPrice"]*1.0 : 0;
  }
}



class Offer{
  String id;
  String courseId;
  String courseName;
  String offerTitle;
  String offerSubTitle;
  double price;
  int months;
  bool isActive;
  DateTime publishedAt;

  Offer({this.courseName,this.courseId,this.offerTitle,this.offerSubTitle,this.price,this.months,this.isActive,this.publishedAt});

  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data["courseId"] = this.courseId;
    data["courseName"] = this.courseName;
    data["offerTitle"] = this.offerTitle;
    data["offerSubTitle"] = this.offerSubTitle;
    data["price"] = this.price;
    data["months"] = this.months;
    data["isActive"] = this.isActive;
    data["publishedAt"] = this.publishedAt;
    return data;
  }


  Offer.fromJson(Map<String, dynamic> data) {
    courseId = data["courseId"];
    courseName = data["courseName"];
    offerTitle = data["offerTitle"];
    offerSubTitle = data["offerSubTitle"];
    months = data["months"];
    price = data["price"]!=null?data["price"]*1.0 : 0;
    isActive = data["isActive"];
    publishedAt = data["publishedAt"]?.toDate();
  }
}



class Benefit{
  String text;
  bool isPremium;

  Benefit({this.text,this.isPremium});

  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data["text"] = this.text;
    data["isPremium"] = this.isPremium??false;
    return data;
  }


  Benefit.fromJson(Map<String, dynamic> data) {
    text = data["text"];
    isPremium = data["isPremium"]??false;
  }
}




