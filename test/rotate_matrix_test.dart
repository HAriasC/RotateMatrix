import 'package:delosi_rotate_matrix/src/data/repositories/matrix_repository_impl.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Rotate 3x3 anticlockwise', () {
    final repo = MatrixRepositoryImpl();
    final input = [
      [1,2,3],
      [4,5,6],
      [7,8,9],
    ];
    final expected = [
      [3,6,9],
      [2,5,8],
      [1,4,7],
    ];
    expect(repo.rotateAntiClockwise(input), expected);
  });
}
