import 'package:injectable/injectable.dart';
import '../repositories/matrix_repository.dart';

@injectable
class RotateMatrixUsecase {
  final MatrixRepository repository;
  RotateMatrixUsecase(this.repository);

  List<List<int>> execute(List<List<int>> matrix) {
    return repository.rotateAntiClockwise(matrix);
  }
}
