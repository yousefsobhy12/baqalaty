import 'package:flutter/widgets.dart';

/// Corner radii from the approved design file.
abstract final class AppRadius {
  static const double xs = 10;
  static const double s = 14;
  static const double m = 18;
  static const double l = 22;
  static const double xl = 24;
  static const double phone = 42;

  static const BorderRadius allXs = BorderRadius.all(Radius.circular(xs));
  static const BorderRadius allS = BorderRadius.all(Radius.circular(s));
  static const BorderRadius allM = BorderRadius.all(Radius.circular(m));
  static const BorderRadius allL = BorderRadius.all(Radius.circular(l));
  static const BorderRadius allXl = BorderRadius.all(Radius.circular(xl));

  /// Pills, chips and badges.
  static const BorderRadius pill = BorderRadius.all(Radius.circular(999));
}
