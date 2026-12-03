import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:home_maintenance_marketplace/main.dart';

void main() {
  testWidgets('Customer E2E flow navigates from Splash through Orders History',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const HomeMaintenanceApp());
    await tester.pump(const Duration(milliseconds: 50));

    // Screen 1: Splash -> tap to Onboarding 1
    expect(find.text('Home Maintenance\nMarketplace'), findsOneWidget);
    await tester.tap(find.text('سوق صيانة المنازل'));
    await tester.pumpAndSettle();

    // Screen 2: Onboarding 1 -> التالي -> Onboarding 2
    expect(find.text('كل خدمات صيانة منزلك\nفي مكان واحد'), findsOneWidget);
    await tester.tap(find.text('التالي'));
    await tester.pumpAndSettle();

    // Screen 3: Onboarding 2 -> التالي -> Role Selection
    expect(find.text('خدمات موثوقة\nوبجودة عالية'), findsOneWidget);
    await tester.tap(find.text('التالي'));
    await tester.pumpAndSettle();

    // Screen 4: Role Selection (default عميل) -> متابعة -> Login
    expect(find.text('كيف تريد استخدام\nالتطبيق؟'), findsOneWidget);
    await tester.tap(find.text('متابعة'));
    await tester.pumpAndSettle();

    // Screen 5: Login -> تسجيل الدخول -> Customer Home
    expect(find.text('مرحبًا بعودتك'), findsOneWidget);
    await tester.tap(find.text('تسجيل الدخول'));
    await tester.pumpAndSettle();

    // Screen 9: Customer Home -> تكييف -> AC Service Details
    expect(find.text('مرحبًا أحمد 👋'), findsOneWidget);
    await tester.tap(find.text('تكييف'));
    await tester.pumpAndSettle();

    // Screen 11: AC Service Details -> إنشاء طلب صيانة -> Step 1
    expect(find.text('خدمات التكييف'), findsOneWidget);
    await tester.tap(find.text('إنشاء طلب صيانة'));
    await tester.pumpAndSettle();

    // Screen 12-16: Create Request Steps 1 -> 5 -> Providers List
    expect(find.text('إنشاء طلب صيانة (1 من 5)'), findsOneWidget);
    await tester.tap(find.text('التالي'));
    await tester.pumpAndSettle();

    expect(find.text('إنشاء طلب صيانة (2 من 5)'), findsOneWidget);
    await tester.tap(find.text('التالي'));
    await tester.pumpAndSettle();

    expect(find.text('إنشاء طلب صيانة (3 من 5)'), findsOneWidget);
    await tester.tap(find.text('التالي'));
    await tester.pumpAndSettle();

    expect(find.text('إنشاء طلب صيانة (4 من 5)'), findsOneWidget);
    await tester.tap(find.text('التالي'));
    await tester.pumpAndSettle();

    expect(find.text('إنشاء طلب صيانة (5 من 5)'), findsOneWidget);
    await tester.tap(find.text('إرسال الطلب'));
    await tester.pumpAndSettle();

    // Screen 17: Providers List -> tap first provider -> Profile
    expect(find.text('مقدمو الخدمة'), findsOneWidget);
    await tester.tap(find.text('م/ أحمد السيد'));
    await tester.pumpAndSettle();

    // Screen 19: Provider Profile -> متابعة الحجز -> Request Sent
    expect(find.text('ملف مقدم الخدمة'), findsOneWidget);
    await tester.tap(find.text('متابعة الحجز'));
    await tester.pumpAndSettle();

    // Screen 20: Request Sent -> متابعة الطلب -> Booking Details
    expect(find.text('تم إرسال طلب الخدمة'), findsOneWidget);
    await tester.tap(find.text('متابعة الطلب'));
    await tester.pumpAndSettle();

    // Screen 21: Booking Details -> العرض النهائي -> Approve Offer
    expect(find.text('تفاصيل الحجز'), findsOneWidget);
    await tester.tap(find.text('العرض النهائي'));
    await tester.pumpAndSettle();

    // Screen 22: Approve Offer -> الموافقة على العرض -> Completion
    expect(find.text('الموافقة على العرض النهائي'), findsOneWidget);
    await tester.tap(find.text('الموافقة على العرض'));
    await tester.pumpAndSettle();

    // Screen 25: Completion -> الانتقال للتقييم -> Rate Service
    expect(find.text('تم إتمام الخدمة بنجاح'), findsOneWidget);
    await tester.tap(find.text('الانتقال للتقييم'));
    await tester.pumpAndSettle();

    // Screen 26: Rate Service -> إرسال التقييم -> Submit Complaint
    expect(find.text('تقييم الخدمة'), findsOneWidget);
    await tester.tap(find.text('إرسال التقييم'));
    await tester.pumpAndSettle();

    // Screen 27: Submit Complaint -> إرسال الشكوى -> Orders History
    expect(find.text('تقديم شكوى'), findsOneWidget);
    await tester.tap(find.text('إرسال الشكوى'));
    await tester.pumpAndSettle();

    // Screen 28: Orders History
    expect(find.text('سجل الطلبات'), findsOneWidget);
  });

  testWidgets('Provider E2E flow navigates from RoleSelection through P10 & P11',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const HomeMaintenanceApp());
    await tester.pump(const Duration(milliseconds: 50));

    // Skip to RoleSelection
    await tester.tap(find.text('سوق صيانة المنازل'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('تخطي'));
    await tester.pumpAndSettle();

    // Select Provider role ("مقدم خدمة")
    await tester.tap(find.text('مقدم خدمة\n(فني / شركة)'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('متابعة'));
    await tester.pumpAndSettle();

    // Login -> Provider Setup Step 1
    await tester.tap(find.text('تسجيل الدخول'));
    await tester.pumpAndSettle();

    expect(find.text('إعداد الحساب\n(المعلومات الأساسية)'), findsOneWidget);
    await tester.tap(find.text('التالي'));
    await tester.pumpAndSettle();

    // P2: Services & Pricing
    expect(find.text('الخدمات والأسعار'), findsOneWidget);
    await tester.tap(find.text('التالي'));
    await tester.pumpAndSettle();

    // P3: Service Areas
    expect(find.text('مناطق الخدمة'), findsOneWidget);
    await tester.tap(find.text('التالي'));
    await tester.pumpAndSettle();

    // P4: Availability
    expect(find.text('أوقات التوفر'), findsOneWidget);
    await tester.tap(find.text('التالي'));
    await tester.pumpAndSettle();

    // P5: Account Verification -> Dashboard
    expect(find.text('حالة التحقق من الحساب'), findsOneWidget);
    await tester.tap(find.text('الدخول إلى لوحة التحكم'));
    await tester.pumpAndSettle();

    // P6: Provider Dashboard -> Incoming Requests
    expect(find.text('لوحة التحكم'), findsOneWidget);
    await tester.tap(find.text('عرض الطلبات الجديدة'));
    await tester.pumpAndSettle();

    // P7: Incoming Requests -> Request Details
    expect(find.text('الطلبات الواردة'), findsOneWidget);
    await tester.tap(find.text('صيانة مكيف سبليت'));
    await tester.pumpAndSettle();

    // P8: Request Details -> Send Offer
    expect(find.text('#HM-12873'), findsOneWidget);
    await tester.tap(find.text('تقديم عرض للعميل'));
    await tester.pumpAndSettle();

    // P9: Send Offer -> Approved Job
    expect(find.text('إرسال العرض النهائي'), findsOneWidget);
    await tester.tap(find.text('إرسال العرض'));
    await tester.pumpAndSettle();

    // P10: Approved Job -> Update Status
    expect(find.text('تفاصيل العمل المعتمد'), findsOneWidget);
    await tester.tap(find.text('بدء تنفيذ العمل'));
    await tester.pumpAndSettle();

    // P11: Update Status -> Calendar
    expect(find.text('تحديث حالة العمل'), findsOneWidget);
    await tester.tap(find.text('تحديث الحالة'));
    await tester.pumpAndSettle();

    // P12: Calendar
    expect(find.text('التقويم / التوفر'), findsOneWidget);
  });
}
