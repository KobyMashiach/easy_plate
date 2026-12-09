import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_motion.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/utils/i18n/strings.g.dart';
import '../../../../core/widgets/clay/clay.dart';
import '../../data/datasources/recipes_ui_store.dart';
import '../../domain/entities/recipe_entity.dart';
import '../../../../core/features/feature_gate.dart';
import 'most_cooked_sheet.dart';
import 'recipe_card.dart';

/// "Most cooked" and "Recently cooked" at the top of My Recipes (flag
/// `recentCooked`): the dishes this account actually makes, one swipe away
/// instead of a search. Fed by the cook-mode sessions recorded on this
/// device ([RecipesUiStore]); each row is left out while it has nothing,
/// and a deleted recipe is simply not found in [recipes].
class CookedRows extends StatefulWidget {
  /// The recipes the list shows now — a hidden or deleted one is not here,
  /// so it drops out of the rows too.
  final List<RecipeEntity> recipes;

  /// The grid's own card, with the grid's taps, so a card behaves the same
  /// wherever it is drawn.
  final Widget Function(RecipeEntity recipe) cardBuilder;

  /// Folded away (Koby, 2026-11-24): the page opens on its title, search
  /// and the mine/saved switch; the rows come down only when the list is
  /// pulled past its top, and a small hint with an up arrow says so.
  final bool collapsed;

  /// Opens the rows from the hint, for whoever does not pull.
  final VoidCallback? onReveal;

  /// Opens a recipe from the ranked list, the way its card would.
  final void Function(RecipeEntity recipe)? onOpen;

  /// Premium-only and this account is free (Koby, 2026-12-10): the pull
  /// still opens, onto a card that says so and leads to the paywall,
  /// instead of the rows.
  final bool locked;

  /// The list is held past its top: the folded hint says "let go to
  /// show", and letting go opens the rows.
  final bool armed;

  const CookedRows({
    super.key,
    required this.recipes,
    required this.cardBuilder,
    this.collapsed = false,
    this.onReveal,
    this.onOpen,
    this.locked = false,
    this.armed = false,
  });

  static const _cardWidth = 168.0;

  @override
  State<CookedRows> createState() => _CookedRowsState();
}

class _CookedRowsState extends State<CookedRows>
    with AutomaticKeepAliveClientMixin, SingleTickerProviderStateMixin {
  /// Opening is slow on purpose (Koby, 2026-12-10: "it just jumps"): after
  /// the finger lets go, the rows unfold from the top over ~2 s and the
  /// list below is pushed down with them. Folding is quick.
  static const _openDuration = Duration(milliseconds: 1800);
  static const _foldDuration = Duration(milliseconds: 260);

  late final AnimationController _open = AnimationController(
    vsync: this,
    value: widget.collapsed ? 0 : 1,
  );

  /// Kept while scrolled out of view: the page's list would otherwise
  /// drop it and build it afresh, with no history until the box is read
  /// again, so the open rows vanished on the way back up and the list
  /// jumped (Koby, 2026-12-09: open stays open until the page is left).
  @override
  bool get wantKeepAlive => true;

  final _store = RecipesUiStore.instance;
  Map<String, CookRecord> _history = const {};

  @override
  void initState() {
    super.initState();
    _load();
    _store.revision.addListener(_load);
  }

  @override
  void didUpdateWidget(CookedRows old) {
    super.didUpdateWidget(old);
    if (old.collapsed == widget.collapsed) return;
    if (AppMotion.reduced(context)) {
      _open.value = widget.collapsed ? 0 : 1;
    } else if (widget.collapsed) {
      _open.animateBack(0, duration: _foldDuration, curve: Curves.easeIn);
    } else {
      _open.animateTo(1, duration: _openDuration);
    }
  }

  @override
  void dispose() {
    _store.revision.removeListener(_load);
    _open.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final history = await _store.cookHistory();
    if (mounted) setState(() => _history = history);
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final recent = recentlyCooked(_history, widget.recipes);
    final most = mostCooked(_history, widget.recipes);
    if (!widget.locked && recent.isEmpty && most.isEmpty) {
      return const SizedBox.shrink();
    }
    final content = widget.locked
        ? _lockedCard()
        : Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            // Most cooked leads (Koby, 2026-12-09): the favourites are
            // what the cook comes back for; the recent row follows.
            children: [
              if (most.isNotEmpty)
                _row(
                  t.recipe.mostCooked,
                  [for (final e in most) e.$1],
                  counts: {for (final e in most) e.$1.id: e.$2.count},
                  onAll: FeaturesFlags.mostCookedList.isEnabled
                      ? () => showMostCookedSheet(
                          context,
                          ranking: cookRanking(_history, widget.recipes),
                          onOpen: widget.onOpen,
                        )
                      : null,
                ),
              if (recent.isNotEmpty) _row(t.recipe.recentlyCooked, recent),
            ],
          );
    // The space grows smoothly from the top (ease in-out over the whole
    // 1.8 s, so it reads as a slow scroll, not a jump); the rows fade in
    // over its second half; the hint folds away as they come.
    const grow = Curves.easeInOutCubic;
    const fadeIn = Interval(0.35, 1, curve: Curves.easeOut);
    const hintOut = Interval(0, 0.3, curve: Curves.easeIn);
    return AnimatedBuilder(
      animation: _open,
      builder: (context, _) {
        final v = _open.value;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (v < 1)
              ClipRect(
                child: Align(
                  alignment: Alignment.topCenter,
                  heightFactor: 1 - hintOut.transform(v),
                  child: Opacity(
                    opacity: 1 - hintOut.transform(v),
                    child: _hint(),
                  ),
                ),
              ),
            // Not built at all while folded: no photos loading for rows
            // nobody opened.
            if (v > 0)
              ClipRect(
                child: Align(
                  alignment: Alignment.bottomCenter,
                  heightFactor: grow.transform(v),
                  child: Opacity(opacity: fadeIn.transform(v), child: content),
                ),
              ),
          ],
        );
      },
    );
  }

  /// What a free account finds when it pulls: the two rows by name, that
  /// they are Premium, and the way there.
  Widget _lockedCard() {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
      child: ClayCard(
        radius: AppRadius.md,
        padding: const EdgeInsets.all(AppSpacing.gutter),
        color: AppColors.primaryFixed,
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.workspace_premium_rounded,
                color: AppColors.onPrimary,
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    t.recipe.cookedLockedTitle,
                    style: AppTextStyles.bodyLg.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    t.recipe.cookedLockedBody,
                    style: AppTextStyles.labelMd.copyWith(
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  ClayButton(
                    label: t.feature.premiumOnly,
                    icon: Icons.lock_open_rounded,
                    onPressed: () =>
                        explainAccess(context, FeaturesFlags.recentCooked),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _hint() {
    // Held past the top: the hint turns to "let go", in the accent colour,
    // its arrow flipped down — the pull has caught.
    final armed = widget.armed;
    final color = armed ? AppColors.primary : AppColors.onSurfaceVariant;
    final label = armed
        ? t.recipe.cookedRelease
        : widget.locked
        ? t.recipe.cookedHintLocked
        : t.recipe.cookedHint;
    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      child: InkWell(
        onTap: widget.onReveal,
        borderRadius: BorderRadius.circular(AppRadius.md),
        child: Padding(
          padding: const EdgeInsets.only(
            top: AppSpacing.xs,
            bottom: AppSpacing.sm,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedRotation(
                turns: armed ? 0.5 : 0,
                duration: AppMotion.quick,
                curve: AppMotion.easeOut,
                child: Icon(
                  Icons.keyboard_double_arrow_up_rounded,
                  size: 16,
                  color: color,
                ),
              ),
              const SizedBox(width: AppSpacing.xs),
              Text(
                label,
                style: AppTextStyles.labelSm.copyWith(
                  color: color,
                  fontWeight: armed ? FontWeight.w700 : null,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// One row of cards. [counts] puts "cooked N times" under each card;
  /// [onAll] draws the arrow at the title's far end that opens the list.
  Widget _row(
    String title,
    List<RecipeEntity> recipes, {
    Map<String, int>? counts,
    VoidCallback? onAll,
  }) {
    const countLine = 26.0;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // The whole title line opens the list, not only its arrow
          // (Koby, 2026-12-09).
          Semantics(
            button: onAll != null,
            hint: onAll != null ? t.recipe.allCooked : null,
            child: InkWell(
              onTap: onAll,
              borderRadius: BorderRadius.circular(AppRadius.md),
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 48),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(title, style: AppTextStyles.headlineMd),
                    ),
                    if (onAll != null)
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.sm,
                        ),
                        // Mirrors itself: points left in Hebrew.
                        child: Icon(
                          Icons.arrow_forward_ios_rounded,
                          size: 20,
                          color: AppColors.primary,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          SizedBox(
            height: RecipeCard.height + (counts == null ? 0 : countLine),
            // Out to the screen edges, so a card scrolling past is cut by
            // the edge rather than by the page margin.
            child: OverflowBox(
              maxWidth: MediaQuery.sizeOf(context).width,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.marginMobile,
                ),
                itemCount: recipes.length,
                separatorBuilder: (_, _) =>
                    const SizedBox(width: AppSpacing.sm),
                itemBuilder: (context, index) {
                  final recipe = recipes[index];
                  final count = counts?[recipe.id];
                  return SizedBox(
                    width: CookedRows._cardWidth,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        widget.cardBuilder(recipe),
                        if (count != null)
                          SizedBox(
                            height: countLine,
                            child: Align(
                              alignment: AlignmentDirectional.bottomStart,
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.local_fire_department_rounded,
                                    size: 16,
                                    color: AppColors.primary,
                                  ),
                                  const SizedBox(width: AppSpacing.xs),
                                  Flexible(
                                    child: Text(
                                      t.recipe.cookedTimes(n: count),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: AppTextStyles.labelMd.copyWith(
                                        color: AppColors.onSurfaceVariant,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
