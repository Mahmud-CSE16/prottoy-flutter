part of 'sample_bloc.dart';

@immutable
abstract class SampleEvent extends Equatable {

  SampleEvent();

  @override
  List<Object> get props => [];
}

class SampleInitEvent extends SampleEvent{}