import 'package:get_it/get_it.dart';
import 'package:user_feedback/database/app_database.dart';
import 'package:user_feedback/services/auth_service.dart';
import 'package:user_feedback/services/db_service.dart';
import 'package:user_feedback/services/storage_service.dart';

final sl = GetIt.instance;

void setupLocator() {
  sl.registerLazySingleton<AuthService>(() => AuthService());
  sl.registerLazySingleton<AppDatabase>(() => AppDatabase());
  sl.registerLazySingleton<DbService>(() => DbService(sl<AppDatabase>()));
  sl.registerLazySingleton<StorageService>(() => StorageService());
}
