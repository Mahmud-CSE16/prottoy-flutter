part of 'live_exam_bloc.dart';

abstract class LiveExamEvent extends Equatable {
  const LiveExamEvent();
  @override
  List<Object> get props => [];
}


class LiveExamInItEvent extends LiveExamEvent{
  final List<String> questionList;
  final numberOfQuestions;
  LiveExamInItEvent({this.questionList,@required this.numberOfQuestions});
}

class LiveExamIgnoreEvent extends LiveExamEvent{}

class _LiveExamQuestionReadyEvent extends LiveExamEvent{
  final APIResponse<List<MCQQuestion>> apiResponse;
  _LiveExamQuestionReadyEvent({this.apiResponse});
}

class LiveExamSubmitEvent extends LiveExamEvent{
  final List<MCQQuestion> questions;
  final List<int> answers;
  final LiveExam liveExam;
  final String timeSpend;
  LiveExamSubmitEvent({@required this.liveExam,@required this.questions,@required this.answers, @required this.timeSpend});
}
