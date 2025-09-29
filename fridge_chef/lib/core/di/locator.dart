import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:fridge_chef/core/services/api_service.dart';
import 'package:fridge_chef/core/config/app_config.dart';
import 'package:fridge_chef/core/services/auth_service.dart';
import 'package:fridge_chef/core/services/camera_service.dart';
import 'package:fridge_chef/core/services/speech_service.dart';
import 'package:fridge_chef/core/services/notification_service.dart';

final GetIt locator = GetIt.instance;

Future<void> setupLocator() async {
  // External
  locator.registerLazySingleton<Dio>(() => Dio());
  locator.registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance);

  // Services
  locator.registerLazySingleton<ApiService>(() => ApiService(
        httpClient: locator<Dio>(),
        baseUrl: AppConfig.apiBaseUrl,
      ));

  locator.registerLazySingleton<AuthService>(() => AuthService(locator<FirebaseAuth>()));
  locator.registerLazySingleton<CameraService>(() => CameraService());
  locator.registerLazySingleton<SpeechService>(() => SpeechService());
  locator.registerLazySingleton<NotificationService>(() => NotificationService());
}


