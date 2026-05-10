library;

import 'package:flutter/animation.dart';

abstract final class Motion {
  // Durations
  static const Duration instant = Duration(milliseconds: 100);
  static const Duration fast = Duration(milliseconds: 220);
  static const Duration medium = Duration(milliseconds: 320);
  static const Duration slow = Duration(milliseconds: 450);
  static const Duration splash = Duration(milliseconds: 1400);
  static const Duration splashShowcase = Duration(milliseconds: 5200);
  static const Duration shimmer = Duration(milliseconds: 1500);
  static const Duration heartBurst = Duration(milliseconds: 600);
  static const Duration filterChip = Duration(milliseconds: 450);
  static const Duration appSwitch = Duration(milliseconds: 520);
  static const Duration searchDebounce = Duration(milliseconds: 260);
  static const Duration livePulse = Duration(milliseconds: 1200);

  // Curves
  static const Curve standard = Curves.easeOutCubic;
  static const Curve decelerate = Curves.easeOutQuart;
  static const Curve sharp = Curves.easeInOutCubic;
  static const Curve bounce = Curves.easeOutBack;
  static const Curve parallax = Curves.linear;

  // Scroll intent thresholds
  static const double scanningVelocityThreshold = 1800.0;
  static const Duration browsingDebounce = Duration(milliseconds: 600);

  // Parallax factor
  static const double parallaxFactor = 0.3;
}
