// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mok_pos/app.dart';
import 'package:mok_pos/core/router/app_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});
    await EasyLocalization.ensureInitialized();
  });

  testWidgets('app starts without errors', (tester) async {
    await tester.runAsync(() async {
      await tester.pumpWidget(
        EasyLocalization(
          startLocale: const Locale('ar'),
          supportedLocales: const [Locale('en'), Locale('ar')],
          path: 'assets/translations',
          fallbackLocale: const Locale('en'),
          child: const MyApp(),
        ),
      );
    });
    await tester.pumpAndSettle();

    expect(find.byType(MaterialApp), findsOneWidget);
    appRouter.go(AppRouter.loginOwner);
    await tester.pumpAndSettle();
    expect(
      find.descendant(
        of: find.byType(TextFormField).first,
        matching: find.text('البريد الإلكتروني أو رقم الهاتف'),
      ),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });
}
