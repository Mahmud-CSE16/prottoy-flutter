class Video{
  String id;
  String vimeoId;
  String name;
  String description;
  String subjectId;
  int chapter;
  bool important;
  String type;
  int ratingCount;
  int commentCount;
  double totalRating;

  Video({this.id,this.vimeoId, this.subjectId, this.name, this.description, this.chapter, this.important, this.type,
      this.ratingCount, this.commentCount, this.totalRating});


  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data["vimeo_id"] = this.vimeoId;
    data["name"] = this.name;
    data["description"] = this.description;
    data["subject"] = this.subjectId;
    data["chapter"] = this.chapter;
    data["important"] = this.important;
    data["type"] = this.type;
    data["ratingCount"] = this.ratingCount;
    data["commentCount"] = this.commentCount;
    data["totalRating"] = this.totalRating;

    return data;
  }


  Video.fromJson(Map<String, dynamic> data) {
    this.vimeoId = data["vimeo_id"];
    this.name = data["name"];
    this.description = data["description"];
    this.subjectId = data["subject"];
    this.chapter = data["chapter"];
    this.important = data["important"];
    this.type = data["type"];
    this.ratingCount = data["ratingCount"]==null? 0 : data["ratingCount"];
    this.commentCount = data["commentCount"]==null? 0 : data["commentCount"];
    this.totalRating = data["totalRating"]==null?0:data["totalRating"]*1.0;
  }

}