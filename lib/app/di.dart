import 'package:dio/dio.dart';
import 'package:erade_academy_app/core/constants/app_api.dart';
import 'package:erade_academy_app/core/network/auth_interceptor.dart';
import 'package:erade_academy_app/core/services/local_storage_service.dart';
import 'package:erade_academy_app/core/services/secure_storage_service.dart';
import 'package:erade_academy_app/features/auth/data/data_sources/auth_remote_data_source.dart';
import 'package:erade_academy_app/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:erade_academy_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:erade_academy_app/features/auth/domain/usecases/forgot_password_use_case.dart';
import 'package:erade_academy_app/features/auth/domain/usecases/get_authenticated_user_use_case.dart';
import 'package:erade_academy_app/features/auth/domain/usecases/login_use_case.dart';
import 'package:erade_academy_app/features/auth/domain/usecases/logout_use_case.dart';
import 'package:erade_academy_app/features/auth/domain/usecases/register_use_case.dart';
import 'package:erade_academy_app/features/auth/domain/usecases/reset_password_use_case.dart';
import 'package:erade_academy_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:erade_academy_app/features/onboarding_splash/presentation/cubit/onboarding_cubit.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Di {
  Di._();

  static final GetIt sl = GetIt.instance;

  static Future<void> initDependencies() async {
    final prefs = await SharedPreferences.getInstance();
    const secureStorage = FlutterSecureStorage();

    sl.registerLazySingleton<SharedPreferences>(() => prefs);
    sl.registerLazySingleton<LocalStorageService>(
      () => LocalStorageService(sharedPreferences: sl<SharedPreferences>()),
    );
    sl.registerLazySingleton<SecureStorageService>(
      () => const SecureStorageService(storage: secureStorage),
    );

    sl.registerLazySingleton<AuthInterceptor>(
      () => AuthInterceptor(secureStorageService: sl<SecureStorageService>()),
    );

    sl.registerLazySingleton<Dio>(() {
      final dio = Dio(
        BaseOptions(
          baseUrl: AppApi.baseUrl,
          connectTimeout: const Duration(seconds: 15),
          sendTimeout: const Duration(seconds: 15),
          receiveTimeout: const Duration(seconds: 15),
          headers: const {
            'Accept': 'application/json',
            'Content-Type': 'application/json',
          },
        ),
      );
      dio.interceptors.add(sl<AuthInterceptor>());
      return dio;
    });

    sl.registerLazySingleton<AuthRemoteDataSource>(
      () => AuthRemoteDataSourceImpl(dio: sl<Dio>()),
    );

    sl.registerLazySingleton<AuthRepository>(
      () => AuthRepositoryImpl(
        remoteDataSource: sl<AuthRemoteDataSource>(),
        secureStorageService: sl<SecureStorageService>(),
      ),
    );

    sl.registerLazySingleton(() => LoginUseCase(sl<AuthRepository>()));
    sl.registerLazySingleton(() => RegisterUseCase(sl<AuthRepository>()));
    sl.registerLazySingleton(() => ForgotPasswordUseCase(sl<AuthRepository>()));
    sl.registerLazySingleton(() => ResetPasswordUseCase(sl<AuthRepository>()));
    sl.registerLazySingleton(
      () => GetAuthenticatedUserUseCase(sl<AuthRepository>()),
    );
    sl.registerLazySingleton(() => LogoutUseCase(sl<AuthRepository>()));

    sl.registerFactory(() => OnboardingCubit(sl<LocalStorageService>()));

    sl.registerFactory(
      () => AuthCubit(
        loginUseCase: sl<LoginUseCase>(),
        registerUseCase: sl<RegisterUseCase>(),
        forgotPasswordUseCase: sl<ForgotPasswordUseCase>(),
        resetPasswordUseCase: sl<ResetPasswordUseCase>(),
        getAuthenticatedUserUseCase: sl<GetAuthenticatedUserUseCase>(),
        logoutUseCase: sl<LogoutUseCase>(),
      ),
    );
  }
}
