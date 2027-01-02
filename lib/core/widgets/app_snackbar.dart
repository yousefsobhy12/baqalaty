// The shorthand this lint suggests renders as `new(...)` in the source,
// which hides which widget a call site builds. Keep the explicit names.
// ignore_for_file: unnecessary_type_name_in_constructor

import 'dart:async';

import 'package:baqalaty/core/theme/app_colors.dart';
import 'package:baqalaty/core/theme/app_motion.dart';
import 'package:baqalaty/core/theme/app_radius.dart';
import 'package:baqalaty/core/theme/app_spacing.dart';
import 'package:baqalaty/core/widgets/glass_surface.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:material_ui/material_ui.dart';

/// What the message is about, which picks its icon and colour.
enum AppSnackbarTone { info, success, error, warning }

/// The app's only transient message.
///
/// Behaviour that is deliberate, not default:
/// - one at a time: a new message replaces the current one instead of queueing;
/// - a countdown bar, paused while the user holds the card;
/// - swipe to dismiss;
/// - a destructive action always comes with an action label (Undo).
abstract final class AppSnackbar {
  static OverlayEntry? _entry;
  static Timer? _timer;

  static void show(
    BuildContext context, {
    required String message,
    AppSnackbarTone tone = AppSnackbarTone.info,
    String? actionLabel,
    VoidCallback? onAction,
    Duration duration = const Duration(seconds: 4),
  }) {
    final overlay = Overlay.maybeOf(context, rootOverlay: true);
    if (overlay == null) {
      return;
    }
    dismiss();

    final entry = OverlayEntry(
      builder: (overlayContext) => _SnackbarHost(
        message: message,
        tone: tone,
        actionLabel: actionLabel,
        onAction: onAction,
        duration: duration,
        onDismissed: dismiss,
      ),
    );
    _entry = entry;
    overlay.insert(entry);
  }

  /// Removes the current message immediately, if any.
  static void dismiss() {
    _timer?.cancel();
    _timer = null;
    _entry?.remove();
    _entry = null;
  }
}

class _SnackbarHost extends StatefulWidget {
  const _SnackbarHost({
    required this.message,
    required this.tone,
    required this.actionLabel,
    required this.onAction,
    required this.duration,
    required this.onDismissed,
  });

  final String message;
  final AppSnackbarTone tone;
  final String? actionLabel;
  final VoidCallback? onAction;
  final Duration duration;
  final VoidCallback onDismissed;

  @override
  State<_SnackbarHost> createState() => _SnackbarHostState();
}

class _SnackbarHostState extends State<_SnackbarHost>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: widget.duration,
  );

  @override
  void initState() {
    super.initState();
    _controller.forward();
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        widget.onDismissed();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _pause() {
    if (_controller.isAnimating) {
      _controller.stop();
    }
  }

  void _resume() {
    if (!_controller.isCompleted) {
      _controller.forward();
    }
  }

  (IconData, Color) _visuals(AppColors colors) {
    return switch (widget.tone) {
      AppSnackbarTone.info => (Icons.info_outline_rounded, colors.brand),
      AppSnackbarTone.success => (
        Icons.check_circle_outline_rounded,
        colors.success,
      ),
      AppSnackbarTone.error => (Icons.error_outline_rounded, colors.danger),
      AppSnackbarTone.warning => (
        Icons.warning_amber_rounded,
        colors.highlight,
      ),
    };
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final (IconData icon, Color tint) = _visuals(colors);
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    final bottomInset = MediaQuery.viewPaddingOf(context).bottom + 96;

    final card = Padding(
      padding: EdgeInsets.fromLTRB(AppSpacing.l, 0, AppSpacing.l, bottomInset),
      child: Align(
        alignment: Alignment.bottomCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AppSpacing.maxContentWidth,
          ),
          child: Listener(
            onPointerDown: (_) => _pause(),
            onPointerUp: (_) => _resume(),
            onPointerCancel: (_) => _resume(),
            child: Dismissible(
              key: const ValueKey<String>('app-snackbar'),
              direction: DismissDirection.down,
              onDismissed: (_) => widget.onDismissed(),
              child: GlassSurface(
                radius: AppRadius.m,
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.m,
                  AppSpacing.s,
                  AppSpacing.s,
                  AppSpacing.s,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        Icon(icon, size: 18, color: tint),
                        const SizedBox(width: AppSpacing.s),
                        Expanded(
                          child: Text(
                            widget.message,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ),
                        if (widget.actionLabel != null)
                          TextButton(
                            onPressed: () {
                              widget.onAction?.call();
                              widget.onDismissed();
                            },
                            style: TextButton.styleFrom(
                              minimumSize: const Size(48, 40),
                              foregroundColor: colors.brand,
                            ),
                            child: Text(
                              widget.actionLabel!,
                              style: const TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        IconButton(
                          onPressed: widget.onDismissed,
                          iconSize: 16,
                          visualDensity: VisualDensity.compact,
                          color: colors.textMuted,
                          tooltip: MaterialLocalizations.of(context)
                              .closeButtonTooltip,
                          icon: const Icon(Icons.close_rounded),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    ClipRRect(
                      borderRadius: AppRadius.pill,
                      child: AnimatedBuilder(
                        animation: _controller,
                        builder: (context, _) {
                          return LinearProgressIndicator(
                            value: 1 - _controller.value,
                            minHeight: 3,
                            backgroundColor: colors.outline.withValues(
                              alpha: 0.4,
                            ),
                            valueColor: AlwaysStoppedAnimation<Color>(tint),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );

    if (reduceMotion) {
      return card;
    }
    return card
        .animate()
        .fadeIn(duration: AppMotion.normal)
        .moveY(
          begin: 24,
          end: 0,
          duration: AppMotion.normal,
          curve: AppMotion.standard,
        );
  }
}
