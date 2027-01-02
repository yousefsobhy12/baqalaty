// The shorthand this lint suggests renders as `new(...)` in the source,
// which hides which widget a call site builds. Keep the explicit names.
// ignore_for_file: unnecessary_type_name_in_constructor

import 'dart:ui' show ImageFilter;

import 'package:baqalaty/core/theme/app_colors.dart';
import 'package:baqalaty/core/theme/app_motion.dart';
import 'package:baqalaty/core/theme/app_radius.dart';
import 'package:material_ui/material_ui.dart';

/// One destination in [AppNavBar].
class AppNavDestination {
  const AppNavDestination({
    required this.label,
    required this.icon,
    required this.selectedIcon,
  });

  final String label;
  final IconData icon;
  final IconData selectedIcon;
}

/// The bottom bar shared by every tab.
///
/// The glass treatment (blur + thin border + top highlight) is applied here
/// once so no screen has to repeat it.
class AppNavBar extends StatelessWidget {
  const AppNavBar({
    required this.destinations,
    required this.currentIndex,
    required this.onSelected,
    super.key,
  });

  final List<AppNavDestination> destinations;
  final int currentIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final reduceMotion = MediaQuery.disableAnimationsOf(context);

    return SafeArea(
      top: false,
      minimum: const EdgeInsets.fromLTRB(12, 0, 12, 12),
      child: ClipRRect(
        borderRadius: AppRadius.allXl,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: colors.surface.withValues(alpha: 0.82),
              borderRadius: AppRadius.allXl,
              border: Border.all(color: colors.glassBorder),
            ),
            // No fixed height: the bar grows with the system text scale
            // instead of clipping its labels.
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Row(
                children: <Widget>[
                  for (int i = 0; i < destinations.length; i++)
                    Expanded(
                      child: _NavItem(
                        destination: destinations[i],
                        isSelected: i == currentIndex,
                        duration: reduceMotion
                            ? AppMotion.none
                            : AppMotion.fast,
                        onTap: () => onSelected(i),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.destination,
    required this.isSelected,
    required this.duration,
    required this.onTap,
  });

  final AppNavDestination destination;
  final bool isSelected;
  final Duration duration;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tint = isSelected ? colors.brand : colors.textMuted;

    return Semantics(
      selected: isSelected,
      button: true,
      label: destination.label,
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.allS,
        child: Column(
          // The bar is given a loose height by the Scaffold, so the item must
          // size itself: without `min` the column fills the screen and pushes
          // the whole bar over the content.
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            AnimatedContainer(
              duration: duration,
              width: 34,
              height: 28,
              decoration: BoxDecoration(
                color: isSelected
                    ? colors.brand.withValues(alpha: 0.14)
                    : Colors.transparent,
                borderRadius: AppRadius.allXs,
              ),
              child: Icon(
                isSelected ? destination.selectedIcon : destination.icon,
                size: 19,
                color: tint,
              ),
            ),
            const SizedBox(height: 4),
            // Material's own navigation bar clamps its labels too: without a
            // cap a 1.5 text scale breaks "Categories" mid-word. Content text
            // still scales fully; only the bar's own label is capped.
            MediaQuery.withClampedTextScaling(
              maxScaleFactor: 1.2,
              child: Text(
                destination.label,
                maxLines: 1,
                overflow: TextOverflow.visible,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  color: tint,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
