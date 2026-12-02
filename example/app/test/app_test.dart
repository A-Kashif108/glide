import 'package:example_app/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('home opens the profile feature', (tester) async {
    await tester.pumpWidget(const ExampleApp());
    expect(find.text('Home'), findsOneWidget);

    await tester.tap(find.text('Open profile'));
    await tester.pumpAndSettle();

    expect(find.text('Profile feature'), findsOneWidget);
  });
}
