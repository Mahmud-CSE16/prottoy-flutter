class VoucherCode{
  String id;
  String userId;
  double amount;
  DateTime expiryDate;
  bool isUsed;


  VoucherCode({this.userId, this.amount, this.expiryDate,this.isUsed});

  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data["userId"] = this.userId;
    data["amount"] = this.amount;
    data["expiryDate"] = this.expiryDate;
    data["isUsed"] = this.isUsed;
    return data;
  }


  VoucherCode.fromJson(Map<String, dynamic> data) {
    userId = data["userId"];
    isUsed = data["isUsed"]!=null? data["isUsed"] : false;
    amount = data["amount"]!=null?data["amount"]*1.0:0;
    expiryDate = data["expiryDate"]!=null? data["expiryDate"].toDate():null;
  }
}