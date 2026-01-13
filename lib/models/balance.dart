class Balance{

  double amount;
  DateTime expiryDate;

  Balance({this.amount, this.expiryDate});

  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data["amount"] = this.amount;
    data["expiryDate"] = this.expiryDate;
    return data;
  }


  Balance.fromJson(Map<String, dynamic> data) {
    amount = data["amount"]!=null?data["amount"]*1.0:0;
    expiryDate = data["expiryDate"]!=null? data["expiryDate"].toDate():null;
  }
}