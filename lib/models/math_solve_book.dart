class MathSolveBook{
  String id;
  String name;
  List<Lesson> lessons;


  MathSolveBook({this.name, this.lessons});

  bool operator ==(dynamic other) => this.name == other.title;


  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data["name"] = this.name;
    if(this.lessons!=null) {
      data["lessons"] = this.lessons.map((e) => e.toJson()).toList();
    }
    return data;
  }


  MathSolveBook.fromJson(Map<String, dynamic> data) {
    this.name = data["name"];
    lessons = <Lesson>[];
    if (data["lessons"] != null && data["lessons"].isNotEmpty) {
      data["lessons"].forEach((v) {
        lessons.add(new Lesson.fromJson(v));
      });
    }
  }

  @override
  // TODO: implement hashCode
  int get hashCode => super.hashCode;

}



class Lesson{
  String name;
  int serialNumber;
  List<LessonVideo> videos;

  Lesson(this.name, this.serialNumber, this.videos);

  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data["name"] = this.name;
    data["serialNumber"] = this.serialNumber;
    if(this.videos!=null) {
      data["videos"] = this.videos.map((e) => e.toJson()).toList();
    }
    return data;
  }


  Lesson.fromJson(Map<String, dynamic> data) {
    this.name = data["name"];
    //print("SerialNumber: ${data["serialNumber"]}");
    this.serialNumber = data["serialNumber"] == null? 0:data["serialNumber"];
    videos = <LessonVideo>[];
    if (data["videos"] != null) {
      data["videos"].forEach((v) {
        videos.add(new LessonVideo.fromJson(v));
      });
    }
  }
}


class LessonVideo{
  String name;
  String videoID;


  LessonVideo(this.name, this.videoID);

  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data["name"] = this.name;
    data["videoID"] = this.videoID;
    return data;
  }


  LessonVideo.fromJson(Map<String, dynamic> data) {
    this.name = data["name"];
    this.videoID = data["videoID"];
  }
}