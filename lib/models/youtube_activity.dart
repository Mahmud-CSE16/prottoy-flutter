class YoutubeVideo{

  int serialNumber;
  DateTime date;
  String title;
  String description;
  String videoId;


  YoutubeVideo({this.serialNumber,this.date, this.title, this.description, this.videoId});

  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();


    data["serialNumber"] = this.serialNumber;
    data["date"] = this.date;
    data["title"] = this.title;
    data["description"] = this.description;
    data["videoId"] = this.videoId;


    return data;
  }


  YoutubeVideo.fromJson(Map<String, dynamic> data) {
    this.serialNumber = data["serialNumber"];
    this.date = data["date"].toDate();
    this.title = data["title"];
    this.description = data["description"];
    this.videoId = data["videoId"];
  }
}