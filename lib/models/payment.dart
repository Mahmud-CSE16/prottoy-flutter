class Payment{
  String id;
  String userId;
  double amount;
  double amountRequested;
  DateTime date;
  String paymentMethod;
  String salesPersonId;
  String transAccountNo;
  String transId;
  bool isApproved;
  bool isPending;


  Payment({this.userId, this.amount, this.amountRequested, this.date, this.paymentMethod,
      this.salesPersonId, this.transAccountNo, this.transId,this.isApproved, this.isPending});

  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data["userId"] = this.userId;
    data["amountRequested"] = this.amountRequested;
    data["amount"] = this.amount;
    data["date"] = this.date;
    data["paymentMethod"] = this.paymentMethod;
    data["salesPersonId"] = this.salesPersonId;
    data["transAccountNo"] = this.transAccountNo;
    data["transId"] = this.transId;
    data["isApproved"] = this.isApproved;
    data["isPending"] = this.isPending;
    return data;
  }


  Payment.fromJson(Map<String, dynamic> data) {
    userId = data["userId"];
    amount = data["amount"]!=null?data["amount"]*1.0:0;
    amountRequested = data["amountRequested"]!=null?data["amountRequested"]*1.0:null;
    date = data["date"]!=null? data["date"].toDate():null;
    paymentMethod = data["paymentMethod"];
    salesPersonId = data["salesPersonId"];
    transAccountNo = data["transAccountNo"];
    transId = data["transId"];
    isApproved = data["isApproved"];
    isPending = data["isPending"];
  }


}