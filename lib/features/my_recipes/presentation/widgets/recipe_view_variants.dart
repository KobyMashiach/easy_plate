import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/utils/duration_label.dart';
import '../../../../core/utils/i18n/strings.g.dart';
import '../../../../core/widgets/clay/clay.dart';
import '../../../../core/widgets/drag_order_sheet.dart';
import '../../../../core/widgets/nutrition/nutrition_widgets.dart';
import '../../domain/entities/recipe_entity.dart';
import '../recipe_view_mode.dart';

/// The taps every layout of a recipe shares, so a tile, a row and a card
/// behave the same.
class RecipeTaps {
  final VoidCallback onTap;
  final VoidCallback? onLongPress;

  /// A copy saved from the community: takes it out of My Recipes.
  final VoidCallback? onRemove;

  const RecipeTaps({required this.onTap, this.onLongPress, this.onRemove});
}

int _totalMinutes(RecipeEntity recipe) =>
    (recipe.prepTimeMinutes ?? 0) + (recipe.cookTimeMinutes ?? 0);

/// Four to a row: the photo, square, and two lines of name under it.
class RecipeTile extends StatelessWidget {
  final RecipeEntity recipe;
  final RecipeTaps taps;

  const RecipeTile({super.key, required this.recipe, required this.taps});

  /// The name's two lines under the square photo.
  static const textHeight = 40.0;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: recipe.title,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: taps.onTap,
        onLongPress: taps.onLongPress ?? taps.onRemove,
        behavior: HitTestBehavior.opaque,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AspectRatio(
              aspectRatio: 1,
              child: ClayImage(
                fileName: recipe.imageFileName,
                remotePath: recipe.imageStoragePath,
                radius: AppRadius.std,
                fallbackIconSize: 24,
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            SizedBox(
              height: textHeight - AppSpacing.xs,
              child: Text(
                recipe.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.labelSm.copyWith(
                  fontWeight: FontWeight.w700,
                  height: 1.2,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A list row: thumbnail, name, and the total time and calories under it.
class RecipeListRow extends StatelessWidget {
  final RecipeEntity recipe;
  final RecipeTaps taps;

  const RecipeListRow({super.key, required this.recipe, required this.taps});

  static const height = 88.0;

  @override
  Widget build(BuildContext context) {
    final minutes = _totalMinutes(recipe);
    final calories = recipe.nutrition?.calories;
    final meta = [
      if (minutes > 0) durationLabel(minutes),
      if (calories != null) '${kcalNumber(calories)} ${t.nutrition.kcal}',
    ].join(' · ');
    return SizedBox(
      height: height,
      child: ClayCard(
        radius: AppRadius.md,
        padding: const EdgeInsets.all(AppSpacing.base),
        onTap: taps.onTap,
        onLongPress: taps.onLongPress,
        child: Row(
          children: [
            AspectRatio(
              aspectRatio: 1,
              child: ClayImage(
                fileName: recipe.imageFileName,
                remotePath: recipe.imageStoragePath,
                radius: AppRadius.std,
                fallbackIconSize: 24,
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    recipe.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.bodyMd.copyWith(
                      fontWeight: FontWeight.w700,
                      height: 1.25,
                    ),
                  ),
                  if (meta.isNotEmpty) ...[
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      meta,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.labelMd.copyWith(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            if (taps.onRemove case final remove?)
              IconButton(
                tooltip: t.community.removeSaved,
                icon: Icon(
                  Icons.bookmark_remove_rounded,
                  size: 20,
                  color: AppColors.error,
                ),
                onPressed: remove,
              )
            else
              // Mirrors itself: points left in Hebrew.
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 16,
                color: AppColors.outline,
              ),
          ],
        ),
      ),
    );
  }
}

/// Text only: the name and the total time on one line, rows divided by a
/// rule. A long collection, searched by name, fits a screen at a time.
class RecipeCompactRow extends StatelessWidget {
  final RecipeEntity recipe;
  final RecipeTaps taps;

  const RecipeCompactRow({super.key, required this.recipe, required this.taps});

  static const height = 52.0;

  @override
  Widget build(BuildContext context) {
    final minutes = _totalMinutes(recipe);
    return InkWell(
      onTap: taps.onTap,
      onLongPress: taps.onLongPress,
      borderRadius: BorderRadius.circular(AppRadius.std),
      child: Container(
        height: height,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(color: AppColors.outlineVariant, width: 0.5),
          ),
        ),
        child: Row(
          children: [
            Icon(
              Icons.restaurant_menu_rounded,
              size: 16,
              color: AppColors.primary,
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Text(
                recipe.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.bodyMd.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            if (minutes > 0) ...[
              const SizedBox(width: AppSpacing.sm),
              Text(
                durationLabel(minutes),
                style: AppTextStyles.labelMd.copyWith(
                  color: AppColors.onSurfaceVariant,
                ),
              ),
            ],
            if (taps.onRemove case final remove?)
              IconButton(
                tooltip: t.community.removeSaved,
                visualDensity: VisualDensity.compact,
                icon: Icon(
                  Icons.bookmark_remove_rounded,
                  size: 18,
                  color: AppColors.error,
                ),
                onPressed: remove,
              ),
          ],
        ),
      ),
    );
  }
}

/// The layout picker: six rows, each with its icon, name and what it
/// shows; the current one ticked. Returns the pick, or null.
///
/// [onReorder], when given, adds "reorder by dragging" under the layouts;
/// the sheet closes and it runs.
Future<RecipeViewMode?> showRecipeViewModeSheet(
  BuildContext context, {
  required RecipeViewMode current,
  VoidCallback? onReorder,
}) {
  return showModalBottomSheet<RecipeViewMode>(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (sheetContext) => SafeArea(
      top: false,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLowest,
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(AppRadius.lg),
          ),
        ),
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.marginMobile,
          AppSpacing.sm,
          AppSpacing.marginMobile,
          AppSpacing.lg,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.outlineVariant,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.gutter),
              ClaySectionHeader(
                title: t.recipe.viewModes.title,
                underline: true,
              ),
              const SizedBox(height: AppSpacing.sm),
              for (final mode in RecipeViewMode.values)
                _ModeRow(
                  mode: mode,
                  selected: mode == current,
                  onTap: () => Navigator.of(sheetContext).pop(mode),
                ),
              if (onReorder != null) ...[
                const Divider(height: AppSpacing.lg),
                ListTile(
                  onTap: () {
                    Navigator.of(sheetContext).pop();
                    onReorder();
                  },
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.sm,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadius.md),
                  ),
                  leading: Container(
                    width: 44,
                    height: 44,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(AppRadius.std),
                    ),
                    child: Icon(
                      Icons.swap_vert_rounded,
                      color: AppColors.primary,
                    ),
                  ),
                  title: Text(
                    t.recipe.viewModes.reorder,
                    style: AppTextStyles.bodyLg.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.onSurface,
                    ),
                  ),
                  subtitle: Text(
                    t.recipe.viewModes.reorderHint,
                    style: AppTextStyles.labelMd.copyWith(
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    ),
  );
}

class _ModeRow extends StatelessWidget {
  final RecipeViewMode mode;
  final bool selected;
  final VoidCallback onTap;

  const _ModeRow({
    required this.mode,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      selected: selected,
      contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      selectedTileColor: AppColors.primaryFixed,
      leading: Container(
        width: 44,
        height: 44,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? AppColors.primary : AppColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(AppRadius.std),
        ),
        child: Icon(
          mode.icon,
          color: selected ? AppColors.onPrimary : AppColors.primary,
        ),
      ),
      title: Text(
        mode.label,
        style: AppTextStyles.bodyLg.copyWith(
          fontWeight: FontWeight.w700,
          color: AppColors.onSurface,
        ),
      ),
      subtitle: Text(
        mode.hint,
        style: AppTextStyles.labelMd.copyWith(
          color: AppColors.onSurfaceVariant,
        ),
      ),
      trailing: selected
          ? Icon(Icons.check_rounded, color: AppColors.primary)
          : null,
    );
  }
}

/// The recipes as a list to drag into order (see [showDragOrderSheet]).
Future<void> showRecipeReorderSheet(
  BuildContext context, {
  required List<RecipeEntity> recipes,
  required ValueChanged<List<RecipeEntity>> onChanged,
  required VoidCallback onReset,
}) {
  return showDragOrderSheet<RecipeEntity>(
    context,
    items: recipes,
    idOf: (r) => r.id,
    titleOf: (r) => r.title,
    thumbnailOf: (r) => ClayImage(
      fileName: r.imageFileName,
      remotePath: r.imageStoragePath,
      radius: AppRadius.std,
      fallbackIconSize: 20,
    ),
    onChanged: onChanged,
    onReset: onReset,
  );
}
