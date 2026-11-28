import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:dughry_app/main.dart';

void main() {
  testWidgets('DUGHRY home shows ten main categories and bottom navigation',
      (tester) async {
    await tester.pumpWidget(const DughryApp());
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('دوجري'), findsOneWidget);
    expect(find.text('DUGHRY'), findsOneWidget);
    expect(find.text('كل احتياجاتك في مكان واحد'), findsOneWidget);
    expect(find.text('الرئيسية'), findsOneWidget);
    expect(find.text('حسابي'), findsOneWidget);
    expect(find.text('عمال فنيين'), findsOneWidget);
    expect(governorates.length, 27);

    // The final category is below the initial viewport in the scrollable home.
    await tester.scrollUntilVisible(
      find.text('سوق دوجري المفتوح'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('سوق دوجري المفتوح'), findsOneWidget);
  });
}
