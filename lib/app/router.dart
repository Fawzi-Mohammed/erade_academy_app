import 'package:erade_academy_app/features/auth/presentation/pages/auth_gate_page.dart';
import 'package:erade_academy_app/features/auth/presentation/pages/forget_password_page.dart';
import 'package:erade_academy_app/features/auth/presentation/pages/login_page.dart';
import 'package:erade_academy_app/features/auth/presentation/pages/reset_password_page.dart';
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
    GoRoute(
      path: AppRoutes.forgetPassword,
      builder: (context, state) => const ForgetPasswordPage(),
    ),
    GoRoute(
      path: AppRoutes.resetPassword,
      builder: (context, state) => ResetPasswordPage(
        email: state.uri.queryParameters['email'],
        token: state.uri.queryParameters['token'],
      ),
    ),
  ],
);
