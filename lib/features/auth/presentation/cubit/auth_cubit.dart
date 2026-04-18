import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:erade_academy_app/features/auth/domain/usecases/forgot_password_use_case.dart';
import 'package:erade_academy_app/features/auth/domain/usecases/get_authenticated_user_use_case.dart';
import 'package:erade_academy_app/features/auth/domain/usecases/login_use_case.dart';
import 'package:erade_academy_app/features/auth/domain/usecases/logout_use_case.dart';
import 'package:erade_academy_app/features/auth/domain/usecases/register_use_case.dart';
import 'package:erade_academy_app/features/auth/domain/usecases/reset_password_use_case.dart';

import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit({
    required LoginUseCase loginUseCase,
    required RegisterUseCase registerUseCase,
    required ForgotPasswordUseCase forgotPasswordUseCase,
    required ResetPasswordUseCase resetPasswordUseCase,
    required GetAuthenticatedUserUseCase getAuthenticatedUserUseCase,
    required LogoutUseCase logoutUseCase,
  }) : _loginUseCase = loginUseCase,
       _registerUseCase = registerUseCase,
       _forgotPasswordUseCase = forgotPasswordUseCase,
       _resetPasswordUseCase = resetPasswordUseCase,
       _getAuthenticatedUserUseCase = getAuthenticatedUserUseCase,
       _logoutUseCase = logoutUseCase,
       super(const AuthState());

  final LoginUseCase _loginUseCase;
  final RegisterUseCase _registerUseCase;
  final ForgotPasswordUseCase _forgotPasswordUseCase;
  final ResetPasswordUseCase _resetPasswordUseCase;
  final GetAuthenticatedUserUseCase _getAuthenticatedUserUseCase;
  final LogoutUseCase _logoutUseCase;

  Future<void> login({required String email, required String password}) async {
    emit(state.copyWith(status: AuthRequestStatus.loading, message: ''));

    final result = await _loginUseCase(email: email, password: password);

    result.fold(
      (failure) => emit(
        state.copyWith(
          status: AuthRequestStatus.failure,
          message: failure.message,
        ),
      ),
      (response) => emit(
        state.copyWith(
          status: AuthRequestStatus.success,
          message: response.message,
          user: response.user,
          token: response.token,
        ),
      ),
    );
  }

  Future<void> register({
    required String name,
    required String username,
    required String email,
    required String phoneNumber,
    required String academicStatus,
    required String password,
    required String passwordConfirmation,
  }) async {
    emit(state.copyWith(status: AuthRequestStatus.loading, message: ''));

    final result = await _registerUseCase(
      name: name,
      username: username,
      email: email,
      phoneNumber: phoneNumber,
      academicStatus: academicStatus,
      password: password,
      passwordConfirmation: passwordConfirmation,
    );

    result.fold(
      (failure) => emit(
        state.copyWith(
          status: AuthRequestStatus.failure,
          message: failure.message,
        ),
      ),
      (response) => emit(
        state.copyWith(
          status: AuthRequestStatus.success,
          message: response.message,
          user: response.user,
          token: response.token,
        ),
      ),
    );
  }

  Future<void> forgotPassword({required String email}) async {
    emit(state.copyWith(status: AuthRequestStatus.loading, message: ''));

    final result = await _forgotPasswordUseCase(email: email);

    result.fold(
      (failure) => emit(
        state.copyWith(
          status: AuthRequestStatus.failure,
          message: failure.message,
        ),
      ),
      (message) => emit(
        state.copyWith(status: AuthRequestStatus.success, message: message),
      ),
    );
  }

  Future<void> resetPassword({
    required String token,
    required String email,
    required String password,
    required String passwordConfirmation,
  }) async {
    emit(state.copyWith(status: AuthRequestStatus.loading, message: ''));

    final result = await _resetPasswordUseCase(
      token: token,
      email: email,
      password: password,
      passwordConfirmation: passwordConfirmation,
    );

    result.fold(
      (failure) => emit(
        state.copyWith(
          status: AuthRequestStatus.failure,
          message: failure.message,
        ),
      ),
      (message) => emit(
        state.copyWith(status: AuthRequestStatus.success, message: message),
      ),
    );
  }

  Future<void> getAuthenticatedUser() async {
    emit(state.copyWith(status: AuthRequestStatus.loading, message: ''));

    final result = await _getAuthenticatedUserUseCase();

    result.fold(
      (failure) => emit(
        state.copyWith(
          status: AuthRequestStatus.failure,
          message: failure.message,
        ),
      ),
      (user) => emit(
        state.copyWith(
          status: AuthRequestStatus.success,
          user: user,
          message: 'User loaded successfully.',
        ),
      ),
    );
  }

  Future<void> logout() async {
    emit(state.copyWith(status: AuthRequestStatus.loading, message: ''));

    final result = await _logoutUseCase();

    result.fold(
      (failure) => emit(
        state.copyWith(
          status: AuthRequestStatus.failure,
          message: failure.message,
        ),
      ),
      (message) => emit(
        state.copyWith(
          status: AuthRequestStatus.success,
          message: message,
          token: '',
          clearUser: true,
        ),
      ),
    );
  }

  void clearState() {
    emit(const AuthState());
  }
}
