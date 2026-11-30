import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:just_audio/just_audio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';
import 'package:talker/talker.dart';

import '../analytics/analytics_service.dart';

enum SpeechVoice { tutor, character }

enum SpeechPace { normal, slow }

class SpeechRequest {
  const SpeechRequest({
    required this.text,
    required this.voice,
    this.audioRef,
    this.language = 'en-IN',
    this.pace = SpeechPace.normal,
  });

  final String text;
  final SpeechVoice voice;

  /// Asset name under `assets/audio/`, e.g. `kn/balakke.mp3`.
  final String? audioRef;

  /// BCP-47 tag for TTS, e.g. `kn-IN` for Kannada lines.
  final String language;
  final SpeechPace pace;
}

/// Wraps mic capture and speech playback.
///
/// Invariant: never records while speaking. [speak] cancels any active
/// recording and [startRecording] stops any active speech first.
abstract interface class AudioService {
  Future<bool> ensureMicPermission();
  Future<void> startRecording();

  /// Stops recording and returns the captured bytes (empty if nothing).
  Future<Uint8List> stopRecording();
  Future<void> cancelRecording();
  bool get isRecording;

  /// Normalised 0..1 mic level while recording.
  Stream<double> get inputLevel;

  /// Completes when playback has finished (or was stopped).
  Future<void> speak(SpeechRequest request);
  Future<void> stopSpeaking();
  Future<void> dispose();
}

class DeviceAudioService implements AudioService {
  DeviceAudioService({
    required Talker talker,
    required AnalyticsService analytics,
    AssetBundle? bundle,
  })  : _talker = talker,
        _analytics = analytics,
        _bundle = bundle ?? rootBundle;

  final Talker _talker;
  final AnalyticsService _analytics;
  final AssetBundle _bundle;

  final _recorder = AudioRecorder();
  final _player = AudioPlayer();
  final _tts = FlutterTts();
  final _level = StreamController<double>.broadcast();
  StreamSubscription<Amplitude>? _ampSub;
  bool _recording = false;
  bool _ttsReady = false;
  String? _path;

  @override
  bool get isRecording => _recording;

  @override
  Stream<double> get inputLevel => _level.stream;

  @override
  Future<bool> ensureMicPermission() async {
    try {
      return await _recorder.hasPermission();
    } catch (e, st) {
      _talker.handle(e, st, 'mic permission check failed');
      return false;
    }
  }

  @override
  Future<void> startRecording() async {
    await stopSpeaking();
    if (_recording) return;
    if (kIsWeb) {
      // Browsers record to a blob URL; AAC isn't available, Opus is.
      _path = null;
      await _recorder.start(
        const RecordConfig(encoder: AudioEncoder.opus, numChannels: 1),
        path: '',
      );
    } else {
      final dir = await getTemporaryDirectory();
      _path = '${dir.path}/ooru_turn_${DateTime.now().millisecondsSinceEpoch}.m4a';
      await _recorder.start(
        const RecordConfig(encoder: AudioEncoder.aacLc, numChannels: 1, sampleRate: 16000),
        path: _path!,
      );
    }
    _recording = true;
    _ampSub = _recorder
        .onAmplitudeChanged(const Duration(milliseconds: 120))
        .listen((a) => _level.add(((a.current + 50) / 50).clamp(0.0, 1.0)));
  }

  @override
  Future<Uint8List> stopRecording() async {
    if (!_recording) return Uint8List(0);
    _recording = false;
    await _ampSub?.cancel();
    _level.add(0);
    final path = await _recorder.stop() ?? _path;
    if (path == null) return Uint8List(0);
    if (kIsWeb) {
      // TODO(backend): fetch the blob URL's bytes once real audio is sent.
      // The mock backend only needs the turn to end.
      _talker.debug('web recording captured (blob, not uploaded in mock mode)');
      return Uint8List(0);
    }
    final file = File(path);
    if (!file.existsSync()) return Uint8List(0);
    final bytes = await file.readAsBytes();
    unawaited(file.delete().catchError((_) => file));
    return bytes;
  }

  @override
  Future<void> cancelRecording() async {
    if (!_recording) return;
    _recording = false;
    await _ampSub?.cancel();
    _level.add(0);
    await _recorder.cancel();
  }

  @override
  Future<void> speak(SpeechRequest request) async {
    await cancelRecording();
    final ref = request.audioRef;
    if (ref != null && await _assetExists('assets/audio/$ref')) {
      try {
        await _player.setAsset('assets/audio/$ref');
        await _player.setSpeed(request.pace == SpeechPace.slow ? 0.75 : 1.0);
        await _player.play();
        await _player.playerStateStream.firstWhere(
          (s) => s.processingState == ProcessingState.completed || !s.playing,
        );
        await _player.stop();
        return;
      } catch (e, st) {
        _talker.handle(e, st, 'audio asset playback failed: $ref');
      }
    }
    if (ref != null) {
      _talker.warning('audio asset missing: $ref; falling back to TTS');
      unawaited(_analytics.track(AnalyticsEvent.ttsFallbackUsed, {'audio_ref': ref}));
    }
    await _speakTts(request);
  }

  Future<void> _speakTts(SpeechRequest r) async {
    try {
      if (!_ttsReady) {
        await _tts.awaitSpeakCompletion(true);
        _ttsReady = true;
      }
      await _tts.setLanguage(r.language);
      // Distinct voices: the tutor is warm and even, characters are lower
      // and quicker so they're easy to tell apart.
      final isTutor = r.voice == SpeechVoice.tutor;
      await _tts.setPitch(isTutor ? 1.05 : 0.8);
      var rate = isTutor ? 0.48 : 0.55;
      if (r.pace == SpeechPace.slow) rate *= 0.6;
      await _tts.setSpeechRate(rate);
      await _tts.speak(r.text);
    } catch (e, st) {
      // Speech is best effort; captions carry the content regardless.
      _talker.handle(e, st, 'tts failed');
    }
  }

  Set<String>? _bundledAssets;

  /// Checks the asset manifest (loaded once) instead of fetching the file,
  /// so missing clips don't cause a network 404 per line on web.
  Future<bool> _assetExists(String key) async {
    try {
      _bundledAssets ??= (await AssetManifest.loadFromAssetBundle(_bundle)).listAssets().toSet();
      return _bundledAssets!.contains(key);
    } catch (_) {
      return false;
    }
  }

  @override
  Future<void> stopSpeaking() async {
    try {
      await _player.stop();
      await _tts.stop();
    } catch (e) {
      if (kDebugMode) _talker.debug('stopSpeaking: $e');
    }
  }

  @override
  Future<void> dispose() async {
    await cancelRecording();
    await stopSpeaking();
    await _player.dispose();
    await _recorder.dispose();
    await _level.close();
  }
}
