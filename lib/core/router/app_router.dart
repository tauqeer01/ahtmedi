import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/screens/welcome_login_screen.dart';
import '../../features/auth/screens/splash_screen.dart';
import '../../features/auth/screens/register_screen.dart';
import '../../features/auth/screens/otp_verification_screen.dart';
import '../../features/auth/screens/forgot_password_screen.dart';
import '../../features/auth/screens/verification_success_screen.dart';
import '../../features/auth/screens/onboarding_screen.dart';
import '../../features/auth/screens/exam_selection_screen.dart';
import '../../features/dashboard/screens/dashboard_screen.dart';
import '../../features/quiz/screens/mock_test_series_screen.dart';
import '../../features/quiz/screens/quiz_screen.dart';
import '../../features/quiz/screens/results_review_screen.dart';
import '../../features/quiz/screens/review_solutions_screen.dart';
import '../../features/study/screens/study_library_screen.dart';
import '../../features/study/screens/study_material_list_screen.dart';
import '../../features/study/screens/study_material_reading_screen.dart';
import '../../features/study/screens/video_lesson_screen.dart';
import '../../features/analytics/screens/performance_analytics_screen.dart';
import '../../features/analytics/screens/peer_comparison_screen.dart';
import '../../features/analytics/screens/leaderboard_screen.dart';
import '../../features/analytics/screens/subject_progress_screen.dart';
import '../../features/planner/screens/study_planner_screen.dart';
import '../../features/planner/screens/daily_goals_screen.dart';
import '../../features/profile/screens/profile_screen.dart';
import '../../features/profile/screens/edit_profile_screen.dart';
import '../../features/profile/screens/more_menu_screen.dart';
import '../../features/premium/screens/premium_plans_screen.dart';
import '../../features/premium/screens/payment_checkout_screen.dart';
import '../../features/premium/screens/subscription_success_screen.dart';
import '../../features/premium/screens/referral_screen.dart';
import '../../features/premium/screens/referral_tracking_screen.dart';
import '../../features/other/screens/doubt_resolution_screen.dart';
import '../../features/other/screens/activity_center_screen.dart';
import '../../features/other/screens/downloads_screen.dart';
import '../../features/other/screens/notification_center_screen.dart';
import '../../features/quiz/screens/bookmarked_questions_screen.dart';
import '../../features/quiz/screens/previous_year_questions_screen.dart';
import '../../features/quiz/screens/practice_mode_screen.dart';
import '../../shared/widgets/main_shell.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorKey = GlobalKey<NavigatorState>();

final GoRouter appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/splash',
  routes: [
    // Splash
    GoRoute(
      path: '/splash',
      builder: (context, state) => const SplashScreen(),
    ),
    // Auth Routes
    GoRoute(
      path: '/login',
      builder: (context, state) => const WelcomeLoginScreen(),
    ),
    GoRoute(
      path: '/register',
      builder: (context, state) => const RegisterScreen(),
    ),
    GoRoute(
      path: '/otp-verification',
      builder: (context, state) => const OtpVerificationScreen(),
    ),
    GoRoute(
      path: '/forgot-password',
      builder: (context, state) => const ForgotPasswordScreen(),
    ),
    GoRoute(
      path: '/verification-success',
      builder: (context, state) => const VerificationSuccessScreen(),
    ),
    GoRoute(
      path: '/onboarding',
      builder: (context, state) => const OnboardingScreen(),
    ),
    GoRoute(
      path: '/exam-selection',
      builder: (context, state) => const ExamSelectionScreen(),
    ),

    // Main Shell with Bottom Navigation
    ShellRoute(
      navigatorKey: _shellNavigatorKey,
      builder: (context, state, child) => MainShell(child: child),
      routes: [
        GoRoute(
          path: '/home',
          pageBuilder: (context, state) => const NoTransitionPage(
            child: DashboardScreen(),
          ),
        ),
        GoRoute(
          path: '/tests',
          pageBuilder: (context, state) => const NoTransitionPage(
            child: MockTestSeriesScreen(),
          ),
        ),
        GoRoute(
          path: '/library',
          pageBuilder: (context, state) => const NoTransitionPage(
            child: StudyLibraryScreen(),
          ),
        ),
        GoRoute(
          path: '/profile',
          pageBuilder: (context, state) => const NoTransitionPage(
            child: ProfileScreen(),
          ),
        ),
      ],
    ),

    // Quiz Routes
    GoRoute(
      path: '/quiz/:testId',
      builder: (context, state) => QuizScreen(
        testId: state.pathParameters['testId'] ?? '1',
      ),
    ),
    GoRoute(
      path: '/results/:testId',
      builder: (context, state) => ResultsReviewScreen(
        testId: state.pathParameters['testId'] ?? '1',
      ),
    ),
    GoRoute(
      path: '/review-solutions/:testId',
      builder: (context, state) => ReviewSolutionsScreen(
        testId: state.pathParameters['testId'] ?? '1',
      ),
    ),

    // Study Routes
    GoRoute(
      path: '/study-materials/:subjectIndex',
      builder: (context, state) => StudyMaterialListScreen(
        subjectIndex: int.parse(state.pathParameters['subjectIndex'] ?? '0'),
      ),
    ),
    GoRoute(
      path: '/study-reading/:materialId',
      builder: (context, state) => StudyMaterialReadingScreen(
        materialId: state.pathParameters['materialId'] ?? '1',
      ),
    ),
    GoRoute(
      path: '/video-lesson/:materialId',
      builder: (context, state) => VideoLessonScreen(
        materialId: state.pathParameters['materialId'] ?? '1',
      ),
    ),

    // Analytics Routes
    GoRoute(
      path: '/performance',
      builder: (context, state) => const PerformanceAnalyticsScreen(),
    ),
    GoRoute(
      path: '/peer-comparison',
      builder: (context, state) => const PeerComparisonScreen(),
    ),
    GoRoute(
      path: '/leaderboard',
      builder: (context, state) => const LeaderboardScreen(),
    ),
    GoRoute(
      path: '/subject-progress/:subjectIndex',
      builder: (context, state) => SubjectProgressScreen(
        subjectIndex: int.parse(state.pathParameters['subjectIndex'] ?? '0'),
      ),
    ),

    // Planner Routes
    GoRoute(
      path: '/planner',
      builder: (context, state) => const StudyPlannerScreen(),
    ),
    GoRoute(
      path: '/daily-goals',
      builder: (context, state) => const DailyGoalsScreen(),
    ),

    // Profile Routes
    GoRoute(
      path: '/edit-profile',
      builder: (context, state) => const EditProfileScreen(),
    ),
    GoRoute(
      path: '/more-menu',
      builder: (context, state) => const MoreMenuScreen(),
    ),

    // Premium Routes
    GoRoute(
      path: '/premium-plans',
      builder: (context, state) => const PremiumPlansScreen(),
    ),
    GoRoute(
      path: '/payment-checkout',
      builder: (context, state) => const PaymentCheckoutScreen(),
    ),
    GoRoute(
      path: '/subscription-success',
      builder: (context, state) => const SubscriptionSuccessScreen(),
    ),
    GoRoute(
      path: '/referral',
      builder: (context, state) => const ReferralScreen(),
    ),
    GoRoute(
      path: '/referral-tracking',
      builder: (context, state) => const ReferralTrackingScreen(),
    ),

    // Other Routes
    GoRoute(
      path: '/doubt-resolution',
      builder: (context, state) => const DoubtResolutionScreen(),
    ),
    GoRoute(
      path: '/activity-center',
      builder: (context, state) => const ActivityCenterScreen(),
    ),
    GoRoute(
      path: '/downloads',
      builder: (context, state) => const DownloadsScreen(),
    ),

    // New Feature Routes
    GoRoute(
      path: '/notifications',
      builder: (context, state) => const NotificationCenterScreen(),
    ),
    GoRoute(
      path: '/bookmarks',
      builder: (context, state) => const BookmarkedQuestionsScreen(),
    ),
    GoRoute(
      path: '/previous-year-questions',
      builder: (context, state) => const PreviousYearQuestionsScreen(),
    ),
    GoRoute(
      path: '/practice-mode',
      builder: (context, state) => const PracticeModeScreen(),
    ),
  ],
);
