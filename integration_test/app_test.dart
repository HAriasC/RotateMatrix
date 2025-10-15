import 'dart:nativewrappers/_internal/vm/bin/vmservice_io.dart' as app;

import 'package:integration_test/integration_test.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('La aplicación se inicia y muestra la pantalla principal.', (WidgetTester tester) async {
    app.main();
    await tester.pumpAndSettle();
    expect(find.textContaining('Rotar matriz'), findsWidgets);
  });
}
