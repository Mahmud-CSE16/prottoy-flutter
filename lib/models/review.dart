class Review{
  String id;
  String videoID;
  String uid;
  String data;
  String type;
  List<dynamic> repliedUsers;
  int replyCount;
  double rating;
  DateTime timestamp;


  Review({this.videoID, this.uid, this.data, this.type,
      this.repliedUsers, this.replyCount, this.rating, this.timestamp});

  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data["videoID"] = this.videoID;
    data["uid"] = this.uid;
    data["data"] = this.data;
    data["type"] = this.type;
    data["repliedUsers"] = this.repliedUsers;
    data["replyCount"] = this.replyCount;
    data["rating"] = this.rating;
    data["timestamp"] = this.timestamp;

    return data;
  }


  Review.fromJson(Map<String, dynamic> data) {
    this.videoID = data["videoID"];
    this.uid = data["uid"];
    this.data = data["data"];
    this.type = data["type"];
    this.repliedUsers = data["repliedUsers"];
    this.replyCount = data["replyCount"];
    this.rating = data["rating"]!=null? data["rating"]*1.0 : 0;
    this.timestamp = data["timestamp"].toDate();
  }

}