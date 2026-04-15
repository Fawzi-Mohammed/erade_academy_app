import 'package:erade_academy_app/core/services/local_storage_service.dart';
import 'package:erade_academy_app/features/onboarding_splash/presentation/cubit/onboarding_cubit.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Di {
  Di._();

  static final GetIt sl = GetIt.instance;

  static Future<void> initDependencies() async {
    final prefs = await SharedPreferences.getInstance();

    sl.registerLazySingleton<SharedPreferences>(() => prefs);
    sl.registerLazySingleton<LocalStorageService>(
      () => LocalStorageService(sharedPreferences: sl<SharedPreferences>()),
    );
     sl.registerFactory(
      () => OnboardingCubit(sl<LocalStorageService>()),
    );
  }
}
