part of 'main_bloc.dart';

@immutable
abstract class MainEvent extends Equatable {

  MainEvent();

  @override
  List<Object> get props => [];
}

class MainInitEvent extends MainEvent{}

class MainNavBarTabChangeEvent extends MainEvent{
  final int index;
  MainNavBarTabChangeEvent({this.index});
}
