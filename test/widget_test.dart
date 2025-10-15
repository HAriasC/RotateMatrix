import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:delosi_rotate_matrix/main.dart';

void main() {
  testWidgets('Prueba de humo de incrementos de contador', (WidgetTester tester) async {

    await tester.pumpWidget(const MyApp());

    expect(find.text('0'), findsOneWidget);
    expect(find.text('1'), findsNothing);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    expect(find.text('0'), findsNothing);
    expect(find.text('1'), findsOneWidget);
  });
}
