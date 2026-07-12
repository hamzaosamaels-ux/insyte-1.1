import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

abstract class FlutterFlowTheme {
  static FlutterFlowTheme of(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? DarkModeTheme()
        : LightModeTheme();
  }

  late Color primary;
  late Color secondary;
  late Color tertiary;
  late Color alternate;
  late Color primaryText;
  late Color secondaryText;
  late Color primaryBackground;
  late Color secondaryBackground;
  late Color accent1;
  late Color accent2;
  late Color accent3;
  late Color accent4;
  late Color success;
  late Color warning;
  late Color error;
  late Color info;

  Typography get typography => ThemeTypography(this);

  TextStyle get displayLarge => typography.displayLarge;
  TextStyle get displayMedium => typography.displayMedium;
  TextStyle get displaySmall => typography.displaySmall;
  TextStyle get headlineLarge => typography.headlineLarge;
  TextStyle get headlineMedium => typography.headlineMedium;
  TextStyle get headlineSmall => typography.headlineSmall;
  TextStyle get titleLarge => typography.titleLarge;
  TextStyle get titleMedium => typography.titleMedium;
  TextStyle get titleSmall => typography.titleSmall;
  TextStyle get labelLarge => typography.labelLarge;
  TextStyle get labelMedium => typography.labelMedium;
  TextStyle get labelSmall => typography.labelSmall;
  TextStyle get bodyLarge => typography.bodyLarge;
  TextStyle get bodyMedium => typography.bodyMedium;
  TextStyle get bodySmall => typography.bodySmall;

  ColorScheme get materialColorScheme => ColorScheme(
        brightness: this is DarkModeTheme ? Brightness.dark : Brightness.light,
        primary: primary,
        onPrimary: _onPrimary(primary),
        secondary: secondary,
        onSecondary: _onPrimary(secondary),
        tertiary: tertiary,
        onTertiary: _onPrimary(tertiary),
        error: error,
        onError: Colors.white,
        surface: secondaryBackground,
        onSurface: primaryText,
      );

  static Color _onPrimary(Color c) {
    return c.computeLuminance() > 0.5 ? Colors.black : Colors.white;
  }
}

class LightModeTheme extends FlutterFlowTheme {
  @override
  late Color primary = const Color(0xFF6366F1); // Indigo
  @override
  late Color secondary = const Color(0xFF8B5CF6); // Violet
  @override
  late Color tertiary = const Color(0xFFA78BFA); // Light violet
  @override
  late Color alternate = const Color(0xFFF1F5F9); // Light slate
  @override
  late Color primaryText = const Color(0xFF0F172A); // Very dark navy
  @override
  late Color secondaryText = const Color(0xFF64748B); // Slate gray
  @override
  late Color primaryBackground = const Color(0xFFF8FAFC); // Lightest gray
  @override
  late Color secondaryBackground = const Color(0xFFFFFFFF); // White
  @override
  late Color accent1 = const Color(0x146366F1); // Transparent indigo
  @override
  late Color accent2 = const Color(0x148B5CF6); // Transparent violet
  @override
  late Color accent3 = const Color(0xFFE2E8F0); // Light border
  @override
  late Color accent4 = const Color(0xFFF1F5F9); // Light surface
  @override
  late Color success = const Color(0xFF22C55E);
  @override
  late Color warning = const Color(0xFFF59E0B);
  @override
  late Color error = const Color(0xFFEF4444);
  @override
  late Color info = const Color(0xFF3B82F6);
}

class DarkModeTheme extends FlutterFlowTheme {
  @override
  late Color primary = const Color(0xFF818CF8); // Lighter indigo for dark
  @override
  late Color secondary = const Color(0xFFA78BFA); // Lighter violet for dark
  @override
  late Color tertiary = const Color(0xFFC4B5FD); // Lightest violet
  @override
  late Color alternate = const Color(0xFF334155); // Dark slate
  @override
  late Color primaryText = const Color(0xFFF1F5F9); // Light text
  @override
  late Color secondaryText = const Color(0xFF94A3B8); // Muted slate
  @override
  late Color primaryBackground = const Color(0xFF0F172A); // Dark navy
  @override
  late Color secondaryBackground = const Color(0xFF1E293B); // Lighter navy
  @override
  late Color accent1 = const Color(0x1A818CF8); // Transparent light indigo
  @override
  late Color accent2 = const Color(0x1AA78BFA); // Transparent light violet
  @override
  late Color accent3 = const Color(0xFF334155); // Dark slate surface
  @override
  late Color accent4 = const Color(0xFF1E293B); // Secondary surface
  @override
  late Color success = const Color(0xFF22C55E);
  @override
  late Color warning = const Color(0xFFF59E0B);
  @override
  late Color error = const Color(0xFFF87171);
  @override
  late Color info = const Color(0xFF60A5FA);
}

abstract class Typography {
  TextStyle get displayLarge;
  TextStyle get displayMedium;
  TextStyle get displaySmall;
  TextStyle get headlineLarge;
  TextStyle get headlineMedium;
  TextStyle get headlineSmall;
  TextStyle get titleLarge;
  TextStyle get titleMedium;
  TextStyle get titleSmall;
  TextStyle get labelLarge;
  TextStyle get labelMedium;
  TextStyle get labelSmall;
  TextStyle get bodyLarge;
  TextStyle get bodyMedium;
  TextStyle get bodySmall;
}

class ThemeTypography extends Typography {
  ThemeTypography(this.theme);
  final FlutterFlowTheme theme;

  @override
  TextStyle get displayLarge => GoogleFonts.inter(color: theme.primaryText, fontWeight: FontWeight.w900, fontSize: 48.0, letterSpacing: -1.5);
  @override
  TextStyle get displayMedium => GoogleFonts.inter(color: theme.primaryText, fontWeight: FontWeight.w900, fontSize: 36.0, letterSpacing: -1.0);
  @override
  TextStyle get displaySmall => GoogleFonts.inter(color: theme.primaryText, fontWeight: FontWeight.w800, fontSize: 24.0, letterSpacing: -0.5);
  @override
  TextStyle get headlineLarge => GoogleFonts.inter(color: theme.primaryText, fontWeight: FontWeight.w900, fontSize: 32.0, letterSpacing: -1.0);
  @override
  TextStyle get headlineMedium => GoogleFonts.inter(color: theme.primaryText, fontWeight: FontWeight.w800, fontSize: 28.0, letterSpacing: -0.5);
  @override
  TextStyle get headlineSmall => GoogleFonts.inter(color: theme.primaryText, fontWeight: FontWeight.w800, fontSize: 24.0, letterSpacing: -0.5);
  @override
  TextStyle get titleLarge => GoogleFonts.inter(color: theme.primaryText, fontWeight: FontWeight.w700, fontSize: 22.0);
  @override
  TextStyle get titleMedium => GoogleFonts.inter(color: theme.primaryText, fontWeight: FontWeight.w700, fontSize: 18.0);
  @override
  TextStyle get titleSmall => GoogleFonts.inter(color: theme.primaryText, fontWeight: FontWeight.w600, fontSize: 16.0);
  @override
  TextStyle get labelLarge => GoogleFonts.inter(color: theme.secondaryText, fontWeight: FontWeight.w500, fontSize: 14.0, letterSpacing: 0.5);
  @override
  TextStyle get labelMedium => GoogleFonts.inter(color: theme.secondaryText, fontWeight: FontWeight.w500, fontSize: 12.0, letterSpacing: 0.5);
  @override
  TextStyle get labelSmall => GoogleFonts.inter(color: theme.secondaryText, fontWeight: FontWeight.w500, fontSize: 11.0, letterSpacing: 0.5);
  @override
  TextStyle get bodyLarge => GoogleFonts.inter(color: theme.primaryText, fontWeight: FontWeight.w400, fontSize: 16.0, letterSpacing: 0.3);
  @override
  TextStyle get bodyMedium => GoogleFonts.inter(color: theme.primaryText, fontWeight: FontWeight.w400, fontSize: 14.0, letterSpacing: 0.3);
  @override
  TextStyle get bodySmall => GoogleFonts.inter(color: theme.primaryText, fontWeight: FontWeight.w400, fontSize: 12.0, letterSpacing: 0.3);
}

extension TextStyleHelper on TextStyle {
  TextStyle override({
    TextStyle? font,
    String? fontFamily,
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
    double? letterSpacing,
    FontStyle? fontStyle,
    bool useGoogleFonts = false,
    TextDecoration? decoration,
    double? lineHeight,
    List<Shadow>? shadows,
    String? package,
  }) {
    if (useGoogleFonts && fontFamily != null) {
      font = GoogleFonts.getFont(fontFamily, fontWeight: fontWeight ?? this.fontWeight, fontStyle: fontStyle ?? this.fontStyle);
    }
    return font != null
        ? font.copyWith(color: color ?? this.color, fontSize: fontSize ?? this.fontSize, letterSpacing: letterSpacing ?? this.letterSpacing, fontWeight: fontWeight ?? this.fontWeight, fontStyle: fontStyle ?? this.fontStyle, decoration: decoration, height: lineHeight, shadows: shadows)
        : copyWith(fontFamily: fontFamily, package: package, color: color, fontSize: fontSize, letterSpacing: letterSpacing, fontWeight: fontWeight, fontStyle: fontStyle, decoration: decoration, height: lineHeight, shadows: shadows);
  }
}
