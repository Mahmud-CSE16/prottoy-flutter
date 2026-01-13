part of 'sample_bloc.dart';

@immutable
abstract class SampleState extends Equatable {
  const SampleState();

  @override
  List<Object> get props => [];
}

class SampleInitial extends SampleState {}

class SampleIgnoreState extends SampleState {}