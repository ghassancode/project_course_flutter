import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:home_decore_app/core/user_session_service.dart';
import 'package:home_decore_app/services/auth_service.dart';
import 'package:home_decore_app/services/furniture_service.dart';

GetIt getIt = GetIt.instance;

Future<void> setupServiceLocator() async {
  // SharedPreferences
  final sharedPrefs = await SharedPreferences.getInstance();
  getIt.registerSingleton<SharedPreferences>(sharedPrefs);

  // Core Service
  getIt.registerSingleton<UserSessionService>(
    UserSessionService(sharedPreferences: getIt<SharedPreferences>()),
  );

  // API Services
  getIt.registerLazySingleton(() => AuthService());
  getIt.registerLazySingleton(() => FurnitureService());
}
