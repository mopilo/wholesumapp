enum AppEnv { staging, production }

class AppConfig {
  static late AppEnv _appEnv;

  static void setAppEnv(AppEnv env) => _appEnv = env;

  static bool get _isProduction => _appEnv == AppEnv.production;

  static String get appName => "Wholesum";

  static String get baseUrl => _isProduction
      ? "https://your-production-api.com/api/"
      : "https://your-staging-api.com/api/";
}
