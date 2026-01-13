import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/models/arguments/live_exam_result_arguments.dart';
import 'package:prottoy/models/live_exam_result.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/services/live_exam_services.dart';

part 'live_exam_event.dart';
part 'live_exam_state.dart';

class LiveExamBloc extends Bloc<LiveExamEvent, LiveExamState> {
  LiveExamBloc() : super(LiveExamInitial());

  StreamSubscription _subscription;

  @override
  Stream<LiveExamState> mapEventToState(
    LiveExamEvent event,
  ) async* {
    print(event);
    yield LiveExamIgnoreState();
    if(await isInternetConnected()){
      if(event is LiveExamInItEvent){
        yield LiveQuestionsLoadingState();

        //get questions from db
        await _subscription?.cancel();
        _subscription = LiveExamServices.getExamQuestions(event.questionList,event.numberOfQuestions)
            .listen((APIResponse<List<MCQQuestion>> apiResponse)=>add(_LiveExamQuestionReadyEvent(apiResponse: apiResponse)));
      }

      else if(event is _LiveExamQuestionReadyEvent){
        if(!event.apiResponse.error){
          yield LiveQuestionsLoadedState(questions: event.apiResponse.data);
        }else{
          yield LiveExamErrorState(errorMessage: 'An Error Occurred.');
        }
      }

      else if(event is LiveExamSubmitEvent){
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

        double singleMark = event.liveExam.positiveMarks;
        double negativeMark = event.liveExam.negativeMarks;

        double totalMark = event.questions.length * singleMark;
        double achieveMark = totalCorrectAnswer * singleMark - (totalAnswered-totalCorrectAnswer)*negativeMark;

        //result sent to db
        LiveExamServices.liveExamResultSentToDB(LiveExamResult(id: event.liveExam.id,title: event.liveExam.title, subTitle: event.liveExam.subTitle,level: event.liveExam.level,totalQuestion: event.questions.length,totalAnswered: totalAnswered,correctAnswered: totalCorrectAnswer,totalNumber: totalMark,gotNumber: achieveMark,dateTime: DateTime.now()));

        yield LiveExamResultState(liveExamResultArguments: LiveExamResultArguments(liveExam: event.liveExam,totalQuestion: event.questions.length,totalCorrectAnswer: totalCorrectAnswer, totalAnswered: totalAnswered,totalMark: totalMark,achieveMark: achieveMark,timeSpend: event.timeSpend));

      }
    }else{
      yield LiveExamErrorState(errorMessage: 'Internet is not Connect');
    }
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
