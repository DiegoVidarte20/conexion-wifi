import 'package:flutter_test/flutter_test.dart';

import 'package:red_wifi/main.dart';

void main() {
  testWidgets('La app se construye y muestra Explore', (WidgetTester tester) async {
    await tester.pumpWidget(const TravelAgencyApp());

    // Verificamos que se muestre el texto de Explore en el HomePage
    expect(find.text('Explore'), findsOneWidget);
  });
}
