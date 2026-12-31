import 'package:flutter_test/flutter_test.dart';

import 'package:rainwater_calculator/app.dart';

void main() {
  testWidgets('Vervia welcome opens signup and login flows', (tester) async {
    await tester.pumpWidget(const VerviaApp());
    expect(find.text('Vervia'), findsOneWidget);
    expect(find.text('Learn, interview, and practice\nin one place.'), findsOneWidget);

    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    expect(find.text('Create your account'), findsOneWidget);
    expect(find.text('Full Name'), findsOneWidget);
    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Confirm Password'), findsOneWidget);
    expect(find.text('Continue with Google'), findsOneWidget);
  });
}
