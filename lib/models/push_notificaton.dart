class PushNotification{

  DateTime createdAt;
  String title;
  String body;
  String image;
  String userGroup;
  String notificationType;
  String level;


  PushNotification({this.createdAt, this.title, this.body, this.image, this.userGroup, this.notificationType, this.level});

  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();


    data["createdAt"] = this.createdAt;
    data["title"] = this.title;
    data["body"] = this.body;
    data["image"] = this.image;
    data["userGroup"] = this.userGroup;
    data["notificationType"] = this.notificationType;
    data["level"] = this.level;


    return data;
  }


  PushNotification.fromJson(Map<String, dynamic> data) {
    this.createdAt = data["createdAt"].toDate();
    this.title = data["title"];
    this.body = data["body"];
    this.image = data["image"];
    this.userGroup = data["userGroup"];
    this.notificationType = data["notificationType"];
    this.level = data["level"];
  }
}