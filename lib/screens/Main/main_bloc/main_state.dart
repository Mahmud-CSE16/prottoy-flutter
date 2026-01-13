part of 'main_bloc.dart';

@immutable
abstract class MainState extends Equatable {
  const MainState();

  @override
  List<Object> get props => [];
}

class MainInitial extends MainState {}

class MainIgnoreState extends MainState {}

class MainNavBarTabChangeState extends MainState{
  final int index;
  MainNavBarTabChangeState({this.index});
}
