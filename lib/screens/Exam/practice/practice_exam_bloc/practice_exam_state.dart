part of 'practice_exam_bloc.dart';

abstract class PracticeExamState extends Equatable {
  const PracticeExamState();
  @override
  List<Object> get props => [];
}

class PracticeExamInitial extends PracticeExamState {}
class PracticeExamIgnoreState extends PracticeExamState {}
class PracticeExamQuestionsLoadingState extends PracticeExamState {}
class PracticeExamQuestionsLoadedState extends PracticeExamState{
  final List<MCQQuestion> questions;
  PracticeExamQuestionsLoadedState({this.questions});
}
class QuestionsUIReadyState extends PracticeExamState {}
class PracticeExamErrorState extends PracticeExamState {
  final String errorMessage;
  PracticeExamErrorState({this.errorMessage});
}

class PracticeExamResultState extends PracticeExamState{
  final McqExamResultArguments mcqExamResultArguments;
  PracticeExamResultState({@required this.mcqExamResultArguments});
}
