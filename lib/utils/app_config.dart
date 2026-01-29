enum Environment { dev, staging, prod }

class AppConfig {
  static late Map<String, dynamic> _config;

  static void setEnvironment(Environment env) {
    switch (env) {
      case Environment.dev:
        _config = _Config.devConfig;
        break;
      case Environment.staging:
        _config = _Config.stagingConfig;
        break;
      case Environment.prod:
        _config = _Config.prodConfig;
        break;
    }
  }

  static String get baseUrl => _config[_Config.baseUrl];
  static String get apiKey => _config[_Config.apiKey];
}

class _Config {
  static const baseUrl = "BASE_URL";
  static const apiKey = "API_KEY";

  static Map<String, dynamic> devConfig = {
    baseUrl: "https://dev.api.example.com",
    apiKey: "dev_key_123",
  };

  static Map<String, dynamic> stagingConfig = {
    baseUrl: "https://staging.api.example.com",
    apiKey: "staging_key_456",
  };

  static Map<String, dynamic> prodConfig = {
    baseUrl: "https://api.example.com",
    apiKey: String.fromEnvironment('PROD_API_KEY'), // Fetch from secure env
  };
}