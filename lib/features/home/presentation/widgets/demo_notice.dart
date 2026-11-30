import 'package:material_ui/material_ui.dart';

/// Shown at the top of the home page in mock mode, so anyone trying the
/// demo knows what is real and what is simulated.
class DemoNotice extends StatelessWidget {
  const DemoNotice({super.key});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return Card(
      key: const ValueKey('demo-notice'),
      color: t.colorScheme.tertiaryContainer,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 8, 12),
        child: Row(
          children: [
            Icon(Icons.science_outlined, color: t.colorScheme.onTertiaryContainer),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Demo mode',
                    style: t.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: t.colorScheme.onTertiaryContainer,
                    ),
                  ),
                  Text(
                    'Your spoken answers are simulated and nothing leaves this device.',
                    style: t.textTheme.bodySmall?.copyWith(color: t.colorScheme.onTertiaryContainer),
                  ),
                ],
              ),
            ),
            TextButton(
              onPressed: () => showModalBottomSheet<void>(
                context: context,
                isScrollControlled: true,
                showDragHandle: true,
                builder: (_) => const MockedFeaturesSheet(),
              ),
              child: const Text('What’s mocked?'),
            ),
          ],
        ),
      ),
    );
  }
}

class _Mocked {
  const _Mocked(this.icon, this.title, this.detail);
  final IconData icon;
  final String title;
  final String detail;
}

const _mocked = [
  _Mocked(
    Icons.mic_none,
    'Your answers',
    'The mic really records, but what you "said" comes from an answer simulator. By default it gets '
        'everything right first time, except one deliberate mistake per lesson (in level 4, the '
        'role-play surprise). Change it with the 🐞 button during a call or in Settings → Debug.',
  ),
  _Mocked(
    Icons.hearing,
    'Speech recognition and grading',
    'Nothing is transcribed. Answers are checked with a simple lenient match instead of AI grading.',
  ),
  _Mocked(
    Icons.school_outlined,
    'The tutor and characters',
    'They follow a script built from the lesson content rather than a live AI. Questions, "repeat", '
        '"slower" and "skip" are recognised with simple patterns.',
  ),
  _Mocked(
    Icons.record_voice_over_outlined,
    'Voices',
    'No recorded audio yet. Lines are read by your device\'s text-to-speech, which may not have a '
        'Kannada voice. Captions always show the script, transliteration and translation.',
  ),
  _Mocked(
    Icons.storage_outlined,
    'Backend and your progress',
    'There is no server. Progress, stars, streak, word stats and reports are stored on this device only.',
  ),
  _Mocked(
    Icons.trending_down,
    'Comprehension and expiry',
    'Word strength uses a simple local formula. Settings → Debug → "Simulate days passed" ages your '
        'words to show decay.',
  ),
  _Mocked(
    Icons.menu_book_outlined,
    'Lesson content',
    'A small sample pack: 54 Kannada words and phrases, two units of four levels and one combined level.',
  ),
  _Mocked(
    Icons.insights_outlined,
    'Analytics and crash reports',
    'Written to the app log only. Nothing is sent anywhere.',
  ),
  _Mocked(
    Icons.person_outline,
    'Account',
    'You get an anonymous id stored on this device. There is no sign-in.',
  ),
];

class MockedFeaturesSheet extends StatelessWidget {
  const MockedFeaturesSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.75,
      maxChildSize: 0.95,
      builder: (context, controller) => ListView(
        controller: controller,
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
        children: [
          Text('What’s mocked in this demo', style: t.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 4),
          Text(
            'The app screens and lesson flow are real. These parts are stand-ins until the backend is connected.',
            style: t.textTheme.bodyMedium?.copyWith(color: t.colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 12),
          for (final m in _mocked)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(m.icon, color: t.colorScheme.primary),
              title: Text(m.title, style: const TextStyle(fontWeight: FontWeight.w600)),
              subtitle: Text(m.detail),
            ),
        ],
      ),
    );
  }
}
