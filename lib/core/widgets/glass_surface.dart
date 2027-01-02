// The shorthand this lint suggests renders as `new(...)` in the source,
// which hides which widget a call site builds. Keep the explicit names.
// ignore_for_file: unnecessary_type_name_in_constructor

import 'dart:ui' show ImageFilter;

import 'package:baqalaty/core/theme/app_colors.dart';
import 'package:baqalaty/core/theme/app_radius.dart';
import 'package:material_ui/material_ui.dart';

/// How strong the glass is. Content cards stay quiet; floating surfaces get
/// the full treatment.
enum GlassTone {
  /// Floating bars, sheets, buy bars: real blur, thin border, top highlight.
  floating,

  /// Cards that sit on top of content: lighter fill, no heavy blur.
  content,
}

/// The one glass surface in the app.
///
/// Blur is expensive, so it is spent only on [GlassTone.floating] and never on
/// rows inside a list.
class GlassSurface extends StatelessWidget {
  const GlassSurface({
    this.child,
    this.tone = GlassTone.floating,
    this.radius = AppRadius.l,
    this.padding,
    this.borderColor,
    this.color,
    this.blurSigma = 26,
    this.onTap,
    super.key,
  });

  final Widget? child;
  final GlassTone tone;
  final double radius;
  final EdgeInsetsGeometry? padding;
  final Color? borderColor;
  final Color? color;
  final double blurSigma;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final isFloating = tone == GlassTone.floating;
    final shape = BorderRadius.circular(radius);

    final Decoration decoration = BoxDecoration(
      borderRadius: shape,
      border: Border.all(
        color: borderColor ?? colors.glassBorder,
        width: isFloating ? 1 : 0.8,
      ),
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: <Color>[
          color ?? (isFloating ? colors.glassFill : colors.surfaceAlt),
          (color ?? (isFloating ? colors.glassFill : colors.surfaceAlt))
              .withValues(alpha: isFloating ? 0.35 : 0.55),
        ],
      ),
      boxShadow: isFloating
          ? <BoxShadow>[
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.35),
                blurRadius: 32,
                offset: const Offset(0, 16),
              ),
            ]
          : null,
    );

    Widget surface = DecoratedBox(
      decoration: decoration,
      child: Padding(padding: padding ?? EdgeInsets.zero, child: child),
    );

    if (isFloating) {
      surface = ClipRRect(
        borderRadius: shape,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma),
          child: surface,
        ),
      );
    } else {
      surface = ClipRRect(borderRadius: shape, child: surface);
    }

    if (onTap == null) {
      return surface;
    }
    return InkWell(onTap: onTap, borderRadius: shape, child: surface);
  }
}
