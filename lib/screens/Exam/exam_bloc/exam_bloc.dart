import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/models/level.dart';
import 'package:prottoy/services/services.dart';

part 'exam_event.dart';
part 'exam_state.dart';

class ExamBloc extends Bloc<ExamEvent, ExamState> {
  ExamBloc() : super(ExamInitial());


  StreamSubscription _chaptersSubscription;
  StreamSubscription _levelsSubscription;

  @override
  Stream<ExamState> mapEventToState(
    ExamEvent event,
  ) async* {

    yield ExamIgnoreState();

    if(await isInternetConnected()){

      if(event is ExamChaptersLoadEvent){

        yield ExamChaptersLoadingState();

        //listen chapters
        await _chaptersSubscription?.cancel();
        _chaptersSubscription = SubjectServices.getChapters(event.subject.subjectId)
            .listen((APIResponse<List<String>> apiResponse)=>add(_ExamChaptersLoadedEvent(apiResponse: apiResponse)));

      }else if(event is _ExamChaptersLoadedEvent){

        //chapters stream to page
        if(!event.apiResponse.error){
          yield ExamChaptersLoadedState(chapters: event.apiResponse.data);
        }else{
          yield ExamErrorState(errorMessage: event.apiResponse.errorMessage);
        }
      }else if(event is ExamLevelsLoadEvent){

        //listen levels
        await _levelsSubscription?.cancel();
        _levelsSubscription = LevelServices.getLevels()
            .listen((APIResponse<List<Level>> apiResponse)=>add(_ExamLevelsLoadedEvent(apiResponse: apiResponse)));

      }else if(event is _ExamLevelsLoadedEvent){
        //chapters stream to page
        if(!event.apiResponse.error){
          yield ExamLevelsLoadedState(levels: event.apiResponse.data);
        }else{
          yield ExamErrorState(errorMessage: event.apiResponse.errorMessage);
        }
      }

    }else{
      yield ExamErrorState(errorMessage: "No Internet Connected");
    }

  }

  @override
  Future<void> close() {
    _chaptersSubscription?.cancel();
    _levelsSubscription?.cancel();
    return super.close();
  }
}
