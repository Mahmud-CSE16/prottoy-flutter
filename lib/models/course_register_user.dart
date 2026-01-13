class CourseRegisterUser{
  String uid;
  String admitCardNo;
  String registrationNo;
  int hscBatch;
  bool isPaid;
  int amount;
  DateTime dateTime;


  CourseRegisterUser({this.uid, this.hscBatch,this.admitCardNo, this.registrationNo,this.isPaid,this.amount,this.dateTime});

  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data["admitCardNo"] = this.admitCardNo;
    data["registrationNo"] = this.registrationNo;
    data["uid"] = this.uid;
    data["hscBatch"] = this.hscBatch;
    data["isPaid"] = this.isPaid??false;
    data["amount"] = this.amount;
    data["dateTime"] = this.dateTime??DateTime.now();

    return data;
  }


  CourseRegisterUser.fromJson(Map<String, dynamic> data) {
    this.admitCardNo = data["admitCardNo"];
    this.registrationNo = data["registrationNo"];
    this.uid = data["uid"];
    this.hscBatch = data["hscBatch"];
    this.isPaid = data["isPaid"]??false;
    this.amount = data["amount"]??0;
    this.dateTime = data["dateTime"] !=null ? data["dateTime"].toDate() : null;
  }

}