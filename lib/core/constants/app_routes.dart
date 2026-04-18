class AppRoutes {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String authGate = '/auth-gate';
  static const String login = '/login';
  static const String signUp = '/sign-up';
  static const String forgetPassword = '/forget-password';
  static const String resetPassword = '/reset-password';

  static String resetPasswordWithParams({
    required String email,
    required String token,
  }) {
    final encodedEmail = Uri.encodeQueryComponent(email);
    final encodedToken = Uri.encodeQueryComponent(token);
    return '$resetPassword?email=$encodedEmail&token=$encodedToken';
  }

  const AppRoutes._();
}
