import 'package:flutter_test/flutter_test.dart';
import 'package:cloudy/main.dart';

void main() {
  testWidgets('Cloudy app loads', (WidgetTester tester) async {
    await tester.pumpWidget(const CloudyApp());

    expect(find.text('Cloudy'), findsOneWidget);
    expect(find.text('What can I help with?'), findsOneWidget);
  });
}
