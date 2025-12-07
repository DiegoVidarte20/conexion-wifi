import 'package:flutter_test/flutter_test.dart';

import 'package:red_wifi/main.dart';

void main() {
  testWidgets('La app se construye y muestra el título', (WidgetTester tester) async {
    await tester.pumpWidget(const WifiStatusApp());

    // Solo verificamos que exista el texto del AppBar
    expect(find.text('Estado WiFi'), findsOneWidget);
  });
}
