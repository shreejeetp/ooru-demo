import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ooru/core/analytics/analytics_service.dart';
import 'package:ooru/features/onboarding/data/preferences_repository.dart';
import 'package:ooru/features/vocabulary/data/vocabulary_repository.dart';
import 'package:ooru/features/vocabulary/presentation/bloc/vocabulary_bloc.dart';
import 'package:ooru/mocks/bundled_content_source.dart';
import 'package:ooru/mocks/mock_backend_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/fakes.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late BundledContentSource content;
  late MockBackendStore store;
  late SharedPreferences sp;
  late MockVocabularyRepository repo;
  late RecordingAnalytics analytics;

  setUp(() async {
    (content, store, sp) = await mockBackend(prefs: {'ooru.learning_language': 'kn'});
    repo = MockVocabularyRepository(store, content);
    analytics = RecordingAnalytics();
    // Strong word: practised and right often. Weak word: mostly wrong.
    for (var i = 0; i < 6; i++) {
      await store.recordPractice('ga_namaskara', correct: true, ownSentence: i.isEven);
    }
    await store.recordPractice('ga_balakke', correct: false);
    await store.recordPractice('ga_balakke', correct: false);
    await store.recordPractice('ga_elli', correct: true);
    await store.flush();
  });

  VocabularyBloc build() => VocabularyBloc(vocabulary: repo, prefs: LocalPreferencesRepository(sp), analytics: analytics);

  blocTest<VocabularyBloc, VocabularyState>(
    'loads words with comprehension, weakest first',
    build: build,
    act: (b) => b.add(const VocabularyStarted()),
    wait: const Duration(milliseconds: 30),
    verify: (b) {
      final s = b.state;
      expect(s.status, VocabularyStatus.ready);
      expect(s.all.length, 3);
      expect(s.visible.first.id, 'ga_balakke');
      expect(s.visible.last.id, 'ga_namaskara');
      final strong = s.all.firstWhere((w) => w.id == 'ga_namaskara');
      expect(strong.stats.timesPractised, 6);
      expect(strong.stats.timesUsedInOwnSentences, 3);
      expect(strong.weak, isFalse);
      expect(s.all.firstWhere((w) => w.id == 'ga_balakke').weak, isTrue);
      expect(s.expiredCount, 0);
      expect(analytics.count(AnalyticsEvent.vocabularyOpened), 1);
    },
  );

  blocTest<VocabularyBloc, VocabularyState>(
    'filters weak words and re-sorts',
    build: build,
    act: (b) async {
      b.add(const VocabularyStarted());
      await Future<void>.delayed(const Duration(milliseconds: 30));
      b
        ..add(const VocabularyFilterChanged(VocabFilter.weak))
        ..add(const VocabularySortChanged(VocabSort.alphabetical));
    },
    wait: const Duration(milliseconds: 30),
    verify: (b) {
      // ga_elli: 1/1 correct → 67%, not weak. ga_balakke: 0/2 → 25%.
      expect(b.state.visible.map((w) => w.id), ['ga_balakke']);
      expect(b.state.sort, VocabSort.alphabetical);
    },
  );

  blocTest<VocabularyBloc, VocabularyState>(
    'simulating days passed decays comprehension and expires words',
    build: build,
    act: (b) async {
      b.add(const VocabularyStarted());
      await Future<void>.delayed(const Duration(milliseconds: 30));
      await repo.simulateDaysPassed(10);
      await Future<void>.delayed(const Duration(milliseconds: 30));
      b.add(const VocabularyFilterChanged(VocabFilter.expired));
    },
    wait: const Duration(milliseconds: 30),
    verify: (b) {
      final s = b.state;
      expect(s.expiredCount, greaterThanOrEqualTo(2));
      expect(s.visible.map((w) => w.id), containsAll(['ga_balakke', 'ga_elli']));
      final strong = s.all.firstWhere((w) => w.id == 'ga_namaskara');
      expect(strong.comprehension, lessThan(0.9), reason: 'decays too, just more slowly');
      expect(strong.comprehension, greaterThan(s.all.firstWhere((w) => w.id == 'ga_elli').comprehension));
    },
  );

  blocTest<VocabularyBloc, VocabularyState>(
    'BACKEND=real: shows the not-implemented failure',
    build: () => VocabularyBloc(
      vocabulary: RealVocabularyRepository(),
      prefs: LocalPreferencesRepository(sp),
      analytics: analytics,
    ),
    act: (b) => b.add(const VocabularyStarted()),
    wait: const Duration(milliseconds: 30),
    verify: (b) {
      expect(b.state.status, VocabularyStatus.failure);
      expect(b.state.failure!.message, contains('RealVocabularyRepository'));
    },
  );
}
