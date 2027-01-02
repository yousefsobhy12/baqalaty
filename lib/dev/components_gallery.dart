// The shorthand this lint suggests renders as `new(...)` in the source,
// which hides which widget a call site builds. Keep the explicit names.
// ignore_for_file: unnecessary_type_name_in_constructor

import 'package:baqalaty/core/l10n/l10n.dart';
import 'package:baqalaty/core/theme/app_colors.dart';
import 'package:baqalaty/core/theme/app_radius.dart';
import 'package:baqalaty/core/theme/app_spacing.dart';
import 'package:baqalaty/core/widgets/app_badge.dart';
import 'package:baqalaty/core/widgets/app_button.dart';
import 'package:baqalaty/core/widgets/app_snackbar.dart';
import 'package:baqalaty/core/widgets/glass_surface.dart';
import 'package:baqalaty/core/widgets/product_card.dart';
import 'package:baqalaty/core/widgets/section_header.dart';
import 'package:baqalaty/core/widgets/state_views.dart';
import 'package:material_ui/material_ui.dart';

/// Development-only page that shows every shared component at once, so the
/// visual gate is one screenshot instead of hunting through screens.
///
/// It is registered as a route only in debug builds and is removed before
/// release, like every other tool under `lib/dev/`.
///
/// Every sample string is demo data, not product copy, so it lives here in
/// both languages instead of the app's ARB files. Switching the app language
/// switches the gallery with it, which is the point: it shows the components
/// in Arabic RTL and in English LTR.
class ComponentsGallery extends StatelessWidget {
  const ComponentsGallery({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final demo = _Demo.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(demo.title)),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.l),
        children: <Widget>[
          SectionHeader(title: demo.buttons),
          const SizedBox(height: AppSpacing.s),
          AppButton(label: demo.primary, onPressed: _noop),
          const SizedBox(height: AppSpacing.s),
          AppButton(label: demo.loading, onPressed: _noop, isLoading: true),
          const SizedBox(height: AppSpacing.s),
          AppButton(
            label: demo.secondary,
            variant: AppButtonVariant.secondary,
            onPressed: _noop,
          ),
          const SizedBox(height: AppSpacing.s),
          Row(
            children: <Widget>[
              Expanded(
                child: AppButton(
                  label: demo.ghost,
                  variant: AppButtonVariant.ghost,
                  onPressed: _noop,
                ),
              ),
              const SizedBox(width: AppSpacing.s),
              Expanded(
                child: AppButton(
                  label: demo.delete,
                  variant: AppButtonVariant.danger,
                  onPressed: _noop,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),

          SectionHeader(title: demo.badges),
          const SizedBox(height: AppSpacing.s),
          Wrap(
            spacing: AppSpacing.s,
            runSpacing: AppSpacing.s,
            children: <Widget>[
              AppBadge(demo.fresh),
              AppBadge(demo.off, tone: AppBadgeTone.accent),
              AppBadge(demo.inProgress, tone: AppBadgeTone.neutral),
              AppBadge(demo.cancelled, tone: AppBadgeTone.danger),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),

          SectionHeader(title: demo.cards, actionLabel: demo.seeAll),
          const SizedBox(height: AppSpacing.s),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Expanded(
                child: ProductCard(
                  title: demo.cheese,
                  unitLabel: demo.cheeseUnit,
                  priceLabel: demo.cheesePrice,
                  oldPriceLabel: demo.cheeseOld,
                  badgeLabel: demo.off,
                  onTap: _noop,
                ),
              ),
              const SizedBox(width: AppSpacing.m),
              Expanded(
                child: ProductCard(
                  title: demo.milk,
                  unitLabel: demo.milkUnit,
                  priceLabel: demo.milkPrice,
                  isAvailable: false,
                  onTap: _noop,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),

          SectionHeader(title: demo.loadingSection),
          const SizedBox(height: AppSpacing.s),
          const SkeletonBox(height: 20),
          const SizedBox(height: AppSpacing.s),
          const SkeletonBox(height: 20, width: 180),
          const SizedBox(height: AppSpacing.xl),

          SectionHeader(title: demo.empty),
          EmptyStateView(
            title: demo.emptyTitle,
            message: demo.emptyMessage,
            actionLabel: demo.emptyAction,
            onAction: _noop,
          ),
          const SizedBox(height: AppSpacing.xl),

          SectionHeader(title: demo.error),
          ErrorStateView(message: l10n.errorNetwork, onRetry: _noop),
          const SizedBox(height: AppSpacing.xl),

          SectionHeader(title: demo.snackbar),
          AppButton(
            label: demo.showSnackbar,
            variant: AppButtonVariant.secondary,
            onPressed: () => AppSnackbar.show(
              context,
              message: demo.snackMessage,
              tone: AppSnackbarTone.success,
              actionLabel: demo.snackAction,
              onAction: _noop,
            ),
          ),
          const SizedBox(height: AppSpacing.xl),

          SectionHeader(title: demo.glass),
          GlassSurface(
            padding: const EdgeInsets.all(AppSpacing.l),
            child: Row(
              children: <Widget>[
                Icon(Icons.blur_on_rounded, color: colors.brand),
                const SizedBox(width: AppSpacing.m),
                Expanded(child: Text(demo.glassFloating)),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.s),
          GlassSurface(
            tone: GlassTone.content,
            radius: AppRadius.m,
            padding: const EdgeInsets.all(AppSpacing.l),
            child: Text(demo.glassContent),
          ),
          const SizedBox(height: AppSpacing.xxxl),
        ],
      ),
    );
  }
}

/// Demo copy for the gallery in both languages, picked by the app's locale.
enum _Demo {
  ar(
    title: 'المكوّنات',
    buttons: 'الأزرار',
    primary: 'أساسي',
    loading: 'بيحمّل',
    secondary: 'ثانوي',
    ghost: 'خفيف',
    delete: 'احذف',
    badges: 'الشارات',
    fresh: 'طازج اليوم',
    off: 'خصم 14%',
    inProgress: 'جاري',
    cancelled: 'ملغي',
    cards: 'كروت المنتجات',
    seeAll: 'عرض الكل',
    cheese: 'جبنة بيضاء بلدي',
    cheeseUnit: 'كيلو · مزرعة النور',
    cheesePrice: '150 ج.م',
    cheeseOld: '175 ج.م',
    milk: 'لبن كامل الدسم',
    milkUnit: 'لتر',
    milkPrice: '42 ج.م',
    loadingSection: 'التحميل',
    empty: 'فاضي',
    emptyTitle: 'السلة فاضية',
    emptyMessage: 'ضيف حاجة تبدأ بيها',
    emptyAction: 'اتفضل المنتجات',
    error: 'خطأ',
    snackbar: 'الرسائل',
    showSnackbar: 'اعرض رسالة',
    snackMessage: 'اتشال من السلة',
    snackAction: 'رجّعه',
    glass: 'الجلاس',
    glassFloating: 'سطح زجاجي عائم',
    glassContent: 'سطح زجاجي للمحتوى',
  ),

  en(
    title: 'Components',
    buttons: 'Buttons',
    primary: 'Primary',
    loading: 'Loading',
    secondary: 'Secondary',
    ghost: 'Ghost',
    delete: 'Delete',
    badges: 'Badges',
    fresh: 'Fresh today',
    off: '14% off',
    inProgress: 'In progress',
    cancelled: 'Cancelled',
    cards: 'Product cards',
    seeAll: 'See all',
    cheese: 'White country cheese',
    cheeseUnit: 'Kilo · El Nour farm',
    cheesePrice: 'EGP 150',
    cheeseOld: 'EGP 175',
    milk: 'Whole milk',
    milkUnit: 'Litre',
    milkPrice: 'EGP 42',
    loadingSection: 'Loading',
    empty: 'Empty',
    emptyTitle: 'Your cart is empty',
    emptyMessage: 'Add something to get started',
    emptyAction: 'Browse products',
    error: 'Error',
    snackbar: 'Snackbar',
    showSnackbar: 'Show a message',
    snackMessage: 'Removed from the cart',
    snackAction: 'Undo',
    glass: 'Glass',
    glassFloating: 'Floating glass surface',
    glassContent: 'Content glass surface',
  );

  _Demo({
    required this.title,
    required this.buttons,
    required this.primary,
    required this.loading,
    required this.secondary,
    required this.ghost,
    required this.delete,
    required this.badges,
    required this.fresh,
    required this.off,
    required this.inProgress,
    required this.cancelled,
    required this.cards,
    required this.seeAll,
    required this.cheese,
    required this.cheeseUnit,
    required this.cheesePrice,
    required this.cheeseOld,
    required this.milk,
    required this.milkUnit,
    required this.milkPrice,
    required this.loadingSection,
    required this.empty,
    required this.emptyTitle,
    required this.emptyMessage,
    required this.emptyAction,
    required this.error,
    required this.snackbar,
    required this.showSnackbar,
    required this.snackMessage,
    required this.snackAction,
    required this.glass,
    required this.glassFloating,
    required this.glassContent,
  });

  final String title;
  final String buttons;
  final String primary;
  final String loading;
  final String secondary;
  final String ghost;
  final String delete;
  final String badges;
  final String fresh;
  final String off;
  final String inProgress;
  final String cancelled;
  final String cards;
  final String seeAll;
  final String cheese;
  final String cheeseUnit;
  final String cheesePrice;
  final String cheeseOld;
  final String milk;
  final String milkUnit;
  final String milkPrice;
  final String loadingSection;
  final String empty;
  final String emptyTitle;
  final String emptyMessage;
  final String emptyAction;
  final String error;
  final String snackbar;
  final String showSnackbar;
  final String snackMessage;
  final String snackAction;
  final String glass;
  final String glassFloating;
  final String glassContent;

  static _Demo of(BuildContext context) =>
      Localizations.localeOf(context).languageCode == 'ar' ? ar : en;
}

void _noop() {}
