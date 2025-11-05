import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'bootstrap/bootstrap.dart';
import 'src/core/config/app_config.dart';
import 'app.dart';

void main() async {
  await bootstrap(
    () => const ProviderScope(
      child: MusicApp(),
    ),
    appConfig: AppConfig.staging(),
  );
}
