import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/models/arguments/question_bank_arguments.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/services/services.dart';

part 'mcq_questions_event.dart';
part 'mcq_questions_state.dart';

class MCQQuestionsBloc extends Bloc<MCQQuestionsEvent, MCQQuestionsState> {
  MCQQuestionsBloc() : super(MCQQuestionsInitial());

  StreamSubscription _subscription;

  @override
  Stream<MCQQuestionsState> mapEventToState(
    MCQQuestionsEvent event,
  ) async* {
    print(event);
    yield MCQQuestionsIgnoreState();
    if(await isInternetConnected()) {
      if (event is MCQQuestionsInItEvent) {
        yield MCQQuestionsQuestionsLoadingState();

        //get questions from db
        await _subscription?.cancel();
        _subscription = QuestionBankServices.getMCQQuestions(event.arguments)
            .listen((APIResponse<List<MCQQuestion>> apiResponse) =>
            add(_MCQQuestionsQuestionReadyEvent(apiResponse: apiResponse)));
      }

      else if (event is _MCQQuestionsQuestionReadyEvent) {
        if (event.apiResponse != null && !event.apiResponse.error) {
          yield MCQQuestionsQuestionsLoadedState(
              questions: event.apiResponse.data);
        } else {
          yield MCQQuestionsErrorState(errorMessage: 'An Error Occured.');
        }
      }
    }

      else{
      yield MCQQuestionsErrorState(errorMessage: 'Internet is not Connect');
    }
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
