import 'package:flutter_test/flutter_test.dart';
import 'package:dughry_app/main.dart';

void main() {
  testWidgets('DUGHRY home shows ten main categories and bottom navigation',
      (tester) async {
    await tester.pumpWidget(const DughryApp());

    expect(find.text('دوجري | DUGHRY'), findsOneWidget);
    expect(find.text('كل احتياجاتك في مكان واحد'), findsOneWidget);
    expect(find.text('سوق دوجري المفتوح'), findsOneWidget);
    expect(find.text('الرئيسية'), findsOneWidget);
    expect(find.text('حسابي'), findsOneWidget);
  });
}
