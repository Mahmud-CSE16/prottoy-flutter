class AskQuestion{

  String id;
  String questionBy;
  String questionTakenBy;
  String questionText;
  String questionImg;
  String questionType;
  String level;
  DateTime createdAt;
  DateTime updatedAt;
  DateTime userSeenAt;
  DateTime lastReplyFromUser;
  DateTime lastReplyFromSupport;
  List<QuestionReply> replies;
  String reportedNote;
  String status;


  AskQuestion({
      this.id,
      this.questionBy,
      this.questionTakenBy,
      this.questionText,
      this.questionImg,
      this.questionType,
      this.level,
      this.createdAt,
      this.updatedAt,
      this.userSeenAt,
      this.lastReplyFromUser,
      this.lastReplyFromSupport,
      this.replies,
      this.reportedNote,
      this.status});

  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data["questionBy"] = this.questionBy;
    data["questionTakenBy"] = this.questionTakenBy;
    data["questionText"] = this.questionText;
    data["questionImg"] = this.questionImg;
    data["questionType"] = this.questionType;
    data["level"] = this.level;
    data["createdAt"] = this.createdAt;
    data["updatedAt"] = this.updatedAt;
    data["userSeenAt"] = this.userSeenAt;
    data["lastReplyFromUser"] = this.lastReplyFromUser;
    data["lastReplyFromSupport"] = this.lastReplyFromSupport;

    if(this.replies!=null) {
      data["replies"] = this.replies.map((e) => e.toJson()).toList();
    }

    data["reportedNote"] = this.reportedNote;
    data["status"] = this.status;



    return data;
  }


  AskQuestion.fromJson(Map<String, dynamic> data) {

    this.questionBy = data["questionBy"];
    this.questionTakenBy = data["questionTakenBy"];
    this.questionText = data["questionText"];
    this.questionImg = data["questionImg"];
    this.questionType = data["questionType"];
    this.level = data["level"];
    this.createdAt = data["createdAt"]!=null? data["createdAt"].toDate() : null;
    this.updatedAt = data["updatedAt"]!=null? data["updatedAt"].toDate() : null;
    this.userSeenAt = data["userSeenAt"]!=null? data["userSeenAt"].toDate() : null;
    this.lastReplyFromUser = data["lastReplyFromUser"]!=null? data["lastReplyFromUser"].toDate() : null;
    this.lastReplyFromSupport = data["lastReplyFromSupport"]!=null? data["lastReplyFromSupport"].toDate() : null;


    if (data["replies"] != null && data["replies"].isNotEmpty) {
      replies = [];
      data["replies"].forEach((v) {
        replies.add(new QuestionReply.fromJson(v));
      });
    }

    this.reportedNote = data["reportedNote"];
    this.status = data["status"];
  }
}



//QuestionReply
class QuestionReply{

  String repliedBy;
  String data;
  String type;
  DateTime dateTime;

  QuestionReply({this.repliedBy,this.dateTime,this.data,this.type});

  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data["repliedBy"] = this.repliedBy;
    data["data"] = this.data;
    data["type"] = this.type;
    data["timestamp"] = this.dateTime;

    return data;
  }


  QuestionReply.fromJson(Map<String, dynamic> data) {
    this.repliedBy = data["repliedBy"];
    this.data = data["data"];
    this.type = data["type"];
    this.dateTime = data["timestamp"].toDate();
  }
}