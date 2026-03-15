import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('App loads successfully', (WidgetTester tester) async {
    // Charger l'application
    await tester.pumpWidget(const PortfolioApp());

    // Vérifier que l'app démarre
    expect(find.text('Accueil'), findsOneWidget);
  });
}