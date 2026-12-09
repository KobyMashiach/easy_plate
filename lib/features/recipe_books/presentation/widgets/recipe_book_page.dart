import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/features/feature_gate.dart';
import '../../../../core/utils/duration_label.dart';
import '../../../../core/utils/i18n/strings.g.dart';
import '../../../../core/widgets/clay/clay.dart';
import '../../../../core/widgets/dietary_chip_selector.dart';
import '../../../../core/widgets/measurement_unit_label.dart';
import '../../../my_recipes/domain/entities/recipe_entity.dart';
import '../../../my_recipes/domain/entities/recipe_ingredient_entity.dart';
import '../../../my_recipes/presentation/widgets/ingredient_section_heading.dart';
import 'book_page_surface.dart';

/// One recipe rendered as a printed book page.
class RecipeBookPage extends StatelessWidget {
  final RecipeEntity recipe;
  final int pageNumber;

  /// Into cook mode for this recipe, straight from the book. Null (the
  /// demo and tutorial books) draws no button.
  final VoidCallback? onCook;

  const RecipeBookPage({
    super.key,
    required this.recipe,
    required this.pageNumber,
    this.onCook,
  });

  @override
  Widget build(BuildContext context) {
    return BookPageSurface(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (recipe.imageFileName != null) ...[
                    SizedBox(
                      width: double.infinity,
                      height: 160,
                      child: ClayImage(
                        fileName: recipe.imageFileName,
                        remotePath: recipe.imageStoragePath,
                        radius: AppRadius.md,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.gutter),
                  ],
                  Text(recipe.title, style: AppTextStyles.headlineLgMobile),
                  const SizedBox(height: AppSpacing.sm),
                  // Topics sit above the times, right under the title, so what kind
                  // of dish it is reads before how long it takes.
                  if (recipe.dietaryTags.isNotEmpty) ...[
                    Wrap(
                      spacing: AppSpacing.base,
                      runSpacing: AppSpacing.base,
                      children: [
                        for (final tag in recipe.dietaryTags)
                          if (dietaryColors(tag) case (
                            final background,
                            final foreground,
                          ))
                            ClayTag(
                              label: dietaryLabel(tag),
                              icon: dietaryIcon(tag),
                              background: background,
                              foreground: foreground,
                            ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.sm),
                  ],
                  Wrap(
                    spacing: AppSpacing.base,
                    runSpacing: AppSpacing.base,
                    children: [
                      ClayTag(
                        label:
                            '${t.recipe.prepTime} · ${optionalDurationLabel(recipe.prepTimeMinutes)}',
                        icon: Icons.timer_rounded,
                      ),
                      ClayTag(
                        label:
                            '${t.recipe.cookTime} · ${optionalDurationLabel(recipe.cookTimeMinutes)}',
                        icon: Icons.local_fire_department_rounded,
                        background: AppColors.secondaryContainer,
                        foreground: AppColors.onSecondaryContainer,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  // Cooking from the book without a detour through the
                  // recipe screen. Both gates: the cook mode one draws its
                  // Premium lock, the book one can hide only this door.
                  if (onCook != null && recipe.steps.isNotEmpty)
                    FeatureGate(
                      feature: FeaturesFlags.cookMode,
                      child: FeatureGate(
                        feature: FeaturesFlags.bookCookMode,
                        gapAfter: AppSpacing.md,
                        child: ClayButton(
                          label: t.cookMode.start,
                          icon: Icons.local_fire_department_rounded,
                          expanded: true,
                          onPressed: onCook,
                        ),
                      ),
                    ),
                  BookPageHeading(title: t.recipe.ingredients),
                  const SizedBox(height: AppSpacing.base),
                  for (final (index, ingredient)
                      in recipe.ingredients.indexed) ...[
                    ?IngredientSectionHeading.at(recipe.ingredients, index),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: AppSpacing.xs,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 7),
                            child: Icon(
                              Icons.circle,
                              size: 6,
                              color: AppColors.primary,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Expanded(
                            child: Text(
                              _ingredientLine(ingredient),
                              style: AppTextStyles.bodyMd,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  const SizedBox(height: AppSpacing.md),
                  BookPageHeading(title: t.recipe.instructions),
                  const SizedBox(height: AppSpacing.base),
                  ...recipe.steps.asMap().entries.map(
                    (entry) => Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: AppSpacing.base,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 26,
                            height: 26,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: AppColors.primaryFixed,
                              shape: BoxShape.circle,
                            ),
                            child: Text(
                              '${entry.key + 1}',
                              style: AppTextStyles.labelSm.copyWith(
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Expanded(
                            child: Text(
                              entry.value,
                              style: AppTextStyles.bodyMd,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Center(
            child: Text(
              '$pageNumber',
              style: AppTextStyles.labelSm.copyWith(color: AppColors.outline),
            ),
          ),
        ],
      ),
    );
  }
}

/// A section heading on a book page: primary text over a double rule.
class BookPageHeading extends StatelessWidget {
  final String title;

  const BookPageHeading({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(bottom: AppSpacing.base),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AppColors.primaryFixed, width: 2),
        ),
      ),
      child: Text(
        title,
        style: AppTextStyles.headlineMd.copyWith(color: AppColors.primary),
      ),
    );
  }
}

String _ingredientLine(RecipeIngredientEntity ingredient) => [
  ingredient.isAmountMissing
      ? kMissingInfoPlaceholder
      : ingredient.displayAmount,
  measurementUnitLabel(ingredient.unit),
  ingredient.name,
].where((s) => s.isNotEmpty).join(' ');
