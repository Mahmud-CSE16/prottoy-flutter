class CollegeAdmissionCourse{
  String id;
  String name;
  int totalTopics;
  int totalVideos;
  double totalHours;
  Map<String,dynamic> tabs;


  CollegeAdmissionCourse({this.id,this.name, this.totalTopics, this.totalVideos,
      this.totalHours, this.tabs});

  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data["name"] = this.name;
    data["totalTopics"] = this.totalTopics;
    data["totalVideos"] = this.totalVideos;
    data["totalHours"] = this.totalHours;
    data["tabs"] = this.tabs;
    return data;
  }


  CollegeAdmissionCourse.fromJson(Map<String, dynamic> data) {
    name = data["name"];
    this.name = data["name"];
    this.totalTopics = data["totalTopics"]==null? 0:data["totalTopics"];
    this.totalVideos = data["totalVideos"]==null? 0:data["totalVideos"];
    this.totalHours = data["totalHours"]==null? 0:data["totalHours"]*1.0;
    this.tabs = data["tabs"];
  }
}