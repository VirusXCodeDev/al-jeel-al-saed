enum AppEnv { dev, production }

class AppEnvironment {
  // *** غير هنا للسويتش بين السيرفرات ***
  static const AppEnv current = AppEnv.dev;

  static String get baseUrl {
    switch (current) {
      case AppEnv.dev:
        return 'https://next-server.zeinakhazina.com';
      case AppEnv.production:
        return 'https://api.zenakhazena.com';
    }
  }

  static bool get isDev => current == AppEnv.dev;
  static bool get isProduction => current == AppEnv.production;
}
