part of 'challenge_exam_bloc.dart';

abstract class ChallengeExamState extends Equatable {
  const ChallengeExamState();
  @override
  List<Object> get props => [];
}

class ChallengeExamInitial extends ChallengeExamState {}
class ChallengeExamIgnoreState extends ChallengeExamState {}

class ChallengeExamErrorState extends ChallengeExamState {
  final String errorMessage;
  ChallengeExamErrorState({this.errorMessage});
}

//challenge page
class ChallengeSendingState extends ChallengeExamState{}
class ChallengeSentState extends ChallengeExamState{
  final ChallengeExam challengeExam;
  ChallengeSentState({this.challengeExam});
}

//challenge exam page
class ChallengeQuestionsLoadingState extends ChallengeExamState {}
class ChallengeQuestionsLoadedState extends ChallengeExamState{
  final List<MCQQuestion> questions;
  ChallengeQuestionsLoadedState({this.questions});
}
class QuestionsUIReadyState extends ChallengeExamState {}

class ChallengeExamResultState extends ChallengeExamState{
  final McqExamResultArguments mcqExamResultArguments;
  ChallengeExamResultState({@required this.mcqExamResultArguments});
}