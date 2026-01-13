class LiveExamParticipant{
  String uid;
  double points;
  int rank;
  DateTime dateTime;

  LiveExamParticipant({this.points,this.rank,this.dateTime});

  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data["points"] = this.points;
    data["rank"] = this.rank;
    data["dateTime"] = this.dateTime;

    return data;
  }


  LiveExamParticipant.fromJson(Map<String, dynamic> data) {
    this.points = data["points"]*1.0;
    this.rank = data["rank"];
    this.dateTime = data["dateTime"] !=null ? data["dateTime"].toDate() : null;
  }
}