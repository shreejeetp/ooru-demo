# Ooru — Flutter frontend

Voice-first app that teaches the spoken language of a city through AI conversation. This is an **extendable prototype**: everything runs against a **mocked backend**. The FastAPI backend plugs in later by filling in the `Real*` classes. UI and bloc code don't change.

## Run

```sh
flutter pub get
dart run build_runner build --delete-conflicting-outputs   # freezed / json
flutter run                                                 # BACKEND=mock (default)
flutter run --dart-define=BACKEND=real                      # Real* stubs → clear UnimplementedError screens
flutter test
```

### One command (Docker)

```sh
docker compose up --build        # → http://localhost:3000  (OORU_PORT=9000 to change)
```

This builds the web app in a container (Flutter 3.50.1, mock backend, demo tools on) and serves it with nginx. You only need Docker. The first build downloads Flutter and compiles the app, so it takes a while; give Docker at least 4 GB of memory. To build against the real backend stubs, change `BACKEND` in `docker-compose.yml` to `real`.

### Web demo without Docker

A release build that keeps the debug tools, such as the answer-simulator switch:

```sh
flutter build web --release --dart-define=DEMO_TOOLS=true
python3 -m http.server 8686 --directory build/web    # then open http://localhost:8686
```

`flutter run -d web-server` won't start the app without the Dart Debug browser extension. Use `-d chrome` (set `CHROME_EXECUTABLE` for another Chromium browser) or the release build above.

Optional defines: `DEMO_TOOLS=true` (keep debug tools in release builds), `SENTRY_DSN` (crash reporting, off when empty), `POSTHOG_KEY` / `POSTHOG_HOST` (analytics, only used with `BACKEND=real`; mock mode logs analytics to the console), `API_BASE_URL`.

### Demo path (mock mode)

1. Onboarding: Kannada (Marathi/Tamil/Telugu shown as *coming soon*), then English or Hindi.
2. **Getting around → Level 1**. The mic records for real, but the words come from the answer simulator. In debug builds, the 🐞 button (top-left in the call) switches its mode:
   - *Auto*: wrong on the first try, right on the second.
   - *Always correct* / *Always wrong*.
   - *Partial*, *Silence*, *Low confidence* (triggers read-back).
   - One-shot: *Ask a question* ("What does balakke mean?"), *Ask to repeat*, *Ask to slow down*, *Ask to skip*.
3. **Level 4** is the role-play with Manju the auto driver. In *Auto* mode the surprise ("the meter's broken") trips you up once; the retry passes at 2 stars. *Always wrong* shows the forced pass at 1 star. Use **Settings → Debug → Unlock all levels** to jump straight there.
4. Back home: an unseen-report banner, updated stars and streak. **Words** shows comprehension bars. **Settings → Simulate days passed** demos decay and expired words.

The whole path is covered by `test/widgets/demo_flow_test.dart`.

## Architecture

```
lib/
  app/        app.dart, router.dart (go_router + onboarding redirect), di.dart (get_it), theme/, config/env.dart
  core/       logging/ (ContextTalker + LogContext), analytics/, crash/, audio/, identity/, network/, errors/
  features/   onboarding · home · session · vocabulary · reports · settings
              each: data/ (interface + Mock* + Real* stub), domain/ (models), presentation/ (blocs, screens, widgets)
  mocks/      bundled content source, mock backend store, scripted session engine, answer simulator, matcher
assets/content/   languages.json + kn/{units,levels,items}.json (sample pack; regenerate with tool/gen_sample_content.py)
```

- The UI talks only to blocs, and blocs talk only to repository interfaces.
- `di.dart` binds every backend-facing interface to `Mock*` or `Real*` based on `BACKEND`.
- `Real*` stubs throw `UnimplementedError` naming the file to implement. Blocs turn this into a "Backend not connected yet" screen.

| Interface | Mock | Real (to implement) |
|---|---|---|
| `ContentRepository` | bundled JSON | `features/home/data/content_repository.dart` |
| `ProgressRepository` | `MockBackendStore` | `features/home/data/progress_repository.dart` |
| `VocabularyRepository` | `MockBackendStore` + comprehension model | `features/vocabulary/data/vocabulary_repository.dart` |
| `ReportsRepository` | `MockBackendStore` | `features/reports/data/reports_repository.dart` |
| `SessionGateway` | `MockSessionEngine` | `features/session/data/session_gateway.dart` (WebSocket) |
| `DebugRepository` | simulator / store | local reset only |

`IdentityRepository` (anonymous UUID) and `PreferencesRepository` are local-only in both modes.

### Session protocol

`features/session/domain/session_protocol.dart` holds the sealed `ClientEvent`s (`SessionStart`, `UserAudio`, `Pause`, `Resume`, `End`) and `ServerEvent`s (`ModeChanged`, `Speak`, `Caption`, `Listening`, `TranscriptFinal`, `ReadbackRequest`, `Hint`, `ModelAnswer`, `StepStarted`, `StepCompleted`, `LevelResult`, `SessionEnded`, `ErrorEvent`). Each event has `toJson` / `ServerEvent.fromJson`, ready for WebSocket frames.

Additions beyond the original spec, all optional on the wire:

- `Speak.language` / `Speak.pace`: the TTS locale, and slow vs. normal speech.
- `Hint.reason`: `tries` or `silence`.
- `TranscriptFinal.intent`: answer, question, repeat, slower, skip, confirm or deny. The server classifies intent, so the client has no trigger keywords.
- `StepCompleted.stepType`.
- `ModeChanged.characterRole`.

### SessionBloc

Server events are handled strictly in order (`sequential()`). `Speak` awaits playback, so a following `Listening` never records while the app is talking. The client ends an utterance after 1.6 s, or earlier when the learner taps the mic. In mock mode a denied mic shows a banner and the simulator carries on; with `BACKEND=real` (`requireMic`) a denied mic blocks the call with guidance.

### Mock engine rules (`mocks/mock_session_engine.dart`)

- **Learning steps:** 2–3 items each. Every item is spoken slowly, then normally, and the learner repeats it. Then a recall test on the taught items only.
- **Revision steps:** items missed this session first, then expired words, then earlier items from the level. Levels follow a 3:1 learning:revision pattern, with the role-play as the last step of level 4.
- **Tries:** at most 3 per turn. A hint after the 2nd, the model answer after the 3rd, then it moves on.
- **Silence:** a hint at 6 s, the model answer at 12 s.
- **Role-play:** one in-character re-prompt per line. At most 2 retries, then a forced pass at 1 star.
- **Read-back:** triggered when confidence is below 0.6.

### Observability

- `ContextTalker` prefixes **every** line with `[user_id=… session_id=… turn_id=…]`, including `TalkerBlocObserver` output. The log viewer is in Settings → Debug.
- Analytics events are listed in `AnalyticsEvent`. `sanitizeAnalyticsProps` drops audio, transcript and comment keys. Sentry's `beforeBreadcrumb` strips payloads.

## Notes

- Material comes from `package:material_ui` (Flutter ≥ 3.47). `talker_flutter` still uses the legacy `flutter/material`, so its log screen runs in a small legacy `MaterialApp` island (`log_viewer_screen.dart`).
- No audio files are bundled. Every `audio_ref` falls back to `flutter_tts` (`kn-IN`), logs a warning and sends `tts_fallback_used`. Drop real recordings into `assets/audio/kn/` to use them.
- Noto Sans Kannada (OFL) is bundled in `assets/fonts/`.
