import 'package:flutter/cupertino.dart';
import 'package:prottoy/models/arguments/exam_arguments.dart';
import 'package:prottoy/models/models.dart';

import '../question.dart';

class McqExamResultArguments{
  final int totalQuestion;
  final int totalCorrectAnswer;
  final int totalAnswered;
  final double totalMark;
  final double achieveMark;
  final String timeSpend;
  final ExamArguments examArguments;

  McqExamResultArguments({@required this.examArguments,@required this.totalQuestion,@required this.totalCorrectAnswer,@required this.totalAnswered,@required this.achieveMark,@required this.totalMark,@required this.timeSpend});
}