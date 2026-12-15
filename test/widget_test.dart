import 'package:flutter_test/flutter_test.dart';
import 'package:collegio_app/main.dart';

void main() {
  testWidgets('Collegio app displays dashboard',
      (WidgetTester tester) async {
    await tester.pumpWidget(const CollegioApp());

    expect(find.text('Welcome to Collegio'), findsOneWidget);
    expect(find.text('Students'), findsOneWidget);
  });
}