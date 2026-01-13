class MCQQuestion {
  String id;
  TextAndImage questionBody;
  TextAndImage option1;
  TextAndImage option2;
  TextAndImage option3;
  TextAndImage option4;
  TextAndImage option5;
  TextAndImage solution;
  int answer;
  List<dynamic> previousYears;
  bool isReported;

  MCQQuestion(
      {this.questionBody,
      this.option1,
      this.option2,
      this.option3,
      this.option4,
      this.option5,
      this.solution,
      this.answer,
      this.previousYears,
      this.isReported});


  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['questionBody'] = this.questionBody!=null? this.questionBody.toJson():null;
    data['option1'] = this.option1!=null? this.option1.toJson() : null;
    data['option1'] = this.option2!=null? this.option2.toJson() : null;
    data['option3'] = this.option3!=null? this.option3.toJson() : null;
    data['option4'] = this.option4!=null? this.option4.toJson() : null;
    data['option5'] = this.option5!=null? this.option5.toJson() : null;
    data['solution'] = this.solution!=null? this.solution.toJson() : null;
    data['answer'] = this.answer;
    data['previousYears'] = this.previousYears;
    data['isReported'] = this.isReported;
    return data;
  }

  MCQQuestion.fromJson(Map<String, dynamic> json) {
    questionBody = json['questionBody'] != null? TextAndImage.fromJson(json['questionBody']):null;
    option1 = json['option1'] != null? TextAndImage.fromJson(json['option1']) : null;
    option2 = json['option2'] != null? TextAndImage.fromJson(json['option2']) : null;
    option3 = json['option3'] != null? TextAndImage.fromJson(json['option3']) : null;
    option4 = json['option4'] != null? TextAndImage.fromJson(json['option4']) : null;
    option5 = json['option5'] != null? TextAndImage.fromJson(json['option5']) : null;
    solution = json['solution'] != null? TextAndImage.fromJson(json['solution']) : null;
    answer = json['answer'];
    previousYears = json['previousYears'];
    isReported = json['isReported'] == null ? false : json['isReported'];
  }
}



class WrittenQuestion{
  String id;
  TextAndImage question;
  TextAndImage solution;
  List<dynamic> previousYears;
  bool isReported;

  WrittenQuestion({
        this.question,
        this.solution,
        this.previousYears,
        this.isReported,
  });


  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['question'] = this.question!=null? this.question.toJson():null;
    data['solution'] = this.solution!=null? this.solution.toJson() : null;
    data['previousYears'] = this.previousYears;
    data['isReported'] = this.isReported;
    return data;
  }

  WrittenQuestion.fromJson(Map<String, dynamic> json) {
    question = json['question'] != null? TextAndImage.fromJson(json['question']):null;
    solution = json['solution'] != null? TextAndImage.fromJson(json['solution']) : null;
    previousYears = json['previousYears'];
    isReported = json['isReported'] == null ? false : json['isReported'];
  }
}


class TextAndImage{
  String text;
  String img;

  TextAndImage({this.text,this.img});


  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['text'] = this.text;
    data['img'] = this.img;
    return data;
  }

  TextAndImage.fromJson(Map<String, dynamic> json) {
    text = json["text"];
    img = json["img"];
  }
}