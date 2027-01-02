// The shorthand this lint suggests renders as `new(...)` in the source,
// which hides which widget a call site builds. Keep the explicit names.
// ignore_for_file: unnecessary_type_name_in_constructor

import 'package:baqalaty/core/theme/app_colors.dart';
import 'package:baqalaty/core/theme/app_radius.dart';
import 'package:baqalaty/core/theme/app_spacing.dart';
import 'package:baqalaty/core/widgets/app_badge.dart';
import 'package:baqalaty/core/widgets/glass_surface.dart';
import 'package:material_ui/material_ui.dart';

/// One product in a grid.
///
/// It takes plain values rather than an entity so the design system has no
/// dependency on a feature's domain model. Availability is explicit: an
/// out-of-stock card is dimmed, struck through and not tappable, instead of
/// silently failing when the user taps.
class ProductCard extends StatelessWidget {
  const ProductCard({
    required this.title,
    required this.unitLabel,
    required this.priceLabel,
    required this.onTap,
    this.imageUrl,
    this.oldPriceLabel,
    this.badgeLabel,
    this.isAvailable = true,
    this.isAdding = false,
    this.onAdd,
    super.key,
  });

  final String title;
  final String unitLabel;
  final String priceLabel;
  final String? oldPriceLabel;
  final String? badgeLabel;
  final String? imageUrl;
  final bool isAvailable;
  final bool isAdding;
  final VoidCallback? onTap;
  final VoidCallback? onAdd;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final dimmed = !isAvailable;

    return Semantics(
      button: isAvailable,
      enabled: isAvailable,
      label: '$title، $priceLabel',
      child: Opacity(
        opacity: dimmed ? 0.45 : 1,
        child: GlassSurface(
          tone: GlassTone.content,
          radius: AppRadius.m,
          padding: const EdgeInsets.all(AppSpacing.s),
          onTap: isAvailable ? onTap : null,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              AspectRatio(
                aspectRatio: 1.25,
                child: ClipRRect(
                  borderRadius: AppRadius.allXs,
                  child: Stack(
                    fit: StackFit.expand,
                    children: <Widget>[
                      if (imageUrl != null)
                        Image.network(
                          imageUrl!,
                          fit: BoxFit.cover,
                          errorBuilder: (_, _, _) =>
                              ColoredBox(color: colors.surfaceAlt),
                        )
                      else
                        ColoredBox(color: colors.surfaceAlt),
                      if (badgeLabel != null)
                        PositionedDirectional(
                          top: AppSpacing.xs,
                          start: AppSpacing.xs,
                          child: AppBadge(
                            badgeLabel!,
                            tone: AppBadgeTone.accent,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.s),
              Text(
                title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleSmall,
              ),
              const SizedBox(height: 2),
              Text(
                unitLabel,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.labelSmall
                    ?.copyWith(color: colors.textMuted),
              ),
              const SizedBox(height: AppSpacing.s),
              Row(
                children: <Widget>[
                  Expanded(
                    child: Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: AppSpacing.xs,
                      children: <Widget>[
                        Text(
                          priceLabel,
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                            color: colors.textPrimary,
                          ),
                        ),
                        if (oldPriceLabel != null)
                          Text(
                            oldPriceLabel!,
                            style: TextStyle(
                              fontSize: 10.5,
                              color: colors.textMuted,
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                      ],
                    ),
                  ),
                  if (isAvailable)
                    _AddButton(isLoading: isAdding, onTap: onAdd),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AddButton extends StatelessWidget {
  const _AddButton({required this.isLoading, required this.onTap});

  final bool isLoading;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Semantics(
      button: true,
      child: Material(
        color: colors.brand,
        borderRadius: AppRadius.allXs,
        child: InkWell(
          onTap: isLoading ? null : onTap,
          borderRadius: AppRadius.allXs,
          child: SizedBox(
            width: 34,
            height: 34,
            child: isLoading
                ? Padding(
                    padding: const EdgeInsets.all(9),
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(colors.onBrand),
                    ),
                  )
                : Icon(Icons.add_rounded, size: 20, color: colors.onBrand),
          ),
        ),
      ),
    );
  }
}
