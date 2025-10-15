part of 'rotate_bloc.dart';

abstract class RotateEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class RotateRequested extends RotateEvent {
  final String input;
  RotateRequested(this.input);

  @override
  List<Object?> get props => [input];
}
