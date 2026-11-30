import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/errors/failure.dart';
import '../../../onboarding/data/preferences_repository.dart';
import '../../data/vocabulary_repository.dart';
import '../../domain/vocabulary_models.dart';

enum WordDetailStatus { loading, ready, notFound, failure }

class WordDetailState extends Equatable {
  const WordDetailState({this.status = WordDetailStatus.loading, this.word, this.failure});

  final WordDetailStatus status;
  final VocabularyWord? word;
  final Failure? failure;

  @override
  List<Object?> get props => [status, word, failure];
}

class WordDetailCubit extends Cubit<WordDetailState> {
  WordDetailCubit({required VocabularyRepository vocabulary, required PreferencesRepository prefs})
      : _repo = vocabulary,
        _prefs = prefs,
        super(const WordDetailState());

  final VocabularyRepository _repo;
  final PreferencesRepository _prefs;

  Future<void> load(String itemId) async {
    emit(const WordDetailState());
    try {
      final w = await _repo.getWord(_prefs.current.learningLanguage ?? 'kn', itemId);
      emit(WordDetailState(status: w == null ? WordDetailStatus.notFound : WordDetailStatus.ready, word: w));
    } catch (e) {
      emit(WordDetailState(status: WordDetailStatus.failure, failure: Failure.from(e)));
    }
  }
}
