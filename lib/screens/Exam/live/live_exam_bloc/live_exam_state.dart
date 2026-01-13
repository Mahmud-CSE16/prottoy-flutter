part of 'live_exam_bloc.dart';

abstract class LiveExamState extends Equatable {
  const LiveExamState();
  @override
  List<Object> get props => [];
}

class LiveExamInitial extends LiveExamState {}
class LiveExamIgnoreState extends LiveExamState {}

class LiveExamErrorState extends LiveExamState {
  final String errorMessage;
  LiveExamErrorState({this.errorMessage});
}


//Live exam page
class LiveQuestionsLoadingState extends LiveExamState {}
class LiveQuestionsLoadedState extends LiveExamState{
  final List<MCQQuestion> questions;
  LiveQuestionsLoadedState({this.questions});
}
class QuestionsUIReadyState extends LiveExamState {}

class LiveExamResultState extends LiveExamState{
  final LiveExamResultArguments liveExamResultArguments;
  LiveExamResultState({@required this.liveExamResultArguments});
}