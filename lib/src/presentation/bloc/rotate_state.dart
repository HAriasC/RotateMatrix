part of 'rotate_bloc.dart';

abstract class RotateState extends Equatable {
  @override
  List<Object?> get props => [];
}

class RotateInitial extends RotateState {}
class RotateLoading extends RotateState {}
class RotateSuccess extends RotateState {
  final List<List<int>> original;
  final List<List<int>> rotated;
  RotateSuccess({required this.original, required this.rotated});
  @override
  List<Object?> get props => [original, rotated];
}
class RotateError extends RotateState {
  final String message;
  RotateError(this.message);
  @override
  List<Object?> get props => [message];
}
