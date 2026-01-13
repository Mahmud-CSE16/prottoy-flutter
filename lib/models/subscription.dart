import 'package:prottoy/models/user_subscription.dart';

class Subscription{
  String userId;
  String promoCode;
  bool isRenew;
  double amount;
  DateTime date;
  UserSubscriptionCourse course;
  String description;
  String paymentMethod;  // "SSLCommerz", "bKash", "AppWallet"
  String transactionId;
  String invoiceId;


  Subscription({this.userId,this.promoCode,this.isRenew,this.amount, this.date,this.course,
      this.description, this.paymentMethod, this.transactionId, this.invoiceId});

  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data["userId"] = this.userId;
    data["promoCode"] = this.promoCode;
    data["isRenew"] = this.isRenew;
    data["amount"] = this.amount;
    data["date"] = this.date;
    data["description"] = this.description;
    data["paymentMethod"] = this.paymentMethod;
    data["transactionId"] = this.transactionId;
    data["invoiceId"] = this.invoiceId;
    data["course"] = this.course.toJson();
    return data;
  }


  Subscription.fromJson(Map<String, dynamic> data) {
    userId = data["userId"];
    isRenew = data["isRenew"]!=null?  data["isRenew"]: false;
    promoCode = data["promoCode"];
    amount = data["amount"]!=null?data["amount"]*1.0:0;
    date = data["date"]!=null? data["date"].toDate():null;
    description = data["description"];
    paymentMethod = data["paymentMethod"];
    transactionId = data["transactionId"];
    invoiceId = data["invoiceId"];
    this.course = data["course"] != null? UserSubscriptionCourse.fromJson(data["course"]):null;
  }


}