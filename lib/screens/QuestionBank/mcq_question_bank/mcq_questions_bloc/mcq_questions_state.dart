part of 'mcq_questions_bloc.dart';

abstract class MCQQuestionsState extends Equatable {
  const MCQQuestionsState();
  @override
  List<Object> get props => [];
}

class MCQQuestionsInitial extends MCQQuestionsState {}
class MCQQuestionsIgnoreState extends MCQQuestionsState {}
class MCQQuestionsQuestionsLoadingState extends MCQQuestionsState {}
class MCQQuestionsQuestionsLoadedState extends MCQQuestionsState{
  final List<MCQQuestion> questions;
  MCQQuestionsQuestionsLoadedState({this.questions});
}
class QuestionsUIReadyState extends MCQQuestionsState {}
class MCQQuestionsErrorState extends MCQQuestionsState {
  final String errorMessage;
  MCQQuestionsErrorState({this.errorMessage});
}