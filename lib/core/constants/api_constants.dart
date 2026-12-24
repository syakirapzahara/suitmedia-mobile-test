class ApiConstants {
  ApiConstants._();

  static const String baseUrl = 'https://reqres.in/api';
  static const String usersEndpoint = '/users';
  static const int defaultPerPage = 10;

  /// Passed at build/run time via:
  /// `flutter run --dart-define-from-file=.env`
  /// or `flutter run --dart-define=REQRES_API_KEY=your_key`
  static const String apiKey = String.fromEnvironment('REQRES_API_KEY');
}
