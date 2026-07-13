enum AppEnv { dev, production }

class AppEnvironment {
  // *** غير هنا للسويتش بين السيرفرات ***
  static const AppEnv current = AppEnv.dev;

  static String get baseUrl {
    switch (current) {
      case AppEnv.dev:
        return 'https://api.smartskoolapp.online';
      case AppEnv.production:
        return 'https://api.smartskoolapp.online';
    }
  }

  static bool get isDev => current == AppEnv.dev;
  static bool get isProduction => current == AppEnv.production;
}
