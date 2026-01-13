class PromoCode{
  String id;
  String userId;
  double discountRate;
  DateTime expiryDate;


  PromoCode({this.userId, this.discountRate, this.expiryDate});

  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data["userId"] = this.userId;
    data["discountRate"] = this.discountRate;
    data["expiryDate"] = this.expiryDate;
    return data;
  }


  PromoCode.fromJson(Map<String, dynamic> data) {
    userId = data["userId"];
    discountRate = data["discountRate"]!=null?data["discountRate"]*1.0:0;
    expiryDate = data["expiryDate"]!=null? data["expiryDate"].toDate():null;
  }
}