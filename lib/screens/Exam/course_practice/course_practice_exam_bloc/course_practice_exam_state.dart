part of 'course_practice_exam_bloc.dart';

abstract class CoursePracticeExamState extends Equatable {
  const CoursePracticeExamState();
  @override
  List<Object> get props => [];
}

class CoursePracticeExamInitial extends CoursePracticeExamState {}
class CoursePracticeExamIgnoreState extends CoursePracticeExamState {}
class CoursePracticeExamQuestionsLoadingState extends CoursePracticeExamState {}
class CoursePracticeExamQuestionsLoadedState extends CoursePracticeExamState{
  final List<MCQQuestion> questions;
  CoursePracticeExamQuestionsLoadedState({this.questions});
}
class QuestionsUIReadyState extends CoursePracticeExamState {}
class CoursePracticeExamErrorState extends CoursePracticeExamState {
  final String errorMessage;
  CoursePracticeExamErrorState({this.errorMessage});
}

class CoursePracticeExamResultState extends CoursePracticeExamState{
  final McqExamResultArguments mcqExamResultArguments;
  CoursePracticeExamResultState({@required this.mcqExamResultArguments});
}
