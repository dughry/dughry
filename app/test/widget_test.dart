import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:dughry_app/main.dart';

void main() {
  testWidgets('DUGHRY home shows ten categories and five navigation destinations', (tester) async {
    await tester.pumpWidget(const DughryApp());
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('دوجري'), findsOneWidget);
    expect(find.text('DUGHRY'), findsOneWidget);
    expect(find.text('كل احتياجاتك في مكان واحد'), findsOneWidget);
    expect(find.text('الرئيسية'), findsOneWidget);
    expect(find.text('حسابي'), findsOneWidget);
    expect(find.text('عمال فنيين'), findsOneWidget);
    expect(governorates.length, 27);

    await tester.scrollUntilVisible(find.text('سوق دوجري المفتوح'), 300,
      scrollable: find.byType(Scrollable).first);
    expect(find.text('سوق دوجري المفتوح'), findsOneWidget);
  });

  testWidgets('Account, orders and cart tabs show usable demo content', (tester) async {
    await tester.pumpWidget(const DughryApp());
    await tester.pump(const Duration(milliseconds: 300));

    await tester.tap(find.text('حسابي'));
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.text('كل الحسابات'), findsOneWidget);
    expect(find.text('حساب العميل'), findsOneWidget);
    expect(find.text('حساب التاجر / المتجر'), findsOneWidget);
    expect(find.text('حساب الفني / مقدم الخدمة'), findsOneWidget);
    expect(find.text('عناويني'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('المنزل'), 220,
      scrollable: find.descendant(of: find.byType(AccountPage), matching: find.byType(Scrollable)));
    expect(find.text('المنزل'), findsOneWidget);

    await tester.tap(find.text('طلباتي'));
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.text('طلب DGH-1024'), findsOneWidget);
    expect(find.textContaining('جاري التجهيز'), findsOneWidget);

    await tester.tap(find.text('السلة'));
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.text('خلاط كهربائي 500 وات'), findsOneWidget);
    expect(find.text('تأكيد الطلب التجريبي'), findsOneWidget);
  });

  testWidgets('Products can be added to cart and checked out into orders', (tester) async {
    await tester.pumpWidget(const DughryApp());
    await tester.pump(const Duration(milliseconds: 300));

    await tester.tap(find.text('الأقسام'));
    await tester.pump(const Duration(milliseconds: 200));
    await tester.scrollUntilVisible(find.text('مطاعم'), 220,
      scrollable: find.descendant(of: find.byType(CategoriesPage), matching: find.byType(Scrollable)));
    await tester.tap(find.text('مطاعم'));
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.textContaining('مطاعم - خدمة / منتج مميز'), findsOneWidget);
    final addButtons = find.byTooltip('أضف إلى السلة');
    expect(addButtons, findsWidgets);
    await tester.tap(addButtons.first);
    await tester.pump(const Duration(milliseconds: 200));

    await tester.tap(find.text('السلة'));
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.textContaining('مطاعم - خدمة / منتج مميز'), findsOneWidget);

    await tester.tap(find.text('تأكيد الطلب التجريبي'));
    await tester.pump(const Duration(milliseconds: 200));
    await tester.tap(find.text('المنزل'));
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('طلباتي'), findsOneWidget);
    expect(find.textContaining('تم استلام الطلب'), findsOneWidget);
  });
}
