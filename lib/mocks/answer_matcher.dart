import '../features/session/domain/session_protocol.dart';

enum MatchResult { correct, partial, wrong }

/// Lenient matcher for transliterated speech (mock stand-in for the
/// backend's ASR + LLM grading).
class AnswerMatcher {
  const AnswerMatcher();

  /// Lowercase, letters only, doubled letters collapsed, common
  /// transliteration variants unified (th→t, dh→d, w→v, z→j).
  static String normalize(String s) {
    var t = s.toLowerCase().replaceAll(RegExp(r'[^a-z\s]'), ' ');
    t = t.replaceAll('th', 't').replaceAll('dh', 'd').replaceAll('w', 'v').replaceAll('z', 'j');
    t = t.replaceAllMapped(RegExp(r'([a-z])\1+'), (m) => m[1]!);
    return t.replaceAll(RegExp(r'\s+'), ' ').trim();
  }

  static List<String> tokens(String s) =>
      normalize(s).split(' ').where((w) => w.isNotEmpty).toList();

  /// Correct when the reply contains every word of any accepted phrase.
  /// Partial when it shares a word (or a solid prefix) with one.
  MatchResult match(String heard, List<String> accepted) {
    final h = tokens(heard);
    if (h.isEmpty) return MatchResult.wrong;
    var partial = false;
    for (final phrase in accepted) {
      final p = tokens(phrase);
      if (p.isEmpty) continue;
      if (p.every(h.contains)) return MatchResult.correct;
      if (p.any(h.contains)) partial = true;
      if (h.any((w) => w.length >= 3 && p.any((x) => x != w && x.startsWith(w)))) {
        partial = true;
      }
    }
    return partial ? MatchResult.partial : MatchResult.wrong;
  }
}

class ClassifiedUtterance {
  const ClassifiedUtterance(this.intent, {this.subject});
  final UtteranceIntent intent;

  /// For questions: the word being asked about.
  final String? subject;
}

/// Mock intent classification. The real backend uses an LLM, so learners
/// can phrase things however they like; this regex version is just good
/// enough for the simulator's phrasings.
class MockIntentClassifier {
  const MockIntentClassifier();

  static final _question = [
    RegExp(r"what\s+(?:does|is|'s)\s+(.+?)\s+mean"),
    RegExp(r'meaning\s+of\s+(.+)'),
    RegExp(r"what\s+(?:is|'s)\s+(.+?)\s+in\s+(?:english|hindi)"),
  ];
  static final _repeat = RegExp(r"\b(again|repeat|pardon|didn'?t (catch|hear))\b");
  static final _slower = RegExp(r'\bslow(er|ly)?\b');
  static final _skip = RegExp(r'\b(skip|next one|move on)\b');
  static final _yes = RegExp(r'^(houdu|haudu|yes|yeah|yep|ha+n?|sari|correct|right)\b');
  static final _no = RegExp(r'^(illa|no|nope|alla|nahi|wrong)\b');

  ClassifiedUtterance classify(String text, {bool expectingConfirmation = false}) {
    final t = text.toLowerCase().replaceAll(RegExp(r'[?!.,]'), '').trim();
    if (t.isEmpty) return const ClassifiedUtterance(UtteranceIntent.silence);
    if (expectingConfirmation) {
      if (_yes.hasMatch(t)) return const ClassifiedUtterance(UtteranceIntent.confirm);
      if (_no.hasMatch(t)) return const ClassifiedUtterance(UtteranceIntent.deny);
    }
    for (final r in _question) {
      final m = r.firstMatch(t);
      if (m != null) return ClassifiedUtterance(UtteranceIntent.question, subject: m[1]!.trim());
    }
    if (_slower.hasMatch(t)) return const ClassifiedUtterance(UtteranceIntent.slower);
    if (_repeat.hasMatch(t)) return const ClassifiedUtterance(UtteranceIntent.repeat);
    if (_skip.hasMatch(t)) return const ClassifiedUtterance(UtteranceIntent.skip);
    return const ClassifiedUtterance(UtteranceIntent.answer);
  }
}
