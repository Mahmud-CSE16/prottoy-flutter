import 'package:prottoy/models/user_subscription.dart';

class PaymentInvoice{
  String id;
  String uid;
  String transactionStatus;
  String amount;
  String currency;
  PaymentDetails paymentDetails;
  String trxID;
  String statusCode;
  String statusMessage;
  String customerMsisdn;
  String paymentCreateTime;
  String paymentExecuteTime;


  PaymentInvoice({this.uid, this.transactionStatus, this.amount,
      this.currency, this.paymentDetails, this.trxID,
      this.statusCode, this.statusMessage, this.customerMsisdn, this.paymentCreateTime, this.paymentExecuteTime});

  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data["uid"] = this.uid;
    data["transactionStatus"] = this.transactionStatus;
    data["amount"] = this.amount;
    data["currency"] = this.currency;
    data["trxID"] = this.trxID;
    data["statusCode"] = this.statusCode;
    data["statusMessage"] = this.statusMessage;
    data["customerMsisdn"] = this.customerMsisdn;
    data["paymentCreateTime"] = this.paymentCreateTime;
    data["paymentExecuteTime"] = this.paymentExecuteTime;
    data["paymentDetails"] = this.paymentDetails.toJson();
    return data;
  }


  PaymentInvoice.fromJson(Map<String, dynamic> data) {
    this.uid = data["uid"];
    this.transactionStatus = data["transactionStatus"];
    this.amount = data["amount"];
    this.currency = data["currency"];
    this.trxID = data["trxID"];
    this.statusCode = data["statusCode"];
    this.statusMessage = data["statusMessage"];
    this.customerMsisdn = data["customerMsisdn"];
    this.paymentCreateTime = data["paymentCreateTime"];
    this.paymentExecuteTime = data["paymentExecuteTime"];
    this.paymentDetails = data["paymentDetails"] != null? PaymentDetails.fromJson(data["paymentDetails"]):null;
  }


}


class PaymentDetails{
  String categoryId;
  String courseId;
  String name;


  PaymentDetails({this.courseId,this.name, this.categoryId});

  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data["categoryId"] = this.categoryId;
    data["courseId"] = this.courseId;
    data["name"] = this.name;
    return data;
  }


  PaymentDetails.fromJson(Map<String, dynamic> data) {

    categoryId = data["categoryId"];
    courseId = data["courseId"];
    name = data["name"];
  }
}