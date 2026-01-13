class UserOfflineCenter{

  String id;
  String userId;
  String userName;
  String userPhone;
  String userEmail;
  String offlineZone;
  String offlineCenter;
  bool isWantOfflineExam;
  DateTime submittedAt;


  UserOfflineCenter({this.userId, this.userName, this.userPhone, this.userEmail,
    this.offlineZone, this.offlineCenter, this.isWantOfflineExam,
    this.submittedAt});

  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data["userId"] = this.userId;
    data["userName"] = this.userName;
    data["userPhone"] = this.userPhone;
    data["userEmail"] = this.userEmail;
    data["offlineZone"] = this.offlineZone;
    data["offlineCenter"] = this.offlineCenter;
    data["isWantOfflineExam"] = this.isWantOfflineExam;
    data["submittedAt"] = this.submittedAt;
    return data;
  }


  UserOfflineCenter.fromJson(Map<String, dynamic> data) {
    userId = data["userId"];
    userName = data["userName"];
    userPhone = data["userPhone"];
    userEmail = data["userEmail"];
    offlineZone = data["offlineZone"];
    offlineCenter = data["offlineCenter"];
    isWantOfflineExam = data["isWantOfflineExam"];
    submittedAt = data["submittedAt"]!=null? data["submittedAt"].toDate():null;
  }
}