import 'package:delosi_rotate_matrix/main.dart';
import 'package:delosi_rotate_matrix/src/presentation/widgets/matrix_grid.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';

void main() {
  testWidgets('MatrixGrid muestra el número correcto de celdas y valores', (WidgetTester tester) async {
    final matrix = [
      [1,2,3],
      [4,5,6],
      [7,8,9],
    ];

    await tester.pumpWidget(MaterialApp(home: Scaffold(body: MatrixGrid(matrix: matrix))));

    expect(find.byKey(const Key('matrix_grid')), findsOneWidget);
    for (var i = 0; i < 3; i++) {
      for (var j = 0; j < 3; j++) {
        expect(find.byKey(Key('cell_\${i}_\${j}')), findsOneWidget);
        expect(find.text((matrix[i][j]).toString()), findsOneWidget);
      }
    }
  });

  testWidgets('La navegación inferior cambia de página', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.textContaining('Rotar matriz'), findsWidgets);

    final historial = find.text('Historial');
    expect(historial, findsOneWidget);
    await tester.tap(historial);
    await tester.pumpAndSettle();

    expect(find.textContaining('En construcción'), findsWidgets);
  });
}
