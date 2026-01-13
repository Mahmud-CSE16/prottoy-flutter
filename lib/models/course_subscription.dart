class CourseSubscription{
  String id;
  String courseId;
  String subjectId;
  String level;
  String name;
  String img;
  String bannerImg;
  int serial;
  double priceMonthly;
  double discountPrice;
  double priceHalfYearly;
  double priceYearly;
  String courseType;
  String categoryId;
  String categoryName;
  String descriptionShort;
  String descriptionOne;
  String descriptionTwo;
  String descriptionThree;
  String descriptionHowTo;
  String notice;
  List<dynamic> highlights;
  List<dynamic> instructors;
  bool isActive;
  bool isFeature;
  bool isOfflineActive;
  List<OfflineCenterZone> offlineCenterZones;
  List<OfflineInfo> offlineInfos;



  CourseSubscription({
      this.id,
      this.courseId,
      this.subjectId,
      this.level,
      this.name,
      this.img,
      this.serial,
      this.priceMonthly,
      this.discountPrice,
      this.priceHalfYearly,
      this.priceYearly,
      this.categoryId,
      this.courseType,
      this.categoryName,
      this.descriptionShort,
      this.descriptionOne,
      this.descriptionTwo,
      this.descriptionThree,
      this.descriptionHowTo,
      this.notice,
      this.highlights,
      this.instructors,
      this.isActive,
      this.isFeature,
      this.bannerImg,
      this.isOfflineActive,
      this.offlineCenterZones,
      this.offlineInfos});

  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data["courseId"] = this.courseId;
    data["subjectId"] = this.subjectId;
    data["level"] = this.level;
    data["name"] = this.name;
    data["img"] = this.img;
    data["bannerImg"] = this.bannerImg;
    data["serial"] = this.serial;
    data["priceMonthly"] = this.priceMonthly;
    data["discountPrice"] = this.discountPrice;
    data["priceHalfYearly"] = this.priceHalfYearly;
    data["priceYearly"] = this.priceYearly;
    data["courseType"] = this.courseType;
    data["categoryId"] = this.categoryId;
    data["categoryName"] = this.categoryName;
    data["descriptionShort"] = this.descriptionShort;
    data["descriptionOne"] = this.descriptionOne;
    data["descriptionTwo"] = this.descriptionTwo;
    data["descriptionThree"] = this.descriptionThree;
    data["descriptionHowTo"] = this.descriptionHowTo;
    data["notice"] = this.notice;
    data["highlights"] = this.highlights;
    data["instructors"] = this.instructors;
    data["isActive"] = this.isActive??false;
    data["isFeature"] = this.isFeature??false;
    data["isOfflineActive"] = this.isOfflineActive??false;

    if(this.offlineCenterZones!=null) {
      data["offlineCenterZone"] = this.offlineCenterZones.map((e) => e.toJson()).toList();
    }

    if(this.offlineInfos!=null) {
      data["offlineInfos"] = this.offlineInfos.map((e) => e.toJson()).toList();
    }

    return data;
  }


  CourseSubscription.fromJson(Map<String, dynamic> data) {
    this.courseId = data["courseId"];
    this.subjectId = data["subjectId"];
    this.level = data["level"];
    this.name = data["name"];
    this.img = data["img"];
    this.bannerImg = data["bannerImg"];
    this.serial = data["serial"];
    this.priceMonthly = data["priceMonthly"]!=null? data["priceMonthly"]*1.0 :0;
    this.discountPrice = data["discountPrice"]!=null? data["discountPrice"]*1.0 :0;
    this.priceHalfYearly = data["priceHalfYearly"]!=null? data["priceHalfYearly"]*1.0 :0;
    this.priceYearly = data["priceYearly"]!=null? data["priceYearly"]*1.0 :0;
    this.courseType = data["courseType"]??"Single";
    this.categoryId = data["categoryId"];
    this.categoryName = data["categoryName"];
    this.descriptionShort = data["descriptionShort"];
    this.descriptionOne = data["descriptionOne"];
    this.descriptionTwo = data["descriptionTwo"];
    this.descriptionThree = data["descriptionThree"];
    this.descriptionHowTo = data["descriptionHowTo"];
    this.notice = data["notice"];
    this.highlights = data["highlights"] ;
    this.instructors = data["instructors"];
    this.isActive = data["isActive"]??false;
    this.isFeature = data["isFeature"]??false;
    this.isOfflineActive = data["isOfflineActive"]??false;

    offlineCenterZones = <OfflineCenterZone>[];
    if (data["offlineCenterZone"] != null && data["offlineCenterZone"].isNotEmpty) {
      data["offlineCenterZone"].forEach((v) {
        offlineCenterZones.add(new OfflineCenterZone.fromJson(v));
      });
    }

    offlineInfos = <OfflineInfo>[];
    if (data["offlineInfos"] != null && data["offlineInfos"].isNotEmpty) {
      data["offlineInfos"].forEach((v) {
        offlineInfos.add(new OfflineInfo.fromJson(v));
      });
    }
  }
}


class OfflineCenterZone{
  String zoneName;
  List<OfflineCenter> centers;

  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data["zoneName"] = this.zoneName;
    if(this.centers!=null) {
      data["centers"] = this.centers.map((e) => e.toJson()).toList();
    }
    return data;
  }


  OfflineCenterZone.fromJson(Map<String, dynamic> data) {
    zoneName = data["zoneName"];
    centers = <OfflineCenter>[];
    if (data["centers"] != null && data["centers"].isNotEmpty) {
      data["centers"].forEach((v) {
        centers.add(new OfflineCenter.fromJson(v));
      });
    }
  }
}



class OfflineCenter{
  String name;
  String address;
  String phone;

  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data["name"] = this.name;
    data["address"] = this.address;
    data["phone"] = this.phone;
    return data;
  }


  OfflineCenter.fromJson(Map<String, dynamic> data) {

    name = data["name"];
    address = data["address"];
    phone = data["phone"];
  }
}


class OfflineInfo{
  String title;
  String description;

  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data["title"] = this.title;
    data["description"] = this.description;
    return data;
  }


  OfflineInfo.fromJson(Map<String, dynamic> data) {

    title = data["title"];
    description = data["description"];
  }
}