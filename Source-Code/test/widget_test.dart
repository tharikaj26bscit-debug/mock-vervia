import 'package:flutter_test/flutter_test.dart';

import 'package:rainwater_calculator/app.dart';

void main() {
  testWidgets('Vervia welcome screen opens main navigation', (tester) async {
    await tester.pumpWidget(const VerviaApp());
    expect(find.text('Vervia'), findsOneWidget);
    expect(find.text('Learn, interview, and practice\nin one place.'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);
    expect(find.text('Log In'), findsOneWidget);

    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Practice'), findsOneWidget);
    expect(find.text('Mock'), findsOneWidget);
    expect(find.text('Progress'), findsOneWidget);
  });
}
