import 'package:posthog_flutter/posthog_flutter.dart';
import 'package:talker/talker.dart';

/// All product analytics events. Names are the wire names.
enum AnalyticsEvent {
  appOpened('app_opened'),
  languageSelected('language_selected'),
  sessionStarted('session_started'),
  sessionPaused('session_paused'),
  sessionResumed('session_resumed'),
  sessionEnded('session_ended'),
  stepCompleted('step_completed'),
  levelPassed('level_passed'),
  roleplayFailed('roleplay_failed'),
  forcePassed('force_passed'),
  turnCompleted('turn_completed'),
  readbackTriggered('readback_triggered'),
  silenceHintGiven('silence_hint_given'),
  userQuestionAsked('user_question_asked'),
  vocabularyOpened('vocabulary_opened'),
  wordReplayed('word_replayed'),
  reportViewed('report_viewed'),
  feedbackSubmitted('feedback_submitted'),
  providerError('provider_error'),
  ttsFallbackUsed('tts_fallback_used');

  const AnalyticsEvent(this.wireName);
  final String wireName;
}

abstract interface class AnalyticsService {
  Future<void> identify(String userId);
  Future<void> track(AnalyticsEvent event, [Map<String, Object> props]);
}

/// Property keys that must never leave the device: raw audio and transcripts.
const _forbiddenKeys = {
  'audio',
  'bytes',
  'transcript',
  'text',
  'heard_text',
  'comment',
  'script',
};

/// Strips any property that could carry user speech or free text.
Map<String, Object> sanitizeAnalyticsProps(Map<String, Object> props) => {
      for (final e in props.entries)
        if (!_forbiddenKeys.contains(e.key)) e.key: e.value,
    };

/// Used in mock mode and whenever no PostHog key is configured.
class ConsoleAnalyticsService implements AnalyticsService {
  ConsoleAnalyticsService(this._talker);
  final Talker _talker;

  @override
  Future<void> identify(String userId) async =>
      _talker.debug('analytics.identify');

  @override
  Future<void> track(AnalyticsEvent event, [Map<String, Object> props = const {}]) async {
    _talker.info('analytics ${event.wireName} ${sanitizeAnalyticsProps(props)}');
  }
}

class PosthogAnalyticsService implements AnalyticsService {
  PosthogAnalyticsService(this._talker);
  final Talker _talker;

  static Future<void> setup({required String key, required String host}) async {
    final config = PostHogConfig(key)
      ..host = host
      ..captureApplicationLifecycleEvents = true;
    await Posthog().setup(config);
  }

  @override
  Future<void> identify(String userId) => Posthog().identify(userId: userId);

  @override
  Future<void> track(AnalyticsEvent event, [Map<String, Object> props = const {}]) async {
    try {
      await Posthog().capture(
        eventName: event.wireName,
        properties: sanitizeAnalyticsProps(props),
      );
    } catch (e, st) {
      _talker.handle(e, st, 'posthog capture failed');
    }
  }
}
