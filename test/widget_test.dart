import 'package:flutter_test/flutter_test.dart';

import 'package:red_wifi/src/app.dart';

void main() {
  testWidgets('La app de viajes navega entre sus secciones', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const TravelAgencyApp());

    expect(find.text('Viaja Facil'), findsOneWidget);
    expect(find.text('Explora destinos'), findsOneWidget);

    await tester.tap(find.text('Explorar'));
    await tester.pump();
    expect(
      find.text('Destinos locales y paises reales desde una API gratuita.'),
      findsOneWidget,
    );

    await tester.tap(find.text('Guardados'));
    await tester.pump();
    expect(
      find.text('Tus viajes favoritos para comparar y reservar despues.'),
      findsOneWidget,
    );

    await tester.tap(find.text('Perfil'));
    await tester.pump();
    expect(find.text('Raul Viajero'), findsOneWidget);
    expect(find.text('Proximo viaje'), findsOneWidget);
  });
}
