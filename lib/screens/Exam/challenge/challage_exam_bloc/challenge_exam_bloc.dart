import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/models/arguments/exam_arguments.dart';
import 'package:prottoy/models/arguments/mcq_exam_result_arguments.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/singleton/singletons.dart';
import 'package:prottoy/services/services.dart';

part 'challenge_exam_event.dart';
part 'challenge_exam_state.dart';

class ChallengeExamBloc extends Bloc<ChallengeExamEvent, ChallengeExamState> {
  ChallengeExamBloc() : super(ChallengeExamInitial());

  StreamSubscription _subscription;

  @override
  Stream<ChallengeExamState> mapEventToState(
    ChallengeExamEvent event,
  ) async* {
    print(event);
    yield ChallengeExamIgnoreState();
    if(await isInternetConnected()){
      if(event is ChallengeNowEvent){

        yield ChallengeSendingState();

        //get questions from db
        await _subscription?.cancel();
        _subscription = PracticeExamServices.getExamQuestions(event.examArguments)
            .listen((APIResponse<List<MCQQuestion>> apiResponse){

              ChallengeParticipant challengeParticipant1 = ChallengeParticipant(uid: CurrentUserProvider().getUser().uid,totalAnswered: 0,correctAnswered: 0,gotNumber: 0,isTaken:false);
              ChallengeParticipant challengeParticipant2 = ChallengeParticipant(uid: event.opponentUser.uid,totalAnswered: 0,correctAnswered: 0,gotNumber: 0,isTaken:false);
              List<String> participants = [CurrentUserProvider().getUser().uid,event.opponentUser.uid];

              List<String> questionList = [];

              questionList.addAll(apiResponse.data.map((question) => question.id).toList());

              ChallengeExam challengeExam = new ChallengeExam(subject: event.examArguments.subject.name,chapters: event.examArguments.selectedChapters.toList(),level: event.examArguments.level,isAccepted: false,isDenied:false,dateTime: DateTime.now(),participants: participants,participant1:challengeParticipant1,participant2: challengeParticipant2,questionList:questionList);
              //unique document id
              String id = FirebaseInstance().firestore.collection("ExamOrQuiz/Results/Challenges").doc().id;
              challengeExam.id = id;

              if(apiResponse.error){
                return add(_ChallengeNowEvent(error: true,challengeExam: null));
              }else{
                return add(_ChallengeNowEvent(challengeExam: challengeExam));
              }
        });
      }

      else if(event is _ChallengeNowEvent){
        if(event.error){
          yield ChallengeExamErrorState(errorMessage: 'An Error Occurred.');
        }else{
          bool isChallengeSent = await ChallengeExamServices.challengeSentToDB(event.challengeExam);
          if(isChallengeSent){
            yield ChallengeSentState(challengeExam: event.challengeExam);
          }else{
            yield ChallengeExamErrorState(errorMessage: 'An Error Occurred.');
          }
        }
      }

      else if(event is ChallengeExamInItEvent){
        yield ChallengeQuestionsLoadingState();

        //get questions from db
        await _subscription?.cancel();
        _subscription = ChallengeExamServices.getExamQuestions(event.questionList)
            .listen((APIResponse<List<MCQQuestion>> apiResponse)=>add(_ChallengeExamQuestionReadyEvent(apiResponse: apiResponse)));
      }

      else if(event is _ChallengeExamQuestionReadyEvent){
        if(!event.apiResponse.error){
          yield ChallengeQuestionsLoadedState(questions: event.apiResponse.data);
        }else{
          yield ChallengeExamErrorState(errorMessage: 'An Error Occurred.');
        }
      }

      else if(event is ChallengeExamSubmitEvent){
        int totalCorrectAnswer=0;
        int totalAnswered = 0;

        print(event.questions.length);
        print(event.answers.length);

        for(int i=0;i<event.questions.length;i++){
          if(event.answers[i]!=0){
            totalAnswered++;
          }
          if(event.questions[i].answer == event.answers[i]){
            totalCorrectAnswer++;
          }
        }

        double singleMark = event.examArguments.level.positiveMarks;
        double negativeMark = event.examArguments.level.negativeMarks;

        double totalMark = event.questions.length * singleMark;
        double achieveMark = totalCorrectAnswer * singleMark - (totalAnswered-totalCorrectAnswer)*negativeMark;

        //result sent to db
        ChallengeExamServices.challengeUpdateToDB(event.challengeExam,ChallengeParticipant(uid: CurrentUserProvider().getUser().uid,totalAnswered: totalAnswered,correctAnswered: totalCorrectAnswer,gotNumber: achieveMark,isTaken: true));

        yield ChallengeExamResultState(mcqExamResultArguments: McqExamResultArguments(examArguments: event.examArguments,totalQuestion: event.questions.length,totalCorrectAnswer: totalCorrectAnswer, totalAnswered: totalAnswered,totalMark: totalMark,achieveMark: achieveMark,timeSpend: event.timeSpend));

      }
    }else{
      yield ChallengeExamErrorState(errorMessage: 'Internet is not Connect');
    }
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
