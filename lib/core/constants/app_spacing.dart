import 'package:flutter/widgets.dart';

abstract final class AppSpacing {
  static const double xxs = 4;
  static const double xs = 6;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double xxxl = 32;
  static const double huge = 40;

  static const EdgeInsets screen = EdgeInsets.fromLTRB(20, 8, 20, 28);
  static const EdgeInsets card = EdgeInsets.all(16);
  static const EdgeInsets cardLarge = EdgeInsets.all(20);

  static EdgeInsets dashboard(double width) {
    const double maxContentWidth = 640;
    final double inset = width > maxContentWidth + 40
        ? (width - maxContentWidth) / 2
        : xl;
    return EdgeInsets.fromLTRB(inset, 20, inset, 28);
  }
}

abstract final class AppRadius {
  static const double sm = 10;
  static const double md = 14;
  static const double lg = 18;
  static const double xl = 22;
  static const double pill = 100;

  static const BorderRadius card = BorderRadius.all(Radius.circular(lg));
  static const BorderRadius cardLarge = BorderRadius.all(Radius.circular(xl));
  static const BorderRadius button = BorderRadius.all(Radius.circular(md));
  static const BorderRadius pillRadius = BorderRadius.all(
    Radius.circular(pill),
  );
}
