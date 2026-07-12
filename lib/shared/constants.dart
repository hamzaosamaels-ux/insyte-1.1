import 'package:flutter/material.dart';

import 'package:flutter/foundation.dart' show kIsWeb;

/// Shared constants used across the app.
///
/// Centralizes values that appear in multiple screens so they stay in sync.

/// Base URL for deep links (e.g. invite links).
/// On web this reads from the current location.
/// On mobile it returns a configurable fallback.
String get appBaseUrl {
  try {
    if (kIsWeb) {
      final uri = Uri.base;
      return '${uri.scheme}://${uri.host}';
    }
    // Use fallback for mobile; configure this to your deployed URL
    return 'https://insyte.app';
  } catch (_) {
    return 'https://insyte.app';
  }
}

const List<String> subjectList = [
  'Eng Al',
  'Math',
  'German',
  'French',
  'ICT',
  'S.S',
  'Arabic',
];

const List<String> subjectLabels = [
  'English AL',
  'Math',
  'German',
  'French',
  'ICT',
  'S.S',
  'Arabic',
];

/// Color-coded subjects for lesson/task cards.
Color subjectColor(String subject) {
  switch (subject.toLowerCase()) {
    case 'math':
      return Colors.blue;
    case 'eng al':
      return Colors.orange;
    case 'ict':
      return Colors.purple;
    case 'arabic':
      return Colors.green;
    case 'science':
      return Colors.teal;
    case 'german':
      return Colors.indigo;
    case 'french':
      return Colors.deepOrange;
    case 's.s':
      return Colors.brown;
    default:
      return const Color(0xFF6366F1);
  }
}
