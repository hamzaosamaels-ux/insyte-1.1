import 'package:flutter/material.dart';

/// Modern, vibrant color palettes per subject with primary color and gradient pair.
class SubjectPalette {
  final Color primary;
  final Color light;
  final Color dark;
  final Color gradientStart;
  final Color gradientEnd;

  const SubjectPalette({
    required this.primary,
    required this.light,
    required this.dark,
    required this.gradientStart,
    required this.gradientEnd,
  });

  LinearGradient get gradient => LinearGradient(
        colors: [gradientStart, gradientEnd],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );

  LinearGradient get softGradient => LinearGradient(
        colors: [primary.withValues(alpha: 0.12), primary.withValues(alpha: 0.03)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );
}

/// Modern subject color mappings with rich gradient palettes.
SubjectPalette subjectPalette(String subject) {
  switch (subject.toLowerCase()) {
    case 'math':
      return const SubjectPalette(
        primary: Color(0xFF3B82F6),
        light: Color(0xFF60A5FA),
        dark: Color(0xFF2563EB),
        gradientStart: Color(0xFF3B82F6),
        gradientEnd: Color(0xFF8B5CF6),
      );
    case 'eng al':
      return const SubjectPalette(
        primary: Color(0xFFF97316),
        light: Color(0xFFFB923C),
        dark: Color(0xFFEA580C),
        gradientStart: Color(0xFFF97316),
        gradientEnd: Color(0xFFEF4444),
      );
    case 'ict':
      return const SubjectPalette(
        primary: Color(0xFFA855F7),
        light: Color(0xFFC084FC),
        dark: Color(0xFF9333EA),
        gradientStart: Color(0xFFA855F7),
        gradientEnd: Color(0xFFEC4899),
      );
    case 'arabic':
      return const SubjectPalette(
        primary: Color(0xFF22C55E),
        light: Color(0xFF4ADE80),
        dark: Color(0xFF16A34A),
        gradientStart: Color(0xFF22C55E),
        gradientEnd: Color(0xFF14B8A6),
      );
    case 'science':
      return const SubjectPalette(
        primary: Color(0xFF14B8A6),
        light: Color(0xFF2DD4BF),
        dark: Color(0xFF0D9488),
        gradientStart: Color(0xFF14B8A6),
        gradientEnd: Color(0xFF06B6D4),
      );
    case 'german':
      return const SubjectPalette(
        primary: Color(0xFF6366F1),
        light: Color(0xFF818CF8),
        dark: Color(0xFF4F46E5),
        gradientStart: Color(0xFF6366F1),
        gradientEnd: Color(0xFFA855F7),
      );
    case 'french':
      return const SubjectPalette(
        primary: Color(0xFFFF6B6B),
        light: Color(0xFFFF8E8E),
        dark: Color(0xFFE04848),
        gradientStart: Color(0xFFFF6B6B),
        gradientEnd: Color(0xFFF97316),
      );
    case 's.s':
      return const SubjectPalette(
        primary: Color(0xFF78716C),
        light: Color(0xFFA8A29E),
        dark: Color(0xFF57534E),
        gradientStart: Color(0xFF78716C),
        gradientEnd: Color(0xFFA855F7),
      );
    default:
      return const SubjectPalette(
        primary: Color(0xFF6366F1),
        light: Color(0xFF818CF8),
        dark: Color(0xFF4F46E5),
        gradientStart: Color(0xFF6366F1),
        gradientEnd: Color(0xFF8B5CF6),
      );
  }
}

/// Quick-access helper for the primary subject color (backward compatible).
Color subjectColor(String subject) => subjectPalette(subject).primary;
