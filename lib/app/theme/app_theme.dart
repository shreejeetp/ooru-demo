import 'package:material_ui/material_ui.dart';

/// Calm, friendly, high-contrast. Kannada renders in Noto Sans Kannada
/// (bundled) via font fallback, so mixed Latin/Kannada text just works.
class AppTheme {
  const AppTheme._();

  static const seed = Color(0xFF16796F); // deep teal
  static const accent = Color(0xFFF2A541); // marigold
  static const kannadaFont = 'NotoSansKannada';
  static const _fallback = [kannadaFont];

  static ThemeData light() => _build(Brightness.light);
  static ThemeData dark() => _build(Brightness.dark);

  static ThemeData _build(Brightness b) {
    final scheme = ColorScheme.fromSeed(
      seedColor: seed,
      brightness: b,
      secondary: accent,
    );
    final base = ThemeData(colorScheme: scheme, useMaterial3: true, brightness: b);
    final text = base.textTheme.apply(fontFamilyFallback: _fallback);
    return base.copyWith(
      textTheme: text,
      scaffoldBackgroundColor: b == Brightness.light ? const Color(0xFFF7F5F0) : scheme.surface,
      cardTheme: CardThemeData(
        elevation: 0,
        color: scheme.surfaceContainerLow,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        margin: EdgeInsets.zero,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(64, 56),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          textStyle: text.titleMedium?.copyWith(fontWeight: FontWeight.w600),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(64, 52),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
      ),
      chipTheme: base.chipTheme.copyWith(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        scrolledUnderElevation: 0,
        titleTextStyle: text.titleLarge?.copyWith(fontWeight: FontWeight.w700, color: scheme.onSurface),
      ),
    );
  }

  /// Large Kannada script style.
  static TextStyle script(BuildContext context, {double size = 28, Color? color}) => TextStyle(
        fontFamily: kannadaFont,
        fontSize: size,
        height: 1.35,
        fontWeight: FontWeight.w600,
        color: color ?? Theme.of(context).colorScheme.onSurface,
      );
}
