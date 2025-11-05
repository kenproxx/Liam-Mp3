import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../config/app_config.dart';
import '../../services/audio/audio_service.dart';
import '../../services/download/download_service.dart';
import '../../services/network/network_service.dart';
import '../../services/auth/auth_service.dart';
import '../../data/sources/remote/api_client.dart';
import '../../data/sources/local/local_storage.dart';
import '../../data/repositories/catalog_repository.dart';
import '../../data/repositories/auth_repository.dart';
import '../../data/repositories/download_repository.dart';

final getIt = GetIt.instance;

Future<void> configureDependencies() async {
  // External dependencies
  final sharedPreferences = await SharedPreferences.getInstance();
  getIt.registerSingleton<SharedPreferences>(sharedPreferences);

  // Dio
  final dio = Dio(
    BaseOptions(
      baseUrl: AppConfig.instance.apiBaseUrl,
      connectTimeout: Duration(milliseconds: AppConfig.instance.connectTimeout),
      receiveTimeout: Duration(milliseconds: AppConfig.instance.receiveTimeout),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ),
  );

  if (AppConfig.instance.enableLogging) {
    dio.interceptors.add(
      LogInterceptor(
        requestBody: true,
        responseBody: true,
      ),
    );
  }

  getIt.registerSingleton<Dio>(dio);

  // Local Storage
  getIt.registerLazySingleton<LocalStorage>(
    () => LocalStorage(getIt<SharedPreferences>()),
  );

  // API Client
  getIt.registerLazySingleton<ApiClient>(
    () => ApiClient(getIt<Dio>()),
  );

  // Services
  getIt.registerLazySingleton<NetworkService>(
    () => NetworkService(),
  );

  getIt.registerLazySingleton<AuthService>(
    () => AuthService(getIt<LocalStorage>()),
  );

  getIt.registerLazySingleton<AudioPlayerService>(
    () => AudioPlayerService(),
  );

  getIt.registerLazySingleton<DownloadService>(
    () => DownloadService(),
  );

  // Repositories
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepository(
      apiClient: getIt<ApiClient>(),
      localStorage: getIt<LocalStorage>(),
      authService: getIt<AuthService>(),
    ),
  );

  getIt.registerLazySingleton<CatalogRepository>(
    () => CatalogRepository(
      apiClient: getIt<ApiClient>(),
    ),
  );

  getIt.registerLazySingleton<DownloadRepository>(
    () => DownloadRepository(
      downloadService: getIt<DownloadService>(),
      localStorage: getIt<LocalStorage>(),
    ),
  );
}
