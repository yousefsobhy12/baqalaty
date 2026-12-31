import 'package:flutter/animation.dart';

/// Motion tokens. Every duration and curve lives here so the whole app moves
/// with one rhythm, and so `reduce motion` can switch them off in one place.
abstract final class AppMotion {
  static const Duration fast = Duration(milliseconds: 140);
  static const Duration normal = Duration(milliseconds: 240);
  static const Duration slow = Duration(milliseconds: 380);

  static const Curve standard = Curves.easeOutCubic;
  static const Curve emphasized = Curves.easeOutBack;

  /// Global switch used by widgets that animate. Set from
  /// `MediaQuery.disableAnimationsOf(context)` where a widget animates.
  static const Duration none = Duration.zero;
}
