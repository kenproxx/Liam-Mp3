import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:logger/logger.dart';
import '../src/core/config/app_config.dart';
import '../src/core/di/injection.dart';

final logger = Logger(
  printer: PrettyPrinter(
    methodCount: 0,
    errorMethodCount: 5,
    lineLength: 50,
    colors: true,
    printEmojis: true,
  ),
);

Future<void> bootstrap(
  FutureOr<Widget> Function() builder, {
  required AppConfig appConfig,
}) async {
  WidgetsFlutterBinding.ensureInitialized();

  // Set preferred orientations
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Initialize app configuration
  AppConfig.initialize(appConfig);

  // Setup dependency injection
  await configureDependencies();

  // Error handling
  FlutterError.onError = (details) {
    logger.e('Flutter Error', error: details.exception, stackTrace: details.stack);
  };

  runZonedGuarded(
    () async => runApp(await builder()),
    (error, stackTrace) {
      logger.e('Zoned Error', error: error, stackTrace: stackTrace);
    },
  );
}
