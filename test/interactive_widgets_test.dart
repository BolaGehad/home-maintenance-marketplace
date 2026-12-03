import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:home_maintenance_marketplace/screens/create_request_step1_screen.dart';
import 'package:home_maintenance_marketplace/screens/login_screen.dart';
import 'package:home_maintenance_marketplace/screens/orders_history_screen.dart';
import 'package:home_maintenance_marketplace/screens/provider/provider_availability_step4_screen.dart';
import 'package:home_maintenance_marketplace/screens/provider/provider_calendar_screen.dart';
import 'package:home_maintenance_marketplace/screens/provider/provider_services_step2_screen.dart';
import 'package:home_maintenance_marketplace/screens/provider/provider_update_status_screen.dart';
import 'package:home_maintenance_marketplace/screens/rate_service_screen.dart';
import 'package:home_maintenance_marketplace/screens/role_selection_screen.dart';

void main() {
  testWidgets('LoginScreen toggles password visibility and remember me',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: LoginScreen()));
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.visibility_off_outlined), findsOneWidget);
    await tester.tap(find.byIcon(Icons.visibility_off_outlined));
    await tester.pump();
    expect(find.byIcon(Icons.visibility_outlined), findsOneWidget);

    await tester.tap(find.text('تذكرني'));
    await tester.pump();
    expect(find.byIcon(Icons.check), findsNothing);
  });

  testWidgets('RoleSelectionScreen switches selected role',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    UserRole? chosen;
    await tester.pumpWidget(
      MaterialApp(
        home: RoleSelectionScreen(onContinue: (r) => chosen = r),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('مقدم خدمة\n(فني / شركة)'));
    await tester.pump();
    await tester.tap(find.text('متابعة'));
    await tester.pump();
    expect(chosen, UserRole.provider);
  });

  testWidgets('CreateRequestStep1Screen updates character counter on input',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(home: CreateRequestStep1Screen()),
    );
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'عطل');
    await tester.pump();
    expect(find.text('100/3'), findsOneWidget);
  });

  testWidgets('OrdersHistoryScreen filters orders by status tab',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: OrdersHistoryScreen()));
    await tester.pumpAndSettle();

    expect(find.text('#HM-45871'), findsOneWidget);
    expect(find.text('#HM-44620'), findsOneWidget);
    expect(find.text('#HM-44105'), findsOneWidget);

    await tester.tap(find.text('ملغاة').first);
    await tester.pump();
    expect(find.text('#HM-44105'), findsOneWidget);
    expect(find.text('#HM-45871'), findsNothing);
  });

  testWidgets('RateServiceScreen updates star rating and text counter',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: RateServiceScreen()));
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.star), findsNWidgets(5));
    await tester.tap(find.byIcon(Icons.star).at(2));
    await tester.pump();
    expect(find.byIcon(Icons.star), findsNWidgets(3));
    expect(find.byIcon(Icons.star_border), findsNWidgets(2));
  });

  testWidgets('Provider screens interactive state toggles work',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    // P2 Services toggle
    await tester.pumpWidget(
      const MaterialApp(home: ProviderServicesStep2Screen()),
    );
    await tester.pump();
    expect(find.byIcon(Icons.check), findsNWidgets(2));
    await tester.tap(find.text('الدهان'));
    await tester.pump();
    expect(find.byIcon(Icons.check), findsNWidgets(3));

    // P4 Availability toggle
    await tester.pumpWidget(
      const MaterialApp(home: ProviderAvailabilityStep4Screen()),
    );
    await tester.pump();
    expect(find.text('غير متاح'), findsOneWidget);
    await tester.tap(find.text('الأربعاء'));
    await tester.pump();
    expect(find.text('غير متاح'), findsNothing);

    // P11 Update Status step selection
    await tester.pumpWidget(
      const MaterialApp(home: ProviderUpdateStatusScreen()),
    );
    await tester.pump();
    await tester.tap(find.text('تم الانتهاء'));
    await tester.pump();
    expect(find.byIcon(Icons.check), findsNWidgets(3));

    // P12 Calendar day selection
    await tester.pumpWidget(const MaterialApp(home: ProviderCalendarScreen()));
    await tester.pump();
    await tester.tap(find.text('20'));
    await tester.pump();
    expect(find.text('مواعيدي لليوم (20 يناير)'), findsOneWidget);
  });
}
