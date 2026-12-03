import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:home_maintenance_marketplace/screens/ac_service_details_screen.dart';
import 'package:home_maintenance_marketplace/screens/approve_offer_screen.dart';
import 'package:home_maintenance_marketplace/screens/booking_details_screen.dart';
import 'package:home_maintenance_marketplace/screens/cancel_booking_screen.dart';
import 'package:home_maintenance_marketplace/screens/compare_providers_screen.dart';
import 'package:home_maintenance_marketplace/screens/create_request_step1_screen.dart';
import 'package:home_maintenance_marketplace/screens/create_request_step2_screen.dart';
import 'package:home_maintenance_marketplace/screens/create_request_step3_screen.dart';
import 'package:home_maintenance_marketplace/screens/create_request_step4_screen.dart';
import 'package:home_maintenance_marketplace/screens/create_request_step5_screen.dart';
import 'package:home_maintenance_marketplace/screens/customer_home_screen.dart';
import 'package:home_maintenance_marketplace/screens/login_screen.dart';
import 'package:home_maintenance_marketplace/screens/onboarding_screen.dart';
import 'package:home_maintenance_marketplace/screens/orders_history_screen.dart';
import 'package:home_maintenance_marketplace/screens/otp_verification_screen.dart';
import 'package:home_maintenance_marketplace/screens/provider/provider_approved_job_screen.dart';
import 'package:home_maintenance_marketplace/screens/provider/provider_areas_step3_screen.dart';
import 'package:home_maintenance_marketplace/screens/provider/provider_availability_step4_screen.dart';
import 'package:home_maintenance_marketplace/screens/provider/provider_calendar_screen.dart';
import 'package:home_maintenance_marketplace/screens/provider/provider_dashboard_screen.dart';
import 'package:home_maintenance_marketplace/screens/provider/provider_incoming_requests_screen.dart';
import 'package:home_maintenance_marketplace/screens/provider/provider_manage_services_screen.dart';
import 'package:home_maintenance_marketplace/screens/provider/provider_profile_settings_screen.dart';
import 'package:home_maintenance_marketplace/screens/provider/provider_request_details_screen.dart';
import 'package:home_maintenance_marketplace/screens/provider/provider_reviews_screen.dart';
import 'package:home_maintenance_marketplace/screens/provider/provider_send_offer_screen.dart';
import 'package:home_maintenance_marketplace/screens/provider/provider_services_step2_screen.dart';
import 'package:home_maintenance_marketplace/screens/provider/provider_setup_step1_screen.dart';
import 'package:home_maintenance_marketplace/screens/provider/provider_update_status_screen.dart';
import 'package:home_maintenance_marketplace/screens/provider/provider_verification_screen.dart';
import 'package:home_maintenance_marketplace/screens/provider_profile_screen.dart';
import 'package:home_maintenance_marketplace/screens/providers_list_screen.dart';
import 'package:home_maintenance_marketplace/screens/rate_service_screen.dart';
import 'package:home_maintenance_marketplace/screens/request_sent_screen.dart';
import 'package:home_maintenance_marketplace/screens/reschedule_screen.dart';
import 'package:home_maintenance_marketplace/screens/reset_password_screen.dart';
import 'package:home_maintenance_marketplace/screens/role_selection_screen.dart';
import 'package:home_maintenance_marketplace/screens/service_categories_screen.dart';
import 'package:home_maintenance_marketplace/screens/service_completion_screen.dart';
import 'package:home_maintenance_marketplace/screens/sign_up_screen.dart';
import 'package:home_maintenance_marketplace/screens/splash_screen.dart';
import 'package:home_maintenance_marketplace/screens/submit_complaint_screen.dart';
import 'package:home_maintenance_marketplace/screens/trusted_services_screen.dart';

void main() {
  final Map<String, Widget> allScreens = {
    'SplashScreen': const SplashScreen(),
    'OnboardingScreen': const OnboardingScreen(),
    'TrustedServicesScreen': const TrustedServicesScreen(),
    'RoleSelectionScreen': const RoleSelectionScreen(),
    'LoginScreen': const LoginScreen(),
    'SignUpScreen': const SignUpScreen(),
    'OtpVerificationScreen': const OtpVerificationScreen(),
    'ResetPasswordScreen': const ResetPasswordScreen(),
    'CustomerHomeScreen': const CustomerHomeScreen(),
    'ServiceCategoriesScreen': const ServiceCategoriesScreen(),
    'AcServiceDetailsScreen': const AcServiceDetailsScreen(),
    'CreateRequestStep1Screen': const CreateRequestStep1Screen(),
    'CreateRequestStep2Screen': const CreateRequestStep2Screen(),
    'CreateRequestStep3Screen': const CreateRequestStep3Screen(),
    'CreateRequestStep4Screen': const CreateRequestStep4Screen(),
    'CreateRequestStep5Screen': const CreateRequestStep5Screen(),
    'ProvidersListScreen': const ProvidersListScreen(),
    'CompareProvidersScreen': const CompareProvidersScreen(),
    'ProviderProfileScreen': const ProviderProfileScreen(),
    'RequestSentScreen': const RequestSentScreen(),
    'BookingDetailsScreen': const BookingDetailsScreen(),
    'ApproveOfferScreen': const ApproveOfferScreen(),
    'RescheduleScreen': const RescheduleScreen(),
    'CancelBookingScreen': const CancelBookingScreen(),
    'ServiceCompletionScreen': const ServiceCompletionScreen(),
    'RateServiceScreen': const RateServiceScreen(),
    'SubmitComplaintScreen': const SubmitComplaintScreen(),
    'OrdersHistoryScreen': const OrdersHistoryScreen(),
    'ProviderSetupStep1Screen': const ProviderSetupStep1Screen(),
    'ProviderServicesStep2Screen': const ProviderServicesStep2Screen(),
    'ProviderAreasStep3Screen': const ProviderAreasStep3Screen(),
    'ProviderAvailabilityStep4Screen': const ProviderAvailabilityStep4Screen(),
    'ProviderVerificationScreen': const ProviderVerificationScreen(),
    'ProviderDashboardScreen': const ProviderDashboardScreen(),
    'ProviderIncomingRequestsScreen': const ProviderIncomingRequestsScreen(),
    'ProviderRequestDetailsScreen': const ProviderRequestDetailsScreen(),
    'ProviderSendOfferScreen': const ProviderSendOfferScreen(),
    'ProviderApprovedJobScreen': const ProviderApprovedJobScreen(),
    'ProviderUpdateStatusScreen': const ProviderUpdateStatusScreen(),
    'ProviderCalendarScreen': const ProviderCalendarScreen(),
    'ProviderManageServicesScreen': const ProviderManageServicesScreen(),
    'ProviderReviewsScreen': const ProviderReviewsScreen(),
    'ProviderProfileSettingsScreen': const ProviderProfileSettingsScreen(),
  };

  for (final Size viewport in const [Size(390, 844), Size(288, 650)]) {
    testWidgets(
      'All ${allScreens.length} screens render without overflow at ${viewport.width.toInt()}x${viewport.height.toInt()}',
      (WidgetTester tester) async {
        tester.view.physicalSize = viewport;
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        for (final entry in allScreens.entries) {
          await tester.pumpWidget(
            MaterialApp(
              debugShowCheckedModeBanner: false,
              home: entry.value,
            ),
          );
          await tester.pump(const Duration(milliseconds: 50));
          expect(
            tester.takeException(),
            isNull,
            reason: '${entry.key} threw an exception at $viewport',
          );
        }
      },
    );
  }
}
