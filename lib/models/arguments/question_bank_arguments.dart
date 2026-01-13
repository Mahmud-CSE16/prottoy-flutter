import 'package:flutter/cupertino.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/models/previous_year.dart';

import '../level.dart';

class QuestionBankArguments{
  final SubjectCourse subject;
  final String level;
  final int chapter;
  final PreviousYear previousYear;
  QuestionBankArguments({@required this.subject,@required this.level, this.chapter, this.previousYear});
}