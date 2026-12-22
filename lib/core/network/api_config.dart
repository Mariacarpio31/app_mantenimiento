abstract final class ApiConfig {
  static const baseUrl = String.fromEnvironment('API_BASE_URL');
  static const token = String.fromEnvironment('API_TOKEN');
  static bool get usarApi => baseUrl.isNotEmpty;
}
