import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/utils/duration_label.dart';
import '../../../../core/utils/i18n/strings.g.dart';
import '../../../../core/widgets/clay/clay.dart';
import '../../data/datasources/recipes_ui_store.dart';
import '../../domain/entities/recipe_entity.dart';

/// Medal colours for the top three: gold, silver, bronze. Fixed, not from
/// the palette — a medal reads by its metal in every theme.
const _medals = [Color(0xFFD4A017), Color(0xFF9EA3A8), Color(0xFFB87333)];

/// Everything this device cooked, ranked: the arrow beside "בישלתם הכי
/// הרבה" (flag `mostCookedList`). One row per recipe with its photo, name,
/// prep time and how many times it was cooked; the first three wear gold,
/// silver and bronze.
Future<void> showMostCookedSheet(
  BuildContext context, {
  required List<(RecipeEntity, CookRecord)> ranking,
  void Function(RecipeEntity recipe)? onOpen,
}) {
  return showModalBottomSheet<void>(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (sheetContext) => DraggableScrollableSheet(
      initialChildSize: 0.7,
      minChildSize: 0.4,
      maxChildSize: 0.92,
      expand: false,
      builder: (context, controller) => DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLowest,
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(AppRadius.lg),
          ),
        ),
        child: ListView(
          controller: controller,
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.marginMobile,
            AppSpacing.sm,
            AppSpacing.marginMobile,
            AppSpacing.xl,
          ),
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
            ClaySectionHeader(title: t.recipe.mostCooked, underline: true),
            const SizedBox(height: AppSpacing.sm),
            for (final (index, (recipe, record)) in ranking.indexed)
              _CookedTile(
                rank: index + 1,
                recipe: recipe,
                count: record.count,
                onTap: onOpen == null
                    ? null
                    : () {
                        Navigator.of(sheetContext).pop();
                        onOpen(recipe);
                      },
              ),
          ],
        ),
      ),
    ),
  );
}

class _CookedTile extends StatelessWidget {
  final int rank;
  final RecipeEntity recipe;
  final int count;
  final VoidCallback? onTap;

  const _CookedTile({
    required this.rank,
    required this.recipe,
    required this.count,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final medal = rank <= _medals.length ? _medals[rank - 1] : null;
    return ListTile(
      onTap: onTap,
      contentPadding: EdgeInsets.zero,
      minVerticalPadding: AppSpacing.sm,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      leading: SizedBox(
        width: 64,
        height: 64,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned.fill(
              child: ClayImage(
                fileName: recipe.imageFileName,
                remotePath: recipe.imageStoragePath,
                radius: AppRadius.std,
                fallbackIconSize: 28,
              ),
            ),
            // The rank on the photo's corner: a medal for the podium, a
            // plain number after it.
            PositionedDirectional(
              top: -6,
              start: -6,
              child: _RankBadge(rank: rank, medal: medal),
            ),
          ],
        ),
      ),
      title: Text(
        recipe.title,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: AppTextStyles.bodyLg.copyWith(fontWeight: FontWeight.w700),
      ),
      subtitle: Padding(
        padding: const EdgeInsets.only(top: AppSpacing.xs),
        child: Row(
          children: [
            Icon(
              Icons.timer_rounded,
              size: 16,
              color: AppColors.onSurfaceVariant,
            ),
            const SizedBox(width: AppSpacing.xs),
            Flexible(
              child: Text(
                '${t.recipe.prepShort} · '
                '${optionalDurationLabel(recipe.prepTimeMinutes)}',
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
      trailing: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.xs,
        ),
        decoration: ShapeDecoration(
          color: AppColors.primaryFixed,
          shape: const StadiumBorder(),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.local_fire_department_rounded,
              size: 16,
              color: AppColors.primary,
            ),
            const SizedBox(width: AppSpacing.xs),
            Text(
              '×$count',
              style: AppTextStyles.labelMd.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RankBadge extends StatelessWidget {
  final int rank;
  final Color? medal;

  const _RankBadge({required this.rank, required this.medal});

  @override
  Widget build(BuildContext context) {
    final medal = this.medal;
    return Semantics(
      label: '#$rank',
      child: Container(
        width: 28,
        height: 28,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: medal ?? AppColors.surfaceContainerHigh,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.surfaceContainerLowest, width: 2),
        ),
        child: medal != null
            ? const Icon(
                Icons.military_tech_rounded,
                size: 18,
                color: Colors.white,
              )
            : Text(
                '$rank',
                style: AppTextStyles.labelSm.copyWith(
                  color: AppColors.onSurface,
                  fontWeight: FontWeight.w700,
                ),
              ),
      ),
    );
  }
}
