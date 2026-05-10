library;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

abstract final class AppTypography {
  static const Color _defaultColor = Color(0xFF111111);

  static TextStyle get _displayFont => GoogleFonts.spaceGrotesk();
  static TextStyle get _bodyFont => GoogleFonts.inter();

  static final TextStyle displayLarge = _displayFont.copyWith(
    color: _defaultColor,
    fontSize: 42,
    fontWeight: FontWeight.w800,
    height: 1.05,
    letterSpacing: 0,
  );

  static final TextStyle displayMedium = _displayFont.copyWith(
    color: _defaultColor,
    fontSize: 32,
    fontWeight: FontWeight.w700,
    height: 1.12,
    letterSpacing: 0,
  );

  static final TextStyle headlineLarge = _displayFont.copyWith(
    color: _defaultColor,
    fontSize: 26,
    fontWeight: FontWeight.w700,
    height: 1.18,
    letterSpacing: 0,
  );

  static final TextStyle headlineMedium = _displayFont.copyWith(
    color: _defaultColor,
    fontSize: 21,
    fontWeight: FontWeight.w700,
    height: 1.22,
    letterSpacing: 0,
  );

  static final TextStyle headlineSmall = _displayFont.copyWith(
    color: _defaultColor,
    fontSize: 18,
    fontWeight: FontWeight.w700,
    height: 1.25,
    letterSpacing: 0,
  );

  static final TextStyle titleLarge = _bodyFont.copyWith(
    color: _defaultColor,
    fontSize: 16,
    fontWeight: FontWeight.w700,
    height: 1.35,
    letterSpacing: 0,
  );

  static final TextStyle titleMedium = _bodyFont.copyWith(
    color: _defaultColor,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 1.35,
    letterSpacing: 0,
  );

  static final TextStyle bodyLarge = _bodyFont.copyWith(
    color: _defaultColor,
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 1.5,
    letterSpacing: 0,
  );

  static final TextStyle bodyMedium = _bodyFont.copyWith(
    color: _defaultColor,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.5,
    letterSpacing: 0,
  );

  static final TextStyle bodySmall = _bodyFont.copyWith(
    color: _defaultColor,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 1.45,
    letterSpacing: 0,
  );

  static final TextStyle labelLarge = _bodyFont.copyWith(
    color: _defaultColor,
    fontSize: 13,
    fontWeight: FontWeight.w700,
    height: 1.35,
    letterSpacing: 0,
  );

  static final TextStyle labelSmall = _bodyFont.copyWith(
    color: _defaultColor,
    fontSize: 11,
    fontWeight: FontWeight.w700,
    height: 1.35,
    letterSpacing: 0,
  );

  static final TextStyle priceRegular = _bodyFont.copyWith(
    color: _defaultColor,
    fontSize: 16,
    fontWeight: FontWeight.w800,
    height: 1.2,
    letterSpacing: 0,
  );

  static final TextStyle priceStrikethrough = _bodyFont.copyWith(
    color: _defaultColor,
    decoration: TextDecoration.lineThrough,
    fontSize: 13,
    fontWeight: FontWeight.w400,
    height: 1.2,
    letterSpacing: 0,
  );
}
