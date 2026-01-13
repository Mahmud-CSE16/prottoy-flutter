part of 'practice_exam_bloc.dart';

abstract class PracticeExamEvent extends Equatable {
  const PracticeExamEvent();
  @override
  List<Object> get props => [];
}


class PracticeExamInItEvent extends PracticeExamEvent{
  final ExamArguments practiceExamArguments;
  PracticeExamInItEvent({this.practiceExamArguments});
}

class PracticeExamIgnoreEvent extends PracticeExamEvent{}

class _PracticeExamQuestionReadyEvent extends PracticeExamEvent{
  final APIResponse<List<MCQQuestion>> apiResponse;
  _PracticeExamQuestionReadyEvent({this.apiResponse});
}

class PracticeExamSubmitEvent extends PracticeExamEvent{
  final List<MCQQuestion> questions;
  final List<int> answers;
  final ExamArguments examArguments;
  final String timeSpend;
  PracticeExamSubmitEvent({@required this.examArguments,@required this.questions,@required this.answers, @required this.timeSpend});
}
