import 'package:flutter/cupertino.dart';
import 'package:prottoy/models/models.dart';

import '../level.dart';

class CourseExamArguments{
  final SubjectCourse subject;
  final Set<int> selectedChapters;
  final Level level;
  final List<String> questions;
  CourseExamArguments({@required this.subject,@required this.selectedChapters,@required this.level,@required this.questions});
}