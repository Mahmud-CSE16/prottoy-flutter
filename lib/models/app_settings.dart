class AppSettings{
  int freeMonthlyVideoLimit;
  bool isLiveChatActive;
  VersionControl android;
  VersionControl iOS;


  AppSettings({this.freeMonthlyVideoLimit,this.isLiveChatActive,this.android,this.iOS});

  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data["freeMonthlyVideoLimit"] = this.freeMonthlyVideoLimit;
    data["isLiveChatActive"] = this.isLiveChatActive;
    data["versionControlAndroid"] = this.android.toJson();
    data["versionControlIOS"] = this.iOS.toJson();

    return data;
  }


  AppSettings.fromJson(Map<String, dynamic> data) {

    this.freeMonthlyVideoLimit = data["freeMonthlyVideoLimit"]??7;
    this.isLiveChatActive = data["isLiveChatActive"]??true;
    this.android = data["versionControlAndroid"] != null? VersionControl.fromJson(Map<String, dynamic>.from(data["versionControlAndroid"])):null;
    this.iOS = data["versionControlIOS"] != null? VersionControl.fromJson(Map<String, dynamic>.from(data["versionControlIOS"])):null;

  }
}


class VersionControl{

  String version;
  String versionCode;

  VersionControl({this.version,this.versionCode});

  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data["version"] = this.version;
    data["versionCode"] = this.versionCode;
    return data;
  }


  VersionControl.fromJson(Map<String, dynamic> data) {
    version = data["version"];
    versionCode = data["versionCode"];
  }
}