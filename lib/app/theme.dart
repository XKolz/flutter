import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Larder design tokens.
/// Keep in sync with the HTML prototype's styles.css.
class LarderColors {
  static const bg        = Color(0xFFFFF8F0);
  static const bgCard    = Color(0xFFFFFFFF);
  static const ink       = Color(0xFF1A1612);
  static const inkSoft   = Color(0xFF6B5D50);
  static const inkMuted  = Color(0xFFA59889);
  static const line      = Color(0xFFECDDC9);
  static const accent    = Color(0xFFE2511C);
  static const accentSoft= Color(0xFFFDE7DB);
  static const success   = Color(0xFF3A6B3A);
  static const warn      = Color(0xFFC27D1A);

  // Placeholder tones (striped-box colors)
  static const toneGreen = [Color(0x1F3A6B3A), Color(0x0A3A6B3A), Color(0xFFE5EFE0)];
  static const toneYellow= [Color(0x1FC27D1A), Color(0x0AC27D1A), Color(0xFFF8E9D0)];
  static const tonePlum  = [Color(0x1F803C6E), Color(0x0A803C6E), Color(0xFFEEDCEA)];
  static const toneSlate = [Color(0x1A3C4660), Color(0x083C4660), Color(0xFFE5E9EE)];
  static const toneBrown = [Color(0x24785032), Color(0x0D785032), Color(0xFFEAD9C7)];
  static const toneOrange= [Color(0x1AE2511C), Color(0x0AE2511C), Color(0xFFFDE7DB)];
}

class LarderSpace {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 28;
}

class LarderRadius {
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double pill = 999;
}

class LarderTheme {
  static ThemeData light() {
    final base = ThemeData.light(useMaterial3: true);
    final textTheme = GoogleFonts.interTextTheme(base.textTheme).apply(
      bodyColor: LarderColors.ink,
      displayColor: LarderColors.ink,
    );

    return base.copyWith(
      scaffoldBackgroundColor: LarderColors.bg,
      colorScheme: base.colorScheme.copyWith(
        primary: LarderColors.accent,
        onPrimary: Colors.white,
        surface: LarderColors.bgCard,
        onSurface: LarderColors.ink,
      ),
      textTheme: textTheme,
      appBarTheme: const AppBarTheme(
        backgroundColor: LarderColors.bg,
        elevation: 0,
        scrolledUnderElevation: 0,
        iconTheme: IconThemeData(color: LarderColors.ink),
        titleTextStyle: TextStyle(
          color: LarderColors.ink,
          fontSize: 17,
          fontWeight: FontWeight.w600,
        ),
      ),
      dividerColor: LarderColors.line,
      splashFactory: InkRipple.splashFactory,
    );
  }

  /// Editorial serif for display / hero text.
  /// Usage: Text('Effortless.', style: LarderTheme.serif(32))
  static TextStyle serif(double size, {FontStyle? style, Color? color, FontWeight? weight}) {
    return GoogleFonts.instrumentSerif(
      fontSize: size,
      fontStyle: style,
      color: color ?? LarderColors.ink,
      fontWeight: weight ?? FontWeight.w400,
      height: 1.05,
      letterSpacing: -0.4,
    );
  }

  static TextStyle label({double size = 11, Color color = LarderColors.inkSoft}) {
    return GoogleFonts.inter(
      fontSize: size,
      color: color,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.08 * size,
    );
  }
}
