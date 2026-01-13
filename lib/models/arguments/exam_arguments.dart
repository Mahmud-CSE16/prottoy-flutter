import 'package:flutter/cupertino.dart';
import 'package:prottoy/models/models.dart';

import '../level.dart';

class ExamArguments{
  final SubjectCourse subject;
  final Set<int> selectedChapters;
  final Level level;
  ExamArguments({@required this.subject,@required this.selectedChapters,@required this.level});
}