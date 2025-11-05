enum Environment {
  dev,
  staging,
  prod,
}

class AppConfig {
  final Environment environment;
  final String apiBaseUrl;
  final String apiKey;
  final bool enableLogging;
  final int connectTimeout;
  final int receiveTimeout;

  const AppConfig._({
    required this.environment,
    required this.apiBaseUrl,
    required this.apiKey,
    required this.enableLogging,
    required this.connectTimeout,
    required this.receiveTimeout,
  });

  factory AppConfig.dev() {
    return const AppConfig._(
      environment: Environment.dev,
      apiBaseUrl: 'https://api-dev.musicapp.com',
      apiKey: 'dev_api_key_12345',
      enableLogging: true,
      connectTimeout: 30000,
      receiveTimeout: 30000,
    );
  }

  factory AppConfig.staging() {
    return const AppConfig._(
      environment: Environment.staging,
      apiBaseUrl: 'https://api-staging.musicapp.com',
      apiKey: 'staging_api_key_67890',
      enableLogging: true,
      connectTimeout: 30000,
      receiveTimeout: 30000,
    );
  }

  factory AppConfig.prod() {
    return const AppConfig._(
      environment: Environment.prod,
      apiBaseUrl: 'https://api.musicapp.com',
      apiKey: 'prod_api_key_abcdef',
      enableLogging: false,
      connectTimeout: 15000,
      receiveTimeout: 15000,
    );
  }

  static late AppConfig _instance;

  static void initialize(AppConfig config) {
    _instance = config;
  }

  static AppConfig get instance => _instance;
}
