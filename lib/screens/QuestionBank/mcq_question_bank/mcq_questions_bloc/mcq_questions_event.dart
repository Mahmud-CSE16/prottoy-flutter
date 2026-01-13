part of 'mcq_questions_bloc.dart';

abstract class MCQQuestionsEvent extends Equatable {
  const MCQQuestionsEvent();
  @override
  List<Object> get props => [];
}


class MCQQuestionsInItEvent extends MCQQuestionsEvent{
  final QuestionBankArguments arguments;

  MCQQuestionsInItEvent({this.arguments});

}

class MCQQuestionsIgnoreEvent extends MCQQuestionsEvent{}

class _MCQQuestionsQuestionReadyEvent extends MCQQuestionsEvent{
  final APIResponse<List<MCQQuestion>> apiResponse;
  _MCQQuestionsQuestionReadyEvent({this.apiResponse});
}