part of 'exam_bloc.dart';

@immutable
abstract class ExamState extends Equatable {
  const ExamState();

  @override
  List<Object> get props => [];
}

class ExamInitial extends ExamState {}

class ExamIgnoreState extends ExamState {}
class ExamErrorState extends ExamState {
  final String errorMessage;

  ExamErrorState({this.errorMessage});

}

class ExamChaptersLoadingState extends ExamState{}

class ExamChaptersLoadedState extends ExamState{
  final List<String> chapters;

  ExamChaptersLoadedState({@required this.chapters});
}


class ExamLevelsLoadedState extends ExamState{
  final List<Level> levels;

  ExamLevelsLoadedState({@required this.levels});
}