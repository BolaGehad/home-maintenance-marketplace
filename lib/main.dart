import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'screens/ac_service_details_screen.dart';
import 'screens/approve_offer_screen.dart';
import 'screens/booking_details_screen.dart';
import 'screens/cancel_booking_screen.dart';
import 'screens/compare_providers_screen.dart';
import 'screens/create_request_step1_screen.dart';
import 'screens/create_request_step2_screen.dart';
import 'screens/create_request_step3_screen.dart';
import 'screens/create_request_step4_screen.dart';
import 'screens/create_request_step5_screen.dart';
import 'screens/customer_home_screen.dart';
import 'screens/login_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/orders_history_screen.dart';
import 'screens/otp_verification_screen.dart';
import 'screens/provider/provider_approved_job_screen.dart';
import 'screens/provider/provider_areas_step3_screen.dart';
import 'screens/provider/provider_availability_step4_screen.dart';
import 'screens/provider/provider_calendar_screen.dart';
import 'screens/provider/provider_dashboard_screen.dart';
import 'screens/provider/provider_incoming_requests_screen.dart';
import 'screens/provider/provider_manage_services_screen.dart';
import 'screens/provider/provider_profile_settings_screen.dart';
import 'screens/provider/provider_request_details_screen.dart';
import 'screens/provider/provider_reviews_screen.dart';
import 'screens/provider/provider_send_offer_screen.dart';
import 'screens/provider/provider_services_step2_screen.dart';
import 'screens/provider/provider_setup_step1_screen.dart';
import 'screens/provider/provider_update_status_screen.dart';
import 'screens/provider/provider_verification_screen.dart';
import 'screens/provider_profile_screen.dart';
import 'screens/providers_list_screen.dart';
import 'screens/rate_service_screen.dart';
import 'screens/request_sent_screen.dart';
import 'screens/reschedule_screen.dart';
import 'screens/reset_password_screen.dart';
import 'screens/role_selection_screen.dart';
import 'screens/service_categories_screen.dart';
import 'screens/service_completion_screen.dart';
import 'screens/sign_up_screen.dart';
import 'screens/splash_screen.dart';
import 'screens/submit_complaint_screen.dart';
import 'screens/trusted_services_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  runApp(const HomeMaintenanceApp());
}

class HomeMaintenanceApp extends StatefulWidget {
  const HomeMaintenanceApp({super.key});

  @override
  State<HomeMaintenanceApp> createState() => _HomeMaintenanceAppState();
}

class _HomeMaintenanceAppState extends State<HomeMaintenanceApp> {
  UserRole _selectedRole = UserRole.customer;

  String get _postAuthRoute => _selectedRole == UserRole.provider
      ? '/provider-setup-1'
      : '/home';

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Home Maintenance Marketplace',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/onboarding': (context) => OnboardingScreen(
              onSkip: () => Navigator.of(context).pushNamed('/role-selection'),
              onNext: () => Navigator.of(context).pushNamed('/onboarding-2'),
            ),
        '/onboarding-2': (context) => TrustedServicesScreen(
              onBack: () => Navigator.of(context).maybePop(),
              onSkip: () => Navigator.of(context).pushNamed('/role-selection'),
              onNext: () => Navigator.of(context).pushNamed('/role-selection'),
            ),
        '/role-selection': (context) => RoleSelectionScreen(
              onContinue: (role) {
                setState(() => _selectedRole = role);
                Navigator.of(context).pushNamed('/login');
              },
            ),
        '/login': (context) => LoginScreen(
              onBack: () => Navigator.of(context).maybePop(),
              onForgotPassword: () =>
                  Navigator.of(context).pushNamed('/reset-password'),
              onSignUp: () => Navigator.of(context).pushNamed('/signup'),
              onLogin: () => Navigator.of(context).pushNamed(_postAuthRoute),
            ),
        '/reset-password': (context) => ResetPasswordScreen(
              onBack: () => Navigator.of(context).maybePop(),
              onBackToLogin: () => Navigator.of(context).maybePop(),
              onSendResetLink: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'تم إرسال رابط استعادة كلمة المرور',
                      textDirection: TextDirection.rtl,
                    ),
                  ),
                );
              },
            ),
        '/signup': (context) => SignUpScreen(
              onBack: () => Navigator.of(context).maybePop(),
              onSignIn: () => Navigator.of(context).maybePop(),
              onCreateAccount: () => Navigator.of(context).pushNamed('/otp'),
            ),
        '/otp': (context) => OtpVerificationScreen(
              onBack: () => Navigator.of(context).maybePop(),
              onVerify: (_) => Navigator.of(context).pushNamed(_postAuthRoute),
            ),

        // Customer Flow
        '/home': (context) => CustomerHomeScreen(
              onOpenCategories: () =>
                  Navigator.of(context).pushNamed('/categories'),
              onOpenAcService: () =>
                  Navigator.of(context).pushNamed('/ac-details'),
              onOpenOrders: () =>
                  Navigator.of(context).pushNamed('/orders-history'),
            ),
        '/categories': (context) => ServiceCategoriesScreen(
              onBack: () => Navigator.of(context).maybePop(),
              onSelectCategory: (_) =>
                  Navigator.of(context).pushNamed('/ac-details'),
            ),
        '/ac-details': (context) => AcServiceDetailsScreen(
              onBack: () => Navigator.of(context).maybePop(),
              onCreateRequest: () =>
                  Navigator.of(context).pushNamed('/create-request'),
            ),
        '/create-request': (context) => CreateRequestStep1Screen(
              onBack: () => Navigator.of(context).maybePop(),
              onNext: () => Navigator.of(context).pushNamed('/create-request-2'),
            ),
        '/create-request-2': (context) => CreateRequestStep2Screen(
              onBack: () => Navigator.of(context).maybePop(),
              onNext: () => Navigator.of(context).pushNamed('/create-request-3'),
            ),
        '/create-request-3': (context) => CreateRequestStep3Screen(
              onBack: () => Navigator.of(context).maybePop(),
              onNext: () => Navigator.of(context).pushNamed('/create-request-4'),
            ),
        '/create-request-4': (context) => CreateRequestStep4Screen(
              onBack: () => Navigator.of(context).maybePop(),
              onNext: () => Navigator.of(context).pushNamed('/create-request-5'),
            ),
        '/create-request-5': (context) => CreateRequestStep5Screen(
              onBack: () => Navigator.of(context).maybePop(),
              onSubmit: () => Navigator.of(context).pushNamed('/providers'),
            ),
        '/providers': (context) => ProvidersListScreen(
              onBack: () => Navigator.of(context).maybePop(),
              onOpenCompare: () =>
                  Navigator.of(context).pushNamed('/compare-providers'),
              onSelectProvider: () =>
                  Navigator.of(context).pushNamed('/provider-profile'),
            ),
        '/compare-providers': (context) => CompareProvidersScreen(
              onBack: () => Navigator.of(context).maybePop(),
              onChooseProvider: () =>
                  Navigator.of(context).pushNamed('/provider-profile'),
            ),
        '/provider-profile': (context) => ProviderProfileScreen(
              onBack: () => Navigator.of(context).maybePop(),
              onContinueBooking: () =>
                  Navigator.of(context).pushNamed('/request-sent'),
            ),
        '/request-sent': (context) => RequestSentScreen(
              onBack: () => Navigator.of(context).maybePop(),
              onTrackOrder: () =>
                  Navigator.of(context).pushNamed('/booking-details'),
              onCancelOrder: () =>
                  Navigator.of(context).pushNamed('/cancel-booking'),
            ),
        '/booking-details': (context) => BookingDetailsScreen(
              onBack: () => Navigator.of(context).maybePop(),
              onOpenOffer: () =>
                  Navigator.of(context).pushNamed('/approve-offer'),
              onReschedule: () =>
                  Navigator.of(context).pushNamed('/reschedule'),
              onCancel: () =>
                  Navigator.of(context).pushNamed('/cancel-booking'),
            ),
        '/approve-offer': (context) => ApproveOfferScreen(
              onBack: () => Navigator.of(context).maybePop(),
              onApprove: () =>
                  Navigator.of(context).pushNamed('/service-completion'),
              onReject: () => Navigator.of(context).maybePop(),
            ),
        '/service-completion': (context) => ServiceCompletionScreen(
              onBack: () => Navigator.of(context).maybePop(),
              onRateService: () =>
                  Navigator.of(context).pushNamed('/rate-service'),
              onViewInvoice: () =>
                  Navigator.of(context).pushNamed('/orders-history'),
            ),
        '/rate-service': (context) => RateServiceScreen(
              onBack: () => Navigator.of(context).maybePop(),
              onSubmit: () =>
                  Navigator.of(context).pushNamed('/submit-complaint'),
            ),
        '/submit-complaint': (context) => SubmitComplaintScreen(
              onBack: () => Navigator.of(context).maybePop(),
              onSubmit: () =>
                  Navigator.of(context).pushNamed('/orders-history'),
            ),
        '/orders-history': (context) => OrdersHistoryScreen(
              onBack: () => Navigator.of(context).maybePop(),
              onSelectOrder: () =>
                  Navigator.of(context).pushNamed('/booking-details'),
            ),
        '/reschedule': (context) => RescheduleScreen(
              onBack: () => Navigator.of(context).maybePop(),
              onSubmit: () => Navigator.of(context).maybePop(),
            ),
        '/cancel-booking': (context) => CancelBookingScreen(
              onBack: () => Navigator.of(context).maybePop(),
              onConfirmCancel: () => Navigator.of(context).popUntil(
                (route) => route.settings.name == '/home',
              ),
            ),

        // Provider Flow (P1-P10)
        '/provider-setup-1': (context) => ProviderSetupStep1Screen(
              onBack: () => Navigator.of(context).maybePop(),
              onNext: () =>
                  Navigator.of(context).pushNamed('/provider-setup-2'),
            ),
        '/provider-setup-2': (context) => ProviderServicesStep2Screen(
              onBack: () => Navigator.of(context).maybePop(),
              onNext: () =>
                  Navigator.of(context).pushNamed('/provider-setup-3'),
            ),
        '/provider-setup-3': (context) => ProviderAreasStep3Screen(
              onBack: () => Navigator.of(context).maybePop(),
              onNext: () =>
                  Navigator.of(context).pushNamed('/provider-setup-4'),
            ),
        '/provider-setup-4': (context) => ProviderAvailabilityStep4Screen(
              onBack: () => Navigator.of(context).maybePop(),
              onNext: () =>
                  Navigator.of(context).pushNamed('/provider-verification'),
            ),
        '/provider-verification': (context) => ProviderVerificationScreen(
              onBack: () => Navigator.of(context).maybePop(),
              onContinueToDashboard: () =>
                  Navigator.of(context).pushNamed('/provider-dashboard'),
            ),
        '/provider-dashboard': (context) => ProviderDashboardScreen(
              onViewNewRequests: () =>
                  Navigator.of(context).pushNamed('/provider-requests'),
              onOpenServices: () =>
                  Navigator.of(context).pushNamed('/provider-manage-services'),
              onOpenCalendar: () =>
                  Navigator.of(context).pushNamed('/provider-calendar'),
              onOpenProfile: () =>
                  Navigator.of(context).pushNamed('/provider-profile-settings'),
            ),
        '/provider-requests': (context) => ProviderIncomingRequestsScreen(
              onBack: () => Navigator.of(context).maybePop(),
              onSelectRequest: () =>
                  Navigator.of(context).pushNamed('/provider-request-details'),
            ),
        '/provider-request-details': (context) => ProviderRequestDetailsScreen(
              onBack: () => Navigator.of(context).maybePop(),
              onSendOffer: () =>
                  Navigator.of(context).pushNamed('/provider-send-offer'),
            ),
        '/provider-send-offer': (context) => ProviderSendOfferScreen(
              onBack: () => Navigator.of(context).maybePop(),
              onSubmitOffer: () =>
                  Navigator.of(context).pushNamed('/provider-approved-job'),
            ),
        '/provider-approved-job': (context) => ProviderApprovedJobScreen(
              onBack: () => Navigator.of(context).maybePop(),
              onStartJob: () =>
                  Navigator.of(context).pushNamed('/provider-update-status'),
            ),
        '/provider-update-status': (context) => ProviderUpdateStatusScreen(
              onBack: () => Navigator.of(context).maybePop(),
              onUpdateStatus: () =>
                  Navigator.of(context).pushNamed('/provider-calendar'),
            ),
        '/provider-calendar': (context) => ProviderCalendarScreen(
              onBack: () => Navigator.of(context).maybePop(),
            ),
        '/provider-manage-services': (context) => ProviderManageServicesScreen(
              onBack: () => Navigator.of(context).maybePop(),
            ),
        '/provider-reviews': (context) => ProviderReviewsScreen(
              onBack: () => Navigator.of(context).maybePop(),
            ),
        '/provider-profile-settings': (context) =>
            ProviderProfileSettingsScreen(
              onBack: () => Navigator.of(context).maybePop(),
              onOpenReviews: () =>
                  Navigator.of(context).pushNamed('/provider-reviews'),
              onLogout: () => Navigator.of(context).popUntil(
                (route) => route.settings.name == '/role-selection',
              ),
            ),
      },
    );
  }
}
