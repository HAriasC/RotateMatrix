import 'package:injectable/injectable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../domain/usecases/rotate_matrix_usecase.dart';
import 'dart:convert';
import 'package:flutter/services.dart';

part 'rotate_event.dart';
part 'rotate_state.dart';

const _channel = MethodChannel('delosi/toast');

@injectable
class RotateBloc extends Bloc<RotateEvent, RotateState> {
  final RotateMatrixUsecase usecase;
  RotateBloc(this.usecase) : super(RotateInitial()) {
    on<RotateRequested>((event, emit) async {
      emit(RotateLoading());
      try {
        final matrix = _parseInput(event.input);
        if (matrix == null) {
          emit(RotateError('Input inválido. Debe ser un array de arrays NxN de números.'));
          return;
        }
        final rotated = usecase.execute(matrix);
        try {
          await _channel.invokeMethod('showToast', {'message': jsonEncode({'input': matrix, 'rotated': rotated})});
        } catch (_) {}
        emit(RotateSuccess(original: matrix, rotated: rotated));
      } catch (e) {
        emit(RotateError('Error procesando la matriz: \$e'));
      }
    });
  }

  List<List<int>>? _parseInput(String input) {
    try {
      final parsed = jsonDecode(input);
      if (parsed is! List) return null;
      final n = parsed.length;
      final List<List<int>> mat = [];
      for (var row in parsed) {
        if (row is! List || row.length != n) return null;
        mat.add(row.map((e) => e as int).toList());
      }
      return mat;
    } catch (_) {
      return null;
    }
  }
}
