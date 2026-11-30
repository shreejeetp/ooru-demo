import 'dart:async';
import 'dart:typed_data';

import 'package:ooru/core/analytics/analytics_service.dart';
import 'package:ooru/core/audio/audio_service.dart';
import 'package:ooru/features/session/data/session_gateway.dart';
import 'package:ooru/features/session/domain/session_protocol.dart';
import 'package:ooru/mocks/bundled_content_source.dart';
import 'package:ooru/mocks/mock_backend_store.dart';
import 'package:ooru/mocks/mock_session_engine.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Audio without platform channels. Speech completes immediately.
class FakeAudioService implements AudioService {
  FakeAudioService({this.permission = true});

  bool permission;
  bool _recording = false;
  final spoken = <SpeechRequest>[];
  int recordingsStarted = 0;
  int recordingsCancelled = 0;
  bool recordedWhileSpeaking = false;
  bool _speaking = false;
  final _level = StreamController<double>.broadcast();

  @override
  bool get isRecording => _recording;

  @override
  Stream<double> get inputLevel => _level.stream;

  @override
  Future<bool> ensureMicPermission() async => permission;

  @override
  Future<void> startRecording() async {
    if (_speaking) recordedWhileSpeaking = true;
    _recording = true;
    recordingsStarted++;
  }

  @override
  Future<Uint8List> stopRecording() async {
    _recording = false;
    return Uint8List.fromList(List.filled(32, 1));
  }

  @override
  Future<void> cancelRecording() async {
    if (_recording) recordingsCancelled++;
    _recording = false;
  }

  @override
  Future<void> speak(SpeechRequest request) async {
    _recording = false;
    _speaking = true;
    spoken.add(request);
    await Future<void>.delayed(Duration.zero);
    _speaking = false;
  }

  @override
  Future<void> stopSpeaking() async => _speaking = false;

  @override
  Future<void> dispose() => _level.close();
}

class RecordingAnalytics implements AnalyticsService {
  final events = <(AnalyticsEvent, Map<String, Object>)>[];

  Iterable<Map<String, Object>> of(AnalyticsEvent e) => events.where((x) => x.$1 == e).map((x) => x.$2);
  int count(AnalyticsEvent e) => of(e).length;

  @override
  Future<void> identify(String userId) async {}

  @override
  Future<void> track(AnalyticsEvent event, [Map<String, Object> props = const {}]) async =>
      events.add((event, props));
}

/// A connection whose server events are pushed by the test.
class ScriptedConnection implements SessionConnection {
  final controller = StreamController<ServerEvent>();
  final sent = <ClientEvent>[];
  bool closed = false;

  void push(ServerEvent e) => controller.add(e);

  @override
  Stream<ServerEvent> get events => controller.stream;

  @override
  void send(ClientEvent event) => sent.add(event);

  @override
  Future<void> close() async {
    closed = true;
  }
}

class ScriptedGateway implements SessionGateway {
  final connection = ScriptedConnection();
  @override
  Future<SessionConnection> connect({required String sessionId, required String userId, required String language}) async =>
      connection;
}

const fastTiming = EngineTiming(
  thinkMin: Duration.zero,
  thinkMax: Duration.zero,
  speechBase: Duration.zero,
  speechPerChar: Duration.zero,
  tick: Duration(milliseconds: 5),
);

/// Content + a fresh mock backend, with the content pack preloaded (so it
/// can be used inside fake_async).
Future<(BundledContentSource, MockBackendStore, SharedPreferences)> mockBackend({
  Map<String, Object> prefs = const {},
  Clock? clock,
}) async {
  SharedPreferences.setMockInitialValues(prefs);
  final sp = await SharedPreferences.getInstance();
  final content = BundledContentSource();
  await content.languages();
  await content.pack('kn');
  return (content, MockBackendStore(sp, clock: clock), sp);
}
