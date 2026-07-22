import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../features/auth/screens/biometric_screen.dart';
import '../features/auth/screens/forgot_password_screen.dart';
import '../features/auth/screens/login_screen.dart';
import '../features/customer/screens/tracking_screen.dart';
import '../features/auth/screens/otp_screen.dart';
import '../features/auth/screens/onboarding_screen.dart';
import '../features/auth/screens/signup_screen.dart';
import '../features/auth/screens/splash_screen.dart';
import '../features/admin/screens/admin_dashboard_screen.dart';
import '../features/admin/screens/analytics_screen.dart';
import '../features/admin/screens/auctions_screen.dart';
import '../features/admin/screens/blockchain_screen.dart';
import '../features/admin/screens/customers_screen.dart';
import '../features/admin/screens/escrow_screen.dart';
import '../features/admin/screens/farmers_screen.dart';
import '../features/admin/screens/orders_screen.dart';
import '../features/admin/screens/reports_screen.dart';
import '../features/admin/screens/settings_screen.dart';
import '../features/customer/screens/ai_chat_screen.dart';
import '../features/customer/screens/bid_screen.dart';
import '../features/customer/screens/blockchain_screen.dart';
import '../features/customer/screens/crop_details_screen.dart';
import '../features/customer/screens/customer_settings_screen.dart';
import '../features/customer/screens/delivery_verification_screen.dart';
import '../features/customer/screens/escrow_payment_screen.dart';
import '../features/customer/screens/filters_screen.dart';
import '../features/customer/screens/marketplace_screen.dart';
import '../features/customer/screens/search_screen.dart';
import '../features/customer/screens/wallet_screen.dart';
import '../features/customer/screens/customer_dashboard_screen.dart';
import '../features/farmer/screens/ai_chat_screen.dart';
import '../features/farmer/screens/ai_report_screen.dart';
import '../features/farmer/screens/farmer_dashboard_screen.dart';
import '../features/farmer/screens/live_auction_screen.dart';
import '../features/farmer/screens/orders_screen.dart';
import '../features/farmer/screens/profile_screen.dart';
import '../features/farmer/screens/tracking_screen.dart';
import '../features/farmer/screens/upload_crop_screen.dart';
import '../features/farmer/screens/wallet_screen.dart';
import '../features/shared/screens/notifications_screen.dart';
import '../features/shared/screens/settings_screen.dart';

/// Provides application routes for mobile and web admin dashboard.
final appRouterProvider = Provider.family<GoRouter, bool>((ref, isAdmin) {
  return GoRouter(
    initialLocation: isAdmin ? '/admin/dashboard' : '/splash',
    routes: [
      GoRoute(path: '/splash', builder: (context, state) => const SplashScreen()),
      GoRoute(path: '/onboarding', builder: (context, state) => const OnboardingScreen()),
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(path: '/signup', builder: (context, state) => const SignupScreen()),
      GoRoute(path: '/forgot-password', builder: (context, state) => const ForgotPasswordScreen()),
      GoRoute(path: '/otp', builder: (context, state) => const OtpScreen()),
      GoRoute(path: '/biometric', builder: (context, state) => const BiometricScreen()),
      GoRoute(path: '/farmer', builder: (context, state) => const FarmerDashboardScreen()),
      GoRoute(path: '/farmer/upload', builder: (context, state) => const UploadCropScreen()),
      GoRoute(path: '/farmer/ai', builder: (context, state) => const AiReportScreen()),
      GoRoute(path: '/farmer/auction', builder: (context, state) => const LiveAuctionScreen()),
      GoRoute(path: '/farmer/wallet', builder: (context, state) => const FarmerWalletScreen()),
      GoRoute(path: '/farmer/orders', builder: (context, state) => const FarmerOrdersScreen()),
      GoRoute(path: '/farmer/tracking', builder: (context, state) => const FarmerTrackingScreen()),
      GoRoute(path: '/farmer/chat', builder: (context, state) => const FarmerAiChatScreen()),
      GoRoute(path: '/farmer/profile', builder: (context, state) => const FarmerProfileScreen()),
      GoRoute(path: '/customer', builder: (context, state) => const CustomerDashboardScreen()),
      GoRoute(path: '/customer/marketplace', builder: (context, state) => const MarketplaceScreen()),
      GoRoute(path: '/customer/search', builder: (context, state) => const SearchScreen()),
      GoRoute(path: '/customer/filters', builder: (context, state) => const FiltersScreen()),
      GoRoute(path: '/customer/crop-details', builder: (context, state) => const CropDetailsScreen()),
      GoRoute(path: '/customer/bid', builder: (context, state) => const BidScreen()),
      GoRoute(path: '/customer/escrow', builder: (context, state) => const EscrowPaymentScreen()),
      GoRoute(path: '/customer/blockchain', builder: (context, state) => const BlockchainScreen()),
      GoRoute(path: '/customer/tracking', builder: (context, state) => const TrackingScreen()),
      GoRoute(path: '/customer/delivery', builder: (context, state) => const DeliveryVerificationScreen()),
      GoRoute(path: '/customer/wallet', builder: (context, state) => const CustomerWalletScreen()),
      GoRoute(path: '/customer/chat', builder: (context, state) => const CustomerAiChatScreen()),
      GoRoute(path: '/customer/profile', builder: (context, state) => const CustomerSettingsScreen()),
      GoRoute(path: '/notifications', builder: (context, state) => const NotificationsScreen()),
      GoRoute(path: '/settings', builder: (context, state) => const SharedSettingsScreen()),
      GoRoute(path: '/admin/dashboard', builder: (context, state) => const AdminDashboardScreen()),
      GoRoute(path: '/admin/analytics', builder: (context, state) => const AnalyticsScreen()),
      GoRoute(path: '/admin/farmers', builder: (context, state) => const FarmersScreen()),
      GoRoute(path: '/admin/customers', builder: (context, state) => const CustomersScreen()),
      GoRoute(path: '/admin/auctions', builder: (context, state) => const AuctionsScreen()),
      GoRoute(path: '/admin/orders', builder: (context, state) => const AdminOrdersScreen()),
      GoRoute(path: '/admin/escrow', builder: (context, state) => const EscrowScreen()),
      GoRoute(path: '/admin/blockchain', builder: (context, state) => const AdminBlockchainScreen()),
      GoRoute(path: '/admin/reports', builder: (context, state) => const ReportsScreen()),
      GoRoute(path: '/admin/settings', builder: (context, state) => const AdminSettingsScreen()),
    ],
  );
});
