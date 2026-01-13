class Outline{
  String description;
  String videoId;


  Outline({this.description, this.videoId});

  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data["description"] = this.description;
    data["videoId"] = this.videoId;
    return data;
  }


  Outline.fromJson(Map<String, dynamic> data) {
    this.description = data["description"];
    this.videoId = data["videoId"];
  }

}