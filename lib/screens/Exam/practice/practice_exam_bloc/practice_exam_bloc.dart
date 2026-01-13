import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/models/arguments/mcq_exam_result_arguments.dart';
import 'package:prottoy/models/arguments/exam_arguments.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/models/practice_exam_result.dart';
import 'package:prottoy/services/services.dart';

part 'practice_exam_event.dart';
part 'practice_exam_state.dart';

class PracticeExamBloc extends Bloc<PracticeExamEvent, PracticeExamState> {
  PracticeExamBloc() : super(PracticeExamInitial());

  StreamSubscription _subscription;

  @override
  Stream<PracticeExamState> mapEventToState(
    PracticeExamEvent event,
  ) async* {
    print(event);
    yield PracticeExamIgnoreState();
    if(await isInternetConnected()){
      if(event is PracticeExamInItEvent){
        yield PracticeExamQuestionsLoadingState();

        //get questions from db
        await _subscription?.cancel();
        _subscription = PracticeExamServices.getExamQuestions(event.practiceExamArguments)
            .listen((APIResponse<List<MCQQuestion>> apiResponse)=>add(_PracticeExamQuestionReadyEvent(apiResponse: apiResponse)));

      }

      else if(event is _PracticeExamQuestionReadyEvent){
        if(!event.apiResponse.error){
          yield PracticeExamQuestionsLoadedState(questions: event.apiResponse.data);
        }else{
          yield PracticeExamErrorState(errorMessage: 'An Error Occured.');
        }
      }

      else if(event is PracticeExamSubmitEvent){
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
        PracticeExamServices.practiceExamResultSentToDB(PracticeExamResult(subject: event.examArguments.subject.name, level: event.examArguments.level.name, chapters: event.examArguments.selectedChapters,totalQuestion: event.questions.length,totalAnswered: totalAnswered,correctAnswered: totalCorrectAnswer,totalNumber: totalMark,gotNumber: achieveMark,dateTime: DateTime.now()));

        yield PracticeExamResultState(mcqExamResultArguments: McqExamResultArguments(examArguments: event.examArguments,totalQuestion: event.questions.length,totalCorrectAnswer: totalCorrectAnswer, totalAnswered: totalAnswered,totalMark: totalMark,achieveMark: achieveMark,timeSpend: event.timeSpend));

      }
    }else{
      yield PracticeExamErrorState(errorMessage: 'Internet is not Connect');
    }
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
