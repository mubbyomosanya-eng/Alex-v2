import 'package:flutter_test/flutter_test.dart';
import 'package:alex_v2/app/app.dart';

void main() {
  testWidgets('Alex app launches successfully', (tester) async {
    await tester.pumpWidget(const AlexApp());

    expect(find.text('Hello, I am Alex.'), findsOneWidget);
    expect(find.text('Your personal AI assistant.'), findsOneWidget);
  });
}