import 'package:erade_academy_app/features/auth/presentation/pages/auth_gate_page.dart';
import 'package:erade_academy_app/features/auth/presentation/pages/login_page.dart';
import 'package:erade_academy_app/features/auth/presentation/pages/sign_up_page.dart';
import 'package:erade_academy_app/features/onboarding_splash/presentation/pages/onboarding_page.dart';
import 'package:erade_academy_app/features/onboarding_splash/presentation/pages/splash_page.dart';
import 'package:erade_academy_app/core/constants/app_routes.dart';
import 'package:go_router/go_router.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.splash,
  routes: [
    GoRoute(
      path: AppRoutes.splash,
      builder: (context, state) => const SplashPage(),
    ),
    GoRoute(
      path: AppRoutes.onboarding,
      builder: (context, state) => const OnboardingPage(),
    ),
    GoRoute(
      path: AppRoutes.authGate,
      builder: (context, state) => const AuthGatePage(),
    ),
    GoRoute(
      path: AppRoutes.login,
      builder: (context, state) => const LoginPage(),
    ),
    GoRoute(
      path: AppRoutes.signUp,
      builder: (context, state) => const SignUpPage(),
    ),
  ],
);
