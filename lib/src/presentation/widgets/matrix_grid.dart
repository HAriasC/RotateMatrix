import 'package:flutter/material.dart';

class MatrixGrid extends StatelessWidget {
  final List<List<int>> matrix;
  const MatrixGrid({required this.matrix, super.key});

  @override
  Widget build(BuildContext context) {
    final n = matrix.length;
    return GridView.builder(
      key: const Key('matrix_grid'),
      physics: const BouncingScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: n,
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
        childAspectRatio: 1.0,
      ),
      itemCount: n * n,
      itemBuilder: (context, index) {
        final row = index ~/ n;
        final col = index % n;
        final value = matrix[row][col];
        return Card(
          elevation: 4,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          child: Center(
            child: Text(
              value.toString(),
              key: Key('cell_\${row}_\${col}'),
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
          ),
        );
      },
    );
  }
}
