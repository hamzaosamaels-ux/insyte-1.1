/// AI configuration.
///
/// The API key is passed at build time via `--dart-define=GEMINI_API_KEY=...`.
/// This keeps the key out of source control while still being usable in dev builds.
///
/// To run the app with your key:
///   flutter run --dart-define=GEMINI_API_KEY=your_key_here
class AiConfig {
  /// Reads the Gemini API key from the `--dart-define` compile-time constant.
  ///
  /// Returns `null` if no key was provided, so the app can fall back gracefully.
  static String? get geminiApiKey =>
      const String.fromEnvironment('GEMINI_API_KEY');

  /// Whether a valid API key is available.
  static bool get hasApiKey => geminiApiKey != null && geminiApiKey!.isNotEmpty;
}
