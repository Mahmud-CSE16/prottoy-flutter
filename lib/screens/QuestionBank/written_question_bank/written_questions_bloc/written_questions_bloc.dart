import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/models/arguments/question_bank_arguments.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/services/services.dart';

part 'written_questions_event.dart';
part 'written_questions_state.dart';

class WrittenQuestionsBloc extends Bloc<WrittenQuestionsEvent, WrittenQuestionsState> {
  WrittenQuestionsBloc() : super(WrittenQuestionsInitial());

  StreamSubscription _subscription;

  @override
  Stream<WrittenQuestionsState> mapEventToState(
    WrittenQuestionsEvent event,
  ) async* {
    print(event);
    yield WrittenQuestionsIgnoreState();
    if(await isInternetConnected()) {
      if (event is WrittenQuestionsInItEvent) {
        yield WrittenQuestionsQuestionsLoadingState();

        //get questions from db
        await _subscription?.cancel();
        _subscription = QuestionBankServices.getWrittenQuestions(event.arguments)
            .listen((APIResponse<List<WrittenQuestion>> apiResponse) =>
            add(_WrittenQuestionsQuestionReadyEvent(apiResponse: apiResponse)));
      }

      else if (event is _WrittenQuestionsQuestionReadyEvent) {
        if (event.apiResponse != null && !event.apiResponse.error) {
          yield WrittenQuestionsQuestionsLoadedState(
              questions: event.apiResponse.data);
        } else {
          yield WrittenQuestionsErrorState(errorMessage: 'An Error Occured.');
        }
      }
    }

      else{
      yield WrittenQuestionsErrorState(errorMessage: 'Internet is not Connect');
    }
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
