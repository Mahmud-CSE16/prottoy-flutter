class CommentReply{
  String id;
  String commentId;
  String uid;
  String data;
  String type;
  DateTime timestamp;


  CommentReply({this.commentId, this.uid, this.data, this.type,this.timestamp});

  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data["commentId"] = this.commentId;
    data["uid"] = this.uid;
    data["data"] = this.data;
    data["type"] = this.type;
    data["timestamp"] = this.timestamp;

    return data;
  }


  CommentReply.fromJson(Map<String, dynamic> data) {
    this.commentId = data["commentId"];
    this.uid = data["uid"];
    this.data = data["data"];
    this.type = data["type"];
    this.timestamp = data["timestamp"].toDate();
  }

}