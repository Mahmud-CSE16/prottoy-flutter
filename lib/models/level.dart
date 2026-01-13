class Level{
  String name;
  int numberOfQuestions;
  double negativeMarks;
  double positiveMarks;
  double timeForEachQuestionInMinute;

  Level({this.name, this.numberOfQuestions, this.negativeMarks,
      this.positiveMarks, this.timeForEachQuestionInMinute});


  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data["name"] = this.name;
    data["numberOfQuestions"] = this.numberOfQuestions;
    data["negativeMarks"] = this.negativeMarks;
    data["positiveMarks"] = this.positiveMarks;
    data["timeForEachQuestionInMinute"] = this.timeForEachQuestionInMinute;
    return data;
  }


  Level.fromJson(Map<String, dynamic> data) {
    name = data["name"];
    numberOfQuestions = data["numberOfQuestions"].round();
    negativeMarks = data["negativeMarks"]*1.0;
    positiveMarks = data["positiveMarks"]*1.0;
    timeForEachQuestionInMinute = data["timeForEachQuestionInMinute"]*1.0;
  }
}