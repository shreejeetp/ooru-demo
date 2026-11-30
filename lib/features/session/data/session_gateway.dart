import 'dart:async';

import 'package:talker/talker.dart';

import '../../../core/errors/failure.dart';
import '../../../core/network/api_config.dart';
import '../../../mocks/answer_simulator.dart';
import '../../../mocks/bundled_content_source.dart';
import '../../../mocks/mock_backend_store.dart';
import '../../../mocks/mock_session_engine.dart';
import '../domain/session_protocol.dart';

/// Opens a live session. Mirrors the future WebSocket protocol: the client
/// sends [ClientEvent]s and receives a stream of [ServerEvent]s.
abstract interface class SessionGateway {
  Future<SessionConnection> connect({
    required String sessionId,
    required String userId,
    required String language,
  });
}

abstract interface class SessionConnection {
  Stream<ServerEvent> get events;
  void send(ClientEvent event);
  Future<void> close();
}

class MockSessionGateway implements SessionGateway {
  MockSessionGateway({
    required this.content,
    required this.store,
    required this.simulator,
    this.talker,
    this.timing = EngineTiming.realistic,
  });

  final BundledContentSource content;
  final MockBackendStore store;
  final AnswerSimulator simulator;
  final Talker? talker;
  final EngineTiming timing;

  @override
  Future<SessionConnection> connect({
    required String sessionId,
    required String userId,
    required String language,
  }) async {
    final engine = MockSessionEngine(
      sessionId: sessionId,
      language: language,
      content: content,
      store: store,
      simulator: simulator,
      talker: talker,
      timing: timing,
    );
    return _MockConnection(engine);
  }
}

class _MockConnection implements SessionConnection {
  _MockConnection(this._engine);
  final MockSessionEngine _engine;

  @override
  Stream<ServerEvent> get events => _engine.events;

  /// Delivered asynchronously, like a network hop.
  @override
  void send(ClientEvent event) => scheduleMicrotask(() => _engine.handle(event));

  @override
  Future<void> close() => _engine.dispose();
}

/// TODO(backend): open `ApiConfig.sessionSocket(sessionId)` with
/// web_socket_channel, encode [ClientEvent.toJson] frames and decode
/// frames with [ServerEvent.fromJson].
class RealSessionGateway implements SessionGateway {
  RealSessionGateway([this.api = const ApiConfig()]);
  final ApiConfig api;

  @override
  Future<SessionConnection> connect({
    required String sessionId,
    required String userId,
    required String language,
  }) =>
      throw UnimplementedError(notImplemented(
        'SessionGateway.connect (${api.sessionSocket(sessionId)})',
        'lib/features/session/data/session_gateway.dart (RealSessionGateway)',
      ));
}
