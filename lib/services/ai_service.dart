import 'dart:async';

import 'package:google_generative_ai/google_generative_ai.dart';
import 'ai_config.dart';

/// Context about the student provided to the AI for personalized responses.
class StudentContext {
  const StudentContext({
    this.xp = 0,
    this.rank = 'Beginner',
    this.level = 1,
    this.lessons = const [],
    this.tasks = const [],
    this.displayName = '',
  });

  final int xp;
  final String rank;
  final int level;
  final List<String> lessons;
  final List<String> tasks;
  final String displayName;

  String get systemPrompt => '''
You are **Insyte AI**, a helpful study assistant for an educational app called Insyte.
You help students with their studies, tasks, lessons, and track their progress.

**Student context:**
- Name: ${displayName.isEmpty ? 'Student' : displayName}
- XP: $xp
- Level: $level
- Rank: $rank${lessons.isEmpty ? '' : '\n- Available lessons: ${lessons.join(', ')}'}${tasks.isEmpty ? '' : '\n- Open tasks: ${tasks.join(', ')}'}

**Guidelines:**
1. Be friendly and encouraging — learning should feel rewarding.
2. When asked about tasks, reference the student's actual tasks if available.
3. When asked about lessons, suggest what to study based on their available lessons.
4. When asked about ranks/XP, reference their actual stats and motivate them.
5. Keep responses concise — aim for 2-4 short paragraphs.
6. If the student asks something outside your scope, gently steer them back to studying.
7. Never mention that you're an AI — just be helpful.
8. Use emojis sparingly but warmly.
''';
}

/// Service that manages AI chat sessions using Google Gemini.
class AiService {
  AiService({required this.apiKey}) : _model = GenerativeModel(
        model: 'gemini-2.0-flash',
        apiKey: apiKey,
        generationConfig: GenerationConfig(
          temperature: 0.7,
          maxOutputTokens: 500,
        ),
        safetySettings: [
          SafetySetting(HarmCategory.dangerousContent, HarmBlockThreshold.medium),
          SafetySetting(HarmCategory.harassment, HarmBlockThreshold.medium),
          SafetySetting(HarmCategory.hateSpeech, HarmBlockThreshold.medium),
          SafetySetting(HarmCategory.sexuallyExplicit, HarmBlockThreshold.medium),
        ],
      );

  final String apiKey;
  final GenerativeModel _model;

  /// Creates a new chat session with a system prompt based on the student context.
  ChatSession createSession(StudentContext context) {
    final chat = _model.startChat();
    // Seed the chat with the system context (sent as first history entry)
    unawaited(chat.sendMessage(Content.text(context.systemPrompt)));
    return chat;
  }

  /// Returns an error message when the API key is missing.
  static String get noKeyMessage =>
      'AI assistant is not configured yet. '
      'Ask your teacher to set up the Gemini API key.';
}
