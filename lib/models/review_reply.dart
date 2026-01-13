class ReviewReply{
  String id;
  String reviewId;
  String uid;
  String data;
  String type;
  DateTime timestamp;


  ReviewReply({this.reviewId, this.uid, this.data, this.type,this.timestamp});

  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data["reviewId"] = this.reviewId;
    data["uid"] = this.uid;
    data["data"] = this.data;
    data["type"] = this.type;
    data["timestamp"] = this.timestamp;

    return data;
  }


  ReviewReply.fromJson(Map<String, dynamic> data) {
    this.reviewId = data["reviewId"];
    this.uid = data["uid"];
    this.data = data["data"];
    this.type = data["type"];
    this.timestamp = data["timestamp"].toDate();
  }

}