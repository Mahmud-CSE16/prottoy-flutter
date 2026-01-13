part of 'written_questions_bloc.dart';

abstract class WrittenQuestionsEvent extends Equatable {
  const WrittenQuestionsEvent();
  @override
  List<Object> get props => [];
}


class WrittenQuestionsInItEvent extends WrittenQuestionsEvent{
  final QuestionBankArguments arguments;

  WrittenQuestionsInItEvent({this.arguments});

}

class WrittenQuestionsIgnoreEvent extends WrittenQuestionsEvent{}

class _WrittenQuestionsQuestionReadyEvent extends WrittenQuestionsEvent{
  final APIResponse<List<WrittenQuestion>> apiResponse;
  _WrittenQuestionsQuestionReadyEvent({this.apiResponse});
}