import 'dart:math';

/// Scripted tutor phrasing in the learner's explanation language.
/// The real backend generates this with an LLM; the mock uses templates.
class TutorLines {
  TutorLines(this.lang, {Random? random}) : _r = random ?? Random();

  final String lang;
  final Random _r;

  bool get _hi => lang == 'hi';
  String get locale => _hi ? 'hi-IN' : 'en-IN';

  String _pick(List<String> xs) => xs[_r.nextInt(xs.length)];

  String greet(String title) => _hi
      ? 'नमस्कार! आज का पाठ: $title. बस बोलिए, मैं सुन रहा हूँ।'
      : "Namaskaara! Today's lesson is $title. Just talk to me like a phone call.";

  String welcomeBack(String title) => _hi
      ? 'फिर से स्वागत है! $title वहीं से जारी रखते हैं।'
      : 'Welcome back! Let’s pick up $title where we left off.';

  String newWords(int n) => _hi ? '$n नए शब्द।' : n == 1 ? 'One new word.' : '$n new words.';

  String introduce(String meaning) =>
      _hi ? '"$meaning" को कन्नड़ में कहते हैं…' : 'Here’s how you say "$meaning"…';

  String yourTurn(String translit) => _hi ? 'अब आप बोलिए: $translit' : 'Your turn. Say: $translit';

  String testIntro() => _hi ? 'अब एक छोटा सा टेस्ट।' : 'Quick check — no pressure.';

  String howDoYouSay(String meaning) =>
      _hi ? '"$meaning" कन्नड़ में कैसे कहेंगे?' : 'How would you say "$meaning"?';

  String praise() => _pick(_hi
      ? ['बहुत बढ़िया!', 'एकदम सही!', 'शाबाश!']
      : ['Chennagide! That’s it.', 'Perfect.', 'Super — exactly right.', 'Nice, that sounded natural.']);

  String notQuite() => _hi ? 'लगभग। एक बार फिर कोशिश कीजिए।' : 'Not quite. Have another go.';

  String almost(String heard) =>
      _hi ? '"$heard" — करीब है! पूरा बोलिए।' : '"$heard" — close! Say the whole thing.';

  String hint(String hint) => _hi ? 'संकेत: $hint' : 'Here’s a hint: $hint';

  String modelAnswer(String answer) => _hi
      ? 'सही जवाब है "$answer"। कोई बात नहीं, आगे बढ़ते हैं।'
      : 'It’s "$answer". No worries — we’ll come back to it.';

  String silenceNudge(String hint) =>
      _hi ? 'कोई जल्दी नहीं। संकेत: $hint' : 'Take your time. A little hint: $hint';

  String revisionIntro() =>
      _hi ? 'चलिए कुछ शब्द दोहराते हैं।' : 'Quick revision — let’s go back over a few words.';

  String readback(String heard) =>
      _hi ? 'मैंने सुना "$heard" — सही है?' : 'I think I heard "$heard". Is that right?';

  String sayAgain() => _hi ? 'ठीक है, एक बार फिर बोलिए।' : 'Okay — say it once more for me.';

  String explain(String word, String meaning, String glossary) => _hi
      ? '"$word" का मतलब है "$meaning"। $glossary'
      : 'Good question! "$word" means "$meaning". $glossary';

  String unknownWord() => _hi
      ? 'अच्छा सवाल! वह शब्द अभी हमारे पाठ में नहीं है।'
      : 'Good question — that one isn’t in today’s lesson yet.';

  String backToIt() => _hi ? 'चलिए, वापस वहीं।' : 'Now, back to where we were.';

  String repeating() => _hi ? 'ज़रूर, फिर से।' : 'Sure, here it is again.';

  String slower() => _hi ? 'ज़रूर, धीरे से।' : 'Of course — slowly this time.';

  String skipping(String answer) => _hi
      ? 'ठीक है, इसे छोड़ते हैं। जवाब था "$answer"।'
      : 'No problem, let’s skip it. For next time, it’s "$answer".';

  String resumed() => _hi ? 'चलिए, जारी रखते हैं।' : 'Okay, let’s carry on.';

  String roleplayIntro(String scene, String name, String role) => _hi
      ? 'अब असली बातचीत! $scene आप $name ($role) से बात करेंगे।'
      : 'Time for the real thing. $scene You’ll be talking to $name, the $role. I’ll stay quiet and listen.';

  String roleplayRetry(String goal, String example) => _hi
      ? 'यह मुश्किल था। लक्ष्य: $goal। आप कह सकते हैं "$example"। फिर से शुरू करते हैं।'
      : 'That one was tricky. The goal was: $goal. You could say "$example". Let’s run it again from the top.';

  String roleplayPassed(String name) =>
      _hi ? 'शानदार! $name आपको समझ गए।' : 'Brilliant — $name understood you perfectly.';

  String forcedPass() => _hi
      ? 'आपने बहुत मेहनत की। इस बार आगे बढ़ते हैं, इसे बाद में फिर करेंगे।'
      : 'You worked hard on that. I’ll pass you this time and we’ll practise it again later.';

  String levelDone(int stars) => _hi
      ? 'पाठ पूरा! आपको $stars स्टार मिले।'
      : 'Level complete! You earned $stars ${stars == 1 ? 'star' : 'stars'}. Namaskaara!';

  String replayDone() => _hi ? 'बढ़िया अभ्यास!' : 'Nice practice. That word is fresh again.';

  String noSkipInRoleplay() => _hi
      ? 'असली बातचीत में छोड़ नहीं सकते — कोशिश कीजिए!'
      : 'In a real conversation you can’t skip — give it a try!';

  String aside(String text) => _hi ? '(धीरे से) $text' : '(whispering) $text';
}
