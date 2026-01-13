part of 'exam_bloc.dart';

@immutable
abstract class ExamEvent extends Equatable {

  ExamEvent();

  @override
  List<Object> get props => [];
}

class ExamInitEvent extends ExamEvent{}

class ExamChaptersLoadEvent extends ExamEvent{
  final SubjectCourse subject;

  ExamChaptersLoadEvent({@required this.subject});
}

class _ExamChaptersLoadedEvent extends ExamEvent{
  final APIResponse<List<String>> apiResponse;

  _ExamChaptersLoadedEvent({@required this.apiResponse});
}

class ExamLevelsLoadEvent extends ExamEvent{}

class _ExamLevelsLoadedEvent extends ExamEvent{
  final APIResponse<List<Level>> apiResponse;

  _ExamLevelsLoadedEvent({@required this.apiResponse});
}
