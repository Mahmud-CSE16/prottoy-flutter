part of 'challenge_exam_bloc.dart';

abstract class ChallengeExamEvent extends Equatable {
  const ChallengeExamEvent();
  @override
  List<Object> get props => [];
}


class ChallengeExamInItEvent extends ChallengeExamEvent{
  final List<String> questionList;
  ChallengeExamInItEvent({this.questionList});
}

class ChallengeExamIgnoreEvent extends ChallengeExamEvent{}

class _ChallengeExamQuestionReadyEvent extends ChallengeExamEvent{
  final APIResponse<List<MCQQuestion>> apiResponse;
  _ChallengeExamQuestionReadyEvent({this.apiResponse});
}

class ChallengeExamSubmitEvent extends ChallengeExamEvent{
  final ChallengeExam challengeExam;
  final List<MCQQuestion> questions;
  final List<int> answers;
  final ExamArguments examArguments;
  final String timeSpend;
  ChallengeExamSubmitEvent({@required this.challengeExam,@required this.examArguments,@required this.questions,@required this.answers, @required this.timeSpend});
}


class ChallengeNowEvent extends ChallengeExamEvent{
  final ExamArguments examArguments;
  final AppUser opponentUser;

  ChallengeNowEvent({@required this.examArguments, @required this.opponentUser});
}

class _ChallengeNowEvent extends ChallengeExamEvent{
  final ChallengeExam challengeExam;
  final bool error;

  _ChallengeNowEvent({@required this.challengeExam,this.error=false});
}
