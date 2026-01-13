class LiveExam{
  String id;
  String title;
  String subTitle;
  String level;
  bool isPublished;
  int numberOfQuestions;
  double positiveMarks;
  double negativeMarks;
  double timeInMinutesForEachQuestion;
  DateTime startAt;
  DateTime endAt;
  List<String> questionList;
  List<String> videos;
  bool isPremium;
  String solutionPdfLink;

  LiveExam({
      this.id,
      this.title,
      this.subTitle,
      this.level,
      this.isPublished,
      this.numberOfQuestions,
      this.positiveMarks,
      this.negativeMarks,
      this.timeInMinutesForEachQuestion,
      this.startAt,
      this.endAt,
      this.questionList,
      this.videos,
      this.isPremium,
      this.solutionPdfLink});

  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data["title"] = this.title;
    data["subTitle"] = this.subTitle;
    data["level"] = this.level;
    data["isPublished"] = this.isPublished;
    data["numberOfQuestions"] = this.numberOfQuestions;
    data["positiveMarks"] = this.positiveMarks;
    data["negativeMarks"] = this.negativeMarks;
    data["timeInMinutesForEachQuestion"] = this.timeInMinutesForEachQuestion;
    data["startAt"] = this.startAt;
    data["endAt"] = this.endAt;
    data["questionList"] = this.questionList;
    data["videos"] = this.videos;
    data["isPremium"] = this.isPremium;
    data["solutionPdfLink"] = this.solutionPdfLink;
    return data;
  }


  LiveExam.fromJson(Map<String, dynamic> data){
    this.title = data["title"];
    this.subTitle = data["subTitle"];
    this.level = data["level"];
    this.isPublished = data["isPublished"];
    this.numberOfQuestions = data["numberOfQuestions"];
    this.positiveMarks = data["positiveMarks"]*1.0;
    this.negativeMarks = data["negativeMarks"]*1.0;
    this.timeInMinutesForEachQuestion = data["timeInMinutesForEachQuestion"]*1.0;
    this.startAt = data["startAt"]!=null? data["startAt"].toDate():null;
    this.endAt =data["endAt"]!=null? data["endAt"].toDate():null;
    this.questionList = data["questionList"]!=null? List<String>.from(data["questionList"].map((value) => value)).toList():[];
    this.videos = data["videos"]!=null? List<String>.from(data["videos"].map((value) => value)).toList():[];
    this.isPremium =data["isPremium"]!=null? data["isPremium"]:false;
    this.solutionPdfLink =data["solutionPdfLink"];
  }

}