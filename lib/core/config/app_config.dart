/// Конфігурація середовища виконання (лаб. №7, завдання 1).
///
/// Значення передаються під час запуску або збирання параметром
/// `--dart-define-from-file`, тому для перемикання між dev і prod не
/// потрібно змінювати програмний код:
///
/// ```
/// flutter run -d chrome --dart-define-from-file=config/dev.json
/// flutter build web --dart-define-from-file=config/prod.json
/// ```
///
/// `String.fromEnvironment` і `bool.fromEnvironment` є константами часу
/// компіляції: значення вбудовуються у збірку, а невикористаний код
/// (наприклад, тестові кнопки Sentry у prod) може бути вилучений.
class AppConfig {
  AppConfig._();

  /// Назва середовища: `dev` або `prod`.
  static const env = String.fromEnvironment('APP_ENV', defaultValue: 'dev');

  /// Назва застосунку: заголовок вкладки браузера та бічної панелі.
  static const appName =
      String.fromEnvironment('APP_NAME', defaultValue: 'VolunteerHub DEV');

  /// Середовище, з яким Sentry групує звіти про помилки.
  static const sentryEnvironment = String.fromEnvironment(
    'SENTRY_ENVIRONMENT',
    defaultValue: 'development',
  );

  /// Стрічка «DEV» у правому верхньому куті екрана.
  static const showEnvBanner =
      bool.fromEnvironment('SHOW_ENV_BANNER', defaultValue: true);

  /// Тестові кнопки Sentry на екрані профілю.
  static const showDebugTools =
      bool.fromEnvironment('SHOW_DEBUG_TOOLS', defaultValue: true);

  static bool get isProd => env == 'prod';
}
