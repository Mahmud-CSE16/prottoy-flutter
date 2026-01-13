import 'package:flutter/cupertino.dart';
import 'package:prottoy/models/arguments/exam_arguments.dart';
import 'package:prottoy/models/models.dart';

import '../question.dart';

class LiveExamResultArguments{
  final int totalQuestion;
  final int totalCorrectAnswer;
  final int totalAnswered;
  final double totalMark;
  final double achieveMark;
  final String timeSpend;
  final LiveExam liveExam;

  LiveExamResultArguments({@required this.liveExam,@required this.totalQuestion,@required this.totalCorrectAnswer,@required this.totalAnswered,@required this.achieveMark,@required this.totalMark,@required this.timeSpend});
}