library;

import 'package:flutter/material.dart';

abstract final class AppColors {
  static const Color brand = Color(0xFF111111);
  static const Color brandLight = Color(0xFF1F7AFF);
  static const Color brandDark = Color(0xFF000000);
  static const Color brandGlow = Color(0x14111111);

  static const Color accent = Color(0xFF1F7AFF);
  static const Color accentGlow = Color(0x1F1F7AFF);

  static const Color backgroundLight = Color(0xFFFFFFFF);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color onBackgroundLight = Color(0xFF111111);
  static const Color onSurfaceLight = Color(0xFF191817);
  static const Color subtleLight = Color(0xFF8F9297);
  static const Color borderLight = Color(0xFFE8EAEE);
  static const Color dividerLight = Color(0xFFF1F2F4);

  static const Color backgroundDark = Color(0xFF050505);
  static const Color surfaceDark = Color(0xFF111111);
  static const Color surface2Dark = Color(0xFF191919);
  static const Color surface3Dark = Color(0xFF222224);
  static const Color onBackgroundDark = Color(0xFFF7F2EC);
  static const Color onSurfaceDark = Color(0xFFEDE7DF);
  static const Color subtleDark = Color(0xFF908A84);
  static const Color borderDark = Color(0xFF2D2926);
  static const Color dividerDark = Color(0xFF1D1A18);

  static const Color glassDark = Color(0xB30D0D0D);
  static const Color glassLight = Color(0xF2FFFFFF);
  static const Color glassBorder = Color(0x24FFFFFF);

  static const Color success = Color(0xFF42C77B);
  static const Color warning = Color(0xFFFFB454);
  static const Color error = Color(0xFFFF5C52);
  static const Color info = Color(0xFF69A7FF);

  static const Color popularSize = Color(0xFF1F7AFF);
  static const Color lowReturns = Color(0xFF42C77B);
  static const Color restocked = Color(0xFFFFB454);

  static const LinearGradient splashGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFFFFFFF), Color(0xFFF7F8FA)],
  );

  static const LinearGradient heroOverlay = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Colors.transparent, Color(0xE6000000)],
  );

  static const LinearGradient cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFFFFFF), Color(0xFFF7F8FA)],
  );

  static const LinearGradient brandGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [Color(0xFF111111), Color(0xFF111111)],
  );

  static const LinearGradient profileGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFFFFFF), Color(0xFFF5F6F8)],
  );
}
