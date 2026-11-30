import '../../app/config/env.dart';

/// Endpoints the Real* implementations will use once the FastAPI backend lands.
class ApiConfig {
  const ApiConfig({this.baseUrl = Env.apiBaseUrl});

  final String baseUrl;

  Uri http(String path) => Uri.parse('$baseUrl$path');

  /// Live session socket. Messages are JSON-encoded ClientEvent/ServerEvent.
  Uri sessionSocket(String sessionId) {
    final base = Uri.parse(baseUrl);
    return base.replace(
      scheme: base.scheme == 'https' ? 'wss' : 'ws',
      path: '/v1/sessions/$sessionId/ws',
    );
  }
}
