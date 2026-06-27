class EnvConfig {
  static const String jsonPlaceholderBaseUrl = String.fromEnvironment(
    'JSON_PLACEHOLDER_BASE_URL',
    defaultValue: 'https://jsonplaceholder.typicode.com',
  );
}
