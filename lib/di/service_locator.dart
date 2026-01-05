import 'package:get_it/get_it.dart';
import '../services/api_service.dart';
import '../services/storage_service.dart';
import '../data/data_sources/car_remote_data_source.dart';
import '../data/data_sources/car_local_data_source.dart';
import '../data/repositories/car_repository_impl.dart';
import '../domain/repositories/car_repository.dart';

final getIt = GetIt.instance;

Future<void> setupServiceLocator() async {
  getIt.registerLazySingleton<ApiService>(() => ApiService());
  getIt.registerLazySingleton<StorageService>(() => StorageService());

  getIt.registerLazySingleton<CarRemoteDataSource>(
    () => CarRemoteDataSource(getIt<ApiService>()),
  );
  getIt.registerLazySingleton<CarLocalDataSource>(
    () => CarLocalDataSource(getIt<StorageService>()),
  );

  getIt.registerLazySingleton<CarRepository>(
    () => CarRepositoryImpl(
      getIt<CarRemoteDataSource>(),
      getIt<CarLocalDataSource>(),
    ),
  );
}
