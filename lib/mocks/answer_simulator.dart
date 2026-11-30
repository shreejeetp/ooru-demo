import 'dart:async';
import 'dart:math';

/// How the simulated learner answers. Switchable at runtime from the debug
/// overlay in debug builds.
enum SimulatorMode {
  auto('Auto (demo)', 'Mostly right first time, one deliberate mistake per lesson'),
  alwaysCorrect('Always correct', 'Every answer is right first time'),
  alwaysWrong('Always wrong', 'Never gets it (tests never-stuck rules)'),
  partial('Partial', 'Says only part of the phrase'),
  silence('Silence', 'Says nothing (silence hint after 6 s)'),
  lowConfidence('Low confidence', 'Mumbles: triggers read-back'),
  userQuestion('Ask a question', 'Next turn asks what a word means', oneShot: true),
  askRepeat('Ask to repeat', 'Next turn asks the tutor to repeat', oneShot: true),
  askSlower('Ask to slow down', 'Next turn asks for slower speech', oneShot: true),
  askSkip('Ask to skip', 'Next turn asks to skip', oneShot: true);

  const SimulatorMode(this.label, this.description, {this.oneShot = false});
  final String label;
  final String description;

  /// One-shot modes fire once, then fall back to [SimulatorMode.auto].
  final bool oneShot;
}

enum SimKind { answer, readbackConfirm }

class SimRequest {
  const SimRequest({
    required this.kind,
    this.expected = '',
    this.attempt = 1,
    this.distractors = const [],
    this.hard = false,
    this.demoMistake = false,
    this.askAbout,
  });

  final SimKind kind;

  /// The phrase a correct learner would say (transliterated).
  final String expected;

  /// 1-based answer attempt within the turn.
  final int attempt;

  /// Other taught phrases, used to produce plausible wrong answers.
  final List<String> distractors;

  /// A turn designed to trip the learner up (the role-play surprise on the
  /// first run). In [SimulatorMode.auto] it is answered wrong.
  final bool hard;

  /// The one turn per lesson where [SimulatorMode.auto] gets the first try
  /// wrong, so the demo shows the never-stuck feedback once.
  final bool demoMistake;

  /// Word the learner asks about in [SimulatorMode.userQuestion].
  final String? askAbout;
}

class SimulatedUtterance {
  const SimulatedUtterance(this.text, {this.confidence = 0.93});
  const SimulatedUtterance.silent() : text = '', confidence = 0;

  final String text;
  final double confidence;
  bool get isSilent => text.trim().isEmpty;

  @override
  String toString() => isSilent ? '<silence>' : '"$text" (${confidence.toStringAsFixed(2)})';
}

/// Produces the transcript for a turn. The mic really records (to exercise
/// permissions and UI); the words come from here.
class AnswerSimulator {
  AnswerSimulator({SimulatorMode initial = SimulatorMode.auto, Random? random})
      : _mode = initial,
        _random = random ?? Random();

  SimulatorMode _mode;
  final Random _random;
  final _modes = StreamController<SimulatorMode>.broadcast();

  SimulatorMode get mode => _mode;
  Stream<SimulatorMode> get modes => _modes.stream;

  set mode(SimulatorMode m) {
    _mode = m;
    _modes.add(m);
  }

  SimulatedUtterance respond(SimRequest r) {
    if (r.kind == SimKind.readbackConfirm) {
      return _mode == SimulatorMode.silence
          ? const SimulatedUtterance.silent()
          : const SimulatedUtterance('houdu', confidence: 0.95);
    }

    switch (_mode) {
      case SimulatorMode.auto:
        if (r.hard) return _wrong(r);
        return r.demoMistake && r.attempt <= 1 ? _wrong(r) : _correct(r);
      case SimulatorMode.alwaysCorrect:
        return _correct(r);
      case SimulatorMode.alwaysWrong:
        return _wrong(r);
      case SimulatorMode.partial:
        return SimulatedUtterance(partialOf(r.expected), confidence: 0.85);
      case SimulatorMode.silence:
        return const SimulatedUtterance.silent();
      case SimulatorMode.lowConfidence:
        return SimulatedUtterance(r.expected, confidence: 0.42);
      case SimulatorMode.userQuestion:
        _fired();
        return SimulatedUtterance('What does ${r.askAbout ?? r.expected} mean?');
      case SimulatorMode.askRepeat:
        _fired();
        return const SimulatedUtterance('Sorry, can you say that again?');
      case SimulatorMode.askSlower:
        _fired();
        return const SimulatedUtterance('Could you say it a bit slower please?');
      case SimulatorMode.askSkip:
        _fired();
        return const SimulatedUtterance("I'd rather skip this one");
    }
  }

  void _fired() => mode = SimulatorMode.auto;

  SimulatedUtterance _correct(SimRequest r) => SimulatedUtterance(r.expected);

  SimulatedUtterance _wrong(SimRequest r) {
    final options = r.distractors.where((d) => d != r.expected).toList();
    if (options.isEmpty) return const SimulatedUtterance('umm… nanage gottilla', confidence: 0.8);
    return SimulatedUtterance(options[_random.nextInt(options.length)], confidence: 0.88);
  }

  /// First word of a phrase, or the first ~60% of a single word.
  static String partialOf(String phrase) {
    final words = phrase.replaceAll('?', '').split(RegExp(r'\s+')).where((w) => w.isNotEmpty).toList();
    if (words.length > 1) return words.first;
    final w = words.isEmpty ? '' : words.first;
    return w.substring(0, max(1, (w.length * 0.6).floor()));
  }

  Future<void> dispose() => _modes.close();
}
