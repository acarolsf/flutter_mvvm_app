abstract class AppEnvironment {
  // Environment values
  static const String baseUrl = String.fromEnvironment('BASE_URL', defaultValue: "");
  static const String apiKey = String.fromEnvironment('API_KEY');
}