
import 'package:flutter_test/flutter_test.dart';
import 'package:servilink/main.dart';

void main() {
  testWidgets('La aplicación ServiLink inicia correctamente',
      (WidgetTester tester) async {
    await tester.pumpWidget(const ServiLinkApp());

    expect(find.text('ServiLink'), findsOneWidget);
    expect(find.text('Ingresar como cliente'), findsOneWidget);
    expect(find.text('Ingresar como trabajador'), findsOneWidget);
  });
}
