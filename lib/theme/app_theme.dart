import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Centralized colors + typography mirroring the CSS custom properties
/// from the Claude Design handoff (portfolio/project/Portfolio.html).
class AppColors {
  static const black = Color(0xFF0D0D0D);
  static const panelBlack = Color(0xFF000000);
  static const bandBlack = Color(0xFF141414);
  static const grayBg = Color(0xFFD7D7D7);
  static const grayStrip = Color(0xFFDADADA);
  static const ink = Color(0xFF1A1A1A);
  static const muted = Color(0xFF9A9A9A);
  static const mutedLight = Color(0xFF8A8A8A);
  static const iconSq = Color(0xFF2B2B2B);
  static const white = Color(0xFFFFFFFF);
  static const portfolioBg = Color(0xFF1A1A1A);
  static const portfolioCard = Color(0xFF202020);
}

class AppFonts {
  static TextStyle poppins({
    double fontSize = 14,
    FontWeight fontWeight = FontWeight.w400,
    Color color = AppColors.ink,
    double letterSpacing = 0,
    double? height,
    TextDecoration? decoration,
  }) =>
      GoogleFonts.poppins(
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color,
        letterSpacing: letterSpacing,
        height: height,
        decoration: decoration,
      );

  static TextStyle lato({
    double fontSize = 14,
    FontWeight fontWeight = FontWeight.w400,
    Color color = AppColors.ink,
    double letterSpacing = 0,
    double? height,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.lato(
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color,
        letterSpacing: letterSpacing,
        height: height,
        fontStyle: fontStyle,
      );
}

/// Equivalent of CSS `var(--pad)` — clamp(28px, 6vw, 96px).
double pagePadding(double width) {
  final v = width * 0.06;
  return v.clamp(28.0, 96.0);
}

/// Clamps with a vw-style scale, like clamp(min, vw, max).
double clampVw(double width, double min, double vwPct, double max) {
  return (width * vwPct).clamp(min, max);
}

const double kMobileBreak = 860;
const double kSmallBreak = 620;
