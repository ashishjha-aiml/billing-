import 'package:flutter_test/flutter_test.dart';

import 'package:ghar_hisab/main.dart';

void main() {
  testWidgets('App renders the dashboard', (WidgetTester tester) async {
    await tester.pumpWidget(const GharHisabApp());

    expect(find.text('घर हिसाब'), findsOneWidget);
    expect(find.text('नयाँ बिल बनाउनुहोस्'), findsOneWidget);
  });
}
