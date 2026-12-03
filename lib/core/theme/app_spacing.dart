import 'package:flutter/material.dart';

abstract final class AppSpacing {
  // Spacing tokens
  static const double none = 0;
  static const double xxs = 4;
  static const double xs = 8;
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
  static const double xxl = 48;
  static const double xxxl = 64;
  static const double section = 96;
  static const double sectionLarge = 128;

  // Vertical gaps
  static const vXXS = SizedBox(height: xxs);
  static const vXS = SizedBox(height: xs);
  static const vSM = SizedBox(height: sm);
  static const vMD = SizedBox(height: md);
  static const vLG = SizedBox(height: lg);
  static const vXL = SizedBox(height: xl);
  static const vXXL = SizedBox(height: xxl);
  static const vXXXL = SizedBox(height: xxxl);
  static const vSection = SizedBox(height: section);
  static const vSectionLarge = SizedBox(height: sectionLarge);

  // Horizontal gaps
  static const hXXS = SizedBox(width: xxs);
  static const hXS = SizedBox(width: xs);
  static const hSM = SizedBox(width: sm);
  static const hMD = SizedBox(width: md);
  static const hLG = SizedBox(width: lg);
  static const hXL = SizedBox(width: xl);
  static const hXXL = SizedBox(width: xxl);
  static const hXXXL = SizedBox(width: xxxl);
  static const hSection = SizedBox(width: section);
  static const hSectionLarge = SizedBox(width: sectionLarge);
}
