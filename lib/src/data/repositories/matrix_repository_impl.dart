import 'package:injectable/injectable.dart';
import '../../domain/repositories/matrix_repository.dart';

@LazySingleton(as: MatrixRepository)
class MatrixRepositoryImpl implements MatrixRepository {
  @override
  List<List<int>> rotateAntiClockwise(List<List<int>> matrix) {
    final n = matrix.length;
    final res = List.generate(n, (_) => List<int>.filled(n, 0));
    for (var i = 0; i < n; i++) {
      for (var j = 0; j < n; j++) {
        res[i][j] = matrix[j][n - 1 - i];
      }
    }
    return res;
  }
}
