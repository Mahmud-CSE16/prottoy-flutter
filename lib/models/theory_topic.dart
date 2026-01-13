class TheoryTopic{
  String id;
  String name;
  int serialNumber;

  List<dynamic> questions;
  List<dynamic> videos;
  List<LectureSheet> lectureSheets;
  List<Link> links;

  TheoryTopic({this.name, this.serialNumber, this.questions, this.videos});

  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data["name"] = this.name;
    data["serialNumber"] = this.serialNumber;
    data["questions"] = this.questions;
    data["videos"] = this.videos;
    if(this.lectureSheets!=null) {
      data["links"] = this.lectureSheets.map((e) => e.toJson()).toList();
    }
    if(this.lectureSheets!=null) {
      data["links"] = this.links.map((e) => e.toJson()).toList();
    }
    return data;
  }


  TheoryTopic.fromJson(Map<String, dynamic> data) {
    this.name = data["name"];
    this.serialNumber = data["serialNumber"];
    this.questions = data["questions"];
    this.videos = data["videos"];

    lectureSheets = [];
    if (data["lectureSheets"] != null) {
      data["lectureSheets"].forEach((v) {
        lectureSheets.add(new LectureSheet.fromJson(v));
      });
    }

    links = [];
    if (data["links"] != null) {
      data["links"].forEach((v) {
        links.add(new Link.fromJson(v));
      });
    }
  }


}



class LectureSheet{
  String title;
  String link;


  LectureSheet(this.title, this.link);

  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data["title"] = this.title;
    data["link"] = this.link;
    return data;
  }


  LectureSheet.fromJson(Map<String, dynamic> data) {
    this.title = data["title"];
    this.link = data["link"];
  }
}

class Link{
  String title;
  String link;


  Link(this.title, this.link);

  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data["title"] = this.title;
    data["link"] = this.link;
    return data;
  }


  Link.fromJson(Map<String, dynamic> data) {
    this.title = data["title"];
    this.link = data["link"];
  }
}