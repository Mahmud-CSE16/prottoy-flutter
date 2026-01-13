part of 'course_practice_exam_bloc.dart';

abstract class CoursePracticeExamEvent extends Equatable {
  const CoursePracticeExamEvent();
  @override
  List<Object> get props => [];
}


class CoursePracticeExamInItEvent extends CoursePracticeExamEvent{
  final CourseExamArguments courseExamArguments;
  CoursePracticeExamInItEvent({this.courseExamArguments});
}

class CoursePracticeExamIgnoreEvent extends CoursePracticeExamEvent{}

class _CoursePracticeExamQuestionReadyEvent extends CoursePracticeExamEvent{
  final APIResponse<List<MCQQuestion>> apiResponse;
  _CoursePracticeExamQuestionReadyEvent({this.apiResponse});
}

class CoursePracticeExamSubmitEvent extends CoursePracticeExamEvent{
  final List<MCQQuestion> questions;
  final List<int> answers;
  final CourseExamArguments examArguments;
  final String timeSpend;
  CoursePracticeExamSubmitEvent({@required this.examArguments,@required this.questions,@required this.answers, @required this.timeSpend});
}
