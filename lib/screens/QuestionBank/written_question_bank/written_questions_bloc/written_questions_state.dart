part of 'written_questions_bloc.dart';

abstract class WrittenQuestionsState extends Equatable {
  const WrittenQuestionsState();
  @override
  List<Object> get props => [];
}

class WrittenQuestionsInitial extends WrittenQuestionsState {}
class WrittenQuestionsIgnoreState extends WrittenQuestionsState {}
class WrittenQuestionsQuestionsLoadingState extends WrittenQuestionsState {}
class WrittenQuestionsQuestionsLoadedState extends WrittenQuestionsState{
  final List<WrittenQuestion> questions;
  WrittenQuestionsQuestionsLoadedState({this.questions});
}
class QuestionsUIReadyState extends WrittenQuestionsState {}
class WrittenQuestionsErrorState extends WrittenQuestionsState {
  final String errorMessage;
  WrittenQuestionsErrorState({this.errorMessage});
}