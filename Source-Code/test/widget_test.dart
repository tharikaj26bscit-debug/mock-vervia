import 'package:flutter_test/flutter_test.dart';

import 'package:rainwater_calculator/app.dart';

void main() {
  testWidgets('Vervia app shell renders navigation', (tester) async {
    await tester.pumpWidget(const VerviaApp());
    expect(find.text('Vervia'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Practice'), findsOneWidget);
    expect(find.text('Mock'), findsOneWidget);
    expect(find.text('Progress'), findsOneWidget);
  });
}
