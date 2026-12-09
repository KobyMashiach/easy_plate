import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';

import '../../../../core/navigation/main_tabs.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_enums.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/utils/i18n/strings.g.dart';
import '../../../../core/widgets/account_avatar_button.dart';
import '../../../../core/widgets/notification_bell_button.dart';
import '../../../../core/utils/routing/routing.dart';
import '../../../../core/widgets/clay/clay.dart';
import '../../../../core/widgets/dietary_chip_selector.dart';
import '../../../../core/widgets/error_retry_view.dart';
import '../../domain/entities/recipe_entity.dart';
import '../bloc/my_recipes_bloc.dart';
import '../recipe_actions.dart';
import '../widgets/cooked_rows.dart';
import '../widgets/recipe_card.dart';
import '../widgets/recipe_quick_menu.dart';
import '../widgets/recipe_view_variants.dart';
import '../recipe_view_mode.dart';
import '../../data/datasources/recipes_ui_store.dart';
import 'recipe_details_page.dart';
import '../../../../core/widgets/app_dialog.dart';
import '../../../../core/walkthrough/walkthrough.dart';
import '../../../../core/walkthrough/app_walkthroughs.dart';
import '../../../../core/features/feature_gate.dart';

class MyRecipesPage extends StatelessWidget {
  const MyRecipesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MyRecipesBloc.fromContext(context),
      child: Builder(
        builder: (context) => ClayScaffold(
          appBar: ClayTopAppBar(
            title: t.appName,
            leading: const AccountAvatarButton(),
            actions: const [NotificationBellButton()],
          ),
          body: BlocConsumer<MyRecipesBloc, MyRecipesState>(
            // A failed delete arrives as a notice on the list that stays.
            listenWhen: (previous, current) =>
                current is MyRecipesLoaded && current.notice != null,
            listener: (context, state) {
              if (state case MyRecipesLoaded(notice: final notice?)) {
                AppDialog.error(message: notice).show(context);
              }
            },
            builder: (context, state) {
              return switch (state) {
                MyRecipesLoading() => const Center(
                  child: CircularProgressIndicator(),
                ),
                MyRecipesLoaded(
                  recipes: final recipes,
                  dietaryFilters: final filters,
                  query: final query,
                ) =>
                  _RecipesBody(
                    recipes: recipes,
                    filters: filters,
                    narrowed: query.isNotEmpty || filters.isNotEmpty,
                  ),
                MyRecipesError(error: final error) => ErrorRetryView(
                  error: error,
                  onRetry: () => context.read<MyRecipesBloc>().add(
                    const MyRecipesEvent.init(),
                  ),
                ),
              };
            },
          ),
        ),
      ),
    );
  }
}

class _RecipesBody extends StatefulWidget {
  final List<RecipeEntity> recipes;
  final List<DietaryPreference> filters;

  /// A search or a topic chip is on: [recipes] is then only part of the
  /// collection, and the cooked rows above it would mislead.
  final bool narrowed;

  const _RecipesBody({
    required this.recipes,
    required this.filters,
    this.narrowed = false,
  });

  @override
  State<_RecipesBody> createState() => _RecipesBodyState();
}

class _RecipesBodyState extends State<_RecipesBody> {
  /// Recipes the user wrote versus ones saved from the community. A saved copy
  /// is fully theirs — editing it changes only the local copy, never the
  /// published original.
  bool _savedTab = false;

  /// "Recently cooked" stays folded until the list is pulled past its top
  /// (Koby, 2026-11-24), and folds again when the page is left — another
  /// tab, or a screen opened over it.
  bool _cookedOpen = false;

  /// The layout the cook picked (beside the search); two to a row until
  /// they pick, and always when the console hides the picker.
  RecipeViewMode _viewMode = RecipeViewMode.fallback;

  RecipeViewMode get _effectiveMode => FeaturesFlags.recipeViewModes.isEnabled
      ? _viewMode
      : RecipeViewMode.fallback;

  @override
  void initState() {
    super.initState();
    MainTabs.index.addListener(_onTab);
    RecipesUiStore.instance.viewMode().then((name) {
      if (mounted) setState(() => _viewMode = RecipeViewMode.parse(name));
    });
    RecipesUiStore.instance.recipeOrder().then((order) {
      if (mounted) setState(() => _order = order);
    });
  }

  /// The order the cook dragged the recipes into; empty until they do.
  List<String> _order = const [];

  /// [recipes] as the cook ordered them, when the console allows it.
  List<RecipeEntity> _ordered(List<RecipeEntity> recipes) =>
      FeaturesFlags.recipeReorder.isEnabled
      ? inCustomOrder(recipes, _order)
      : recipes;

  /// The drag sheet over what the page shows now (this tab, this search);
  /// each drop is kept at once, the rest of the order keeps its place.
  Future<void> _reorder(List<RecipeEntity> shown) async {
    await showRecipeReorderSheet(
      context,
      recipes: shown,
      onChanged: (reordered) {
        final next = orderWithMoved(_ordered(widget.recipes), reordered);
        setState(() => _order = next);
        RecipesUiStore.instance.setRecipeOrder(next);
      },
      onReset: () {
        setState(() => _order = const []);
        RecipesUiStore.instance.setRecipeOrder(const []);
      },
    );
  }

  Future<void> _pickViewMode(List<RecipeEntity> shown) async {
    final picked = await showRecipeViewModeSheet(
      context,
      current: _viewMode,
      onReorder: FeaturesFlags.recipeReorder.isEnabled && shown.length > 1
          ? () => _reorder(shown)
          : null,
    );
    if (picked == null || !mounted || picked == _viewMode) return;
    setState(() => _viewMode = picked);
    await RecipesUiStore.instance.setViewMode(picked.name);
  }

  @override
  void dispose() {
    MainTabs.index.removeListener(_onTab);
    super.dispose();
  }

  void _onTab() {
    if (MainTabs.index.value != MainTabs.recipes) _foldCooked();
  }

  void _foldCooked() {
    if (_cookedOpen && mounted) setState(() => _cookedOpen = false);
  }

  /// The list is held past its top and has not been let go yet.
  bool _pullArmed = false;

  /// How far past the top the finger has pulled (Android reports it as
  /// overscroll; iOS as a negative offset).
  double _pulled = 0;

  /// How far to pull before letting go opens the rows.
  static const _pullToArm = 48.0;

  /// Pull-to-reveal (Koby, 2026-12-10): pulling down past the top only
  /// catches — the hint says "let go to show" — and letting go opens the
  /// rows, which then unfold slowly. Reversing the drag before letting go
  /// cancels it.
  bool _onScroll(ScrollNotification n) {
    if (_cookedOpen || n.depth != 0) return false;
    final metrics = n.metrics;
    switch (n) {
      case OverscrollNotification(:final overscroll, :final dragDetails)
          when dragDetails != null && overscroll < 0:
        _pulled += -overscroll;
      case ScrollUpdateNotification(:final dragDetails)
          when dragDetails != null:
        if (metrics.pixels < metrics.minScrollExtent) {
          _pulled = metrics.minScrollExtent - metrics.pixels;
        } else if (metrics.pixels > metrics.minScrollExtent) {
          // Dragged back into the list: the pull is off.
          _pulled = 0;
        } else {
          // At the top exactly (Android, between overscrolls): the
          // reported delta is the pull coming back or going on.
          final delta = dragDetails.delta.dy;
          if (delta < 0) _pulled = (_pulled + delta).clamp(0, double.infinity);
        }
      default:
        break;
    }
    final released =
        n is ScrollEndNotification ||
        (n is UserScrollNotification && n.direction == ScrollDirection.idle) ||
        (n is ScrollUpdateNotification && n.dragDetails == null);
    if (released) {
      final open = _pullArmed;
      _pulled = 0;
      if (open || _pullArmed) {
        setState(() {
          _pullArmed = false;
          _cookedOpen = open;
        });
      }
      return false;
    }
    final armed = _pulled >= _pullToArm && metrics.extentBefore == 0;
    if (armed != _pullArmed) {
      if (armed) HapticFeedback.selectionClick();
      setState(() => _pullArmed = armed);
    }
    return false;
  }

  Future<void> _confirmRemove(
    BuildContext context,
    MyRecipesBloc bloc,
    RecipeEntity recipe,
  ) async {
    final confirmed = await AppDialog.warning(
      title: t.community.removeSaved,
      message: t.community.removeSavedConfirm,
      icon: Icons.bookmark_remove_rounded,
      confirmLabel: t.common.delete,
      cancelLabel: t.common.cancel,
      destructive: true,
    ).show(context);
    if (!(confirmed ?? false) || !context.mounted) return;
    await AppDialog.busyEvent(
      context,
      bloc,
      MyRecipesEvent.deleteRecipe(recipe.id),
    );
  }

  /// The confirm for deleting a recipe this account wrote or was let into,
  /// worded as the details page words it; the undo flag skips it.
  Future<void> _confirmDelete(
    BuildContext context,
    MyRecipesBloc bloc,
    RecipeEntity recipe,
  ) async {
    final confirmed = await AppDialog.warning(
      title: t.recipe.delete,
      message: recipe.isShared
          ? t.recipe.deleteSharedConfirm
          : t.recipe.deleteConfirm,
      icon: Icons.delete_outline_rounded,
      confirmLabel: t.common.delete,
      cancelLabel: t.common.cancel,
      destructive: true,
    ).show(context);
    if (!(confirmed ?? false) || !context.mounted) return;
    await AppDialog.busyEvent(
      context,
      bloc,
      MyRecipesEvent.deleteRecipe(recipe.id),
    );
  }

  /// A delete from the list: at once with an undo when the console says so,
  /// otherwise behind the confirm that fits the recipe.
  void _delete(BuildContext context, MyRecipesBloc bloc, RecipeEntity recipe) {
    if (FeaturesFlags.undoInsteadOfConfirm.isEnabled) {
      deleteRecipeWithUndo(context, recipe);
    } else if (recipe.isSavedFromCommunity) {
      _confirmRemove(context, bloc, recipe);
    } else {
      _confirmDelete(context, bloc, recipe);
    }
  }

  /// One card, with the same taps in the grid and in the cooked rows.
  Widget _card(
    BuildContext context,
    MyRecipesBloc bloc,
    RecipeEntity recipe, {
    double? imageHeight,
  }) {
    final taps = _taps(context, bloc, recipe);
    return RecipeCard(
      recipe: recipe,
      imageHeight: imageHeight ?? 136,
      onTap: taps.onTap,
      onRemove: taps.onRemove,
      onLongPress: taps.onLongPress,
      onShare:
          !FeaturesFlags.recipeQuickMenu.isEnabled && canShareRecipe(recipe)
          ? () => shareRecipe(context, recipe)
          : null,
    );
  }

  /// What a tap, a long press and the remove button do, whatever the
  /// layout draws the recipe as.
  RecipeTaps _taps(
    BuildContext context,
    MyRecipesBloc bloc,
    RecipeEntity recipe,
  ) {
    final quickMenu = FeaturesFlags.recipeQuickMenu.isEnabled;
    return RecipeTaps(
      // No reload on return: the list is driven by the box, so an
      // edit made on the details page arrives on its own.
      onTap: () async {
        await context.pushNamed(
          Routing.recipeDetails,
          extra: RecipeDetailsArgs(recipe: recipe),
        );
        _foldCooked();
      },
      onRemove: recipe.isSavedFromCommunity
          ? () => FeaturesFlags.undoInsteadOfConfirm.isEnabled
                ? deleteRecipeWithUndo(context, recipe)
                : _confirmRemove(context, bloc, recipe)
          : null,
      // The quick menu, when the console has it on; it carries the share
      // among its rows.
      onLongPress: quickMenu
          ? () => showRecipeQuickMenu(
              context,
              recipe,
              onDelete: FeaturesFlags.deleteRecipe.isVisible
                  ? () => _delete(context, bloc, recipe)
                  : null,
            )
          // Long-press to share otherwise. Only for recipes this account
          // wrote — a member of someone else's recipe cannot invite
          // others, and a saved copy is not this account's to pass on.
          : canShareRecipe(recipe)
          ? () => shareRecipe(context, recipe)
          : null,
    );
  }

  /// The recipes, laid out as [mode] says. Each is a sliver of its own so
  /// a long collection stays virtualised whatever the layout.
  Widget _recipesSliver(
    BuildContext context,
    MyRecipesBloc bloc,
    List<RecipeEntity> recipes,
    RecipeViewMode mode,
  ) {
    const gap = AppSpacing.sm;
    switch (mode) {
      case RecipeViewMode.mosaic:
        // Threes: two short cards stacked beside one tall card as high as
        // both. The tall one starts at the far side (left in Hebrew) and
        // changes sides every row.
        const tall = RecipeCard.height * 2 + gap;
        final rows = <List<RecipeEntity>>[
          for (var i = 0; i < recipes.length; i += 3)
            recipes.sublist(i, (i + 3).clamp(0, recipes.length)),
        ];
        return SliverList.separated(
          itemCount: rows.length,
          separatorBuilder: (_, _) => const SizedBox(height: gap),
          itemBuilder: (context, index) {
            final row = rows[index];
            final shorts = row.skip(1).toList();
            // A last row of one is a plain card, not a tall one alone.
            final tallCard = _card(
              context,
              bloc,
              row.first,
              imageHeight: shorts.isEmpty
                  ? null
                  : tall - RecipeCard.height + 136,
            );
            final column = Column(
              children: [
                for (var i = 0; i < shorts.length; i++) ...[
                  if (i > 0) const SizedBox(height: gap),
                  _card(context, bloc, shorts[i]),
                ],
              ],
            );
            final tallFirst = index.isOdd;
            return SizedBox(
              height: shorts.isEmpty ? RecipeCard.height : tall,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: tallFirst ? tallCard : column),
                  const SizedBox(width: gap),
                  Expanded(child: tallFirst ? column : tallCard),
                ],
              ),
            );
          },
        );
      case RecipeViewMode.two:
        // Two photo cards to a row, like a cookbook's picture index.
        return SliverGrid.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: gap,
            crossAxisSpacing: gap,
            mainAxisExtent: RecipeCard.height,
          ),
          itemCount: recipes.length,
          itemBuilder: (context, index) => _card(context, bloc, recipes[index]),
        );
      case RecipeViewMode.one:
        const image = 220.0;
        return SliverList.separated(
          itemCount: recipes.length,
          separatorBuilder: (_, _) => const SizedBox(height: gap),
          itemBuilder: (context, index) =>
              _card(context, bloc, recipes[index], imageHeight: image),
        );
      case RecipeViewMode.four:
        return SliverLayoutBuilder(
          builder: (context, constraints) {
            final tile = (constraints.crossAxisExtent - 3 * gap) / 4;
            return SliverGrid.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                mainAxisSpacing: gap,
                crossAxisSpacing: gap,
                mainAxisExtent: tile + RecipeTile.textHeight,
              ),
              itemCount: recipes.length,
              itemBuilder: (context, index) => RecipeTile(
                recipe: recipes[index],
                taps: _taps(context, bloc, recipes[index]),
              ),
            );
          },
        );
      case RecipeViewMode.list:
        return SliverList.separated(
          itemCount: recipes.length,
          separatorBuilder: (_, _) => const SizedBox(height: gap),
          itemBuilder: (context, index) => RecipeListRow(
            recipe: recipes[index],
            taps: _taps(context, bloc, recipes[index]),
          ),
        );
      case RecipeViewMode.compact:
        return SliverList.builder(
          itemCount: recipes.length,
          itemBuilder: (context, index) => RecipeCompactRow(
            recipe: recipes[index],
            taps: _taps(context, bloc, recipes[index]),
          ),
        );
      case RecipeViewMode.magazine:
        // Rows in threes of recipes: a large card, then two side by side.
        final rows = <List<RecipeEntity>>[];
        for (var i = 0; i < recipes.length;) {
          final size = rows.length.isEven ? 1 : 2;
          rows.add(recipes.sublist(i, (i + size).clamp(0, recipes.length)));
          i += size;
        }
        return SliverList.separated(
          itemCount: rows.length,
          separatorBuilder: (_, _) => const SizedBox(height: gap),
          itemBuilder: (context, index) {
            final row = rows[index];
            if (index.isEven) {
              return _card(context, bloc, row.single, imageHeight: 200);
            }
            return Row(
              children: [
                for (var i = 0; i < 2; i++) ...[
                  if (i > 0) const SizedBox(width: gap),
                  Expanded(
                    child: i < row.length
                        ? _card(context, bloc, row[i])
                        : const SizedBox.shrink(),
                  ),
                ],
              ],
            );
          },
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<MyRecipesBloc>();
    final filters = widget.filters;
    final recipes = _ordered(
      widget.recipes.where((r) => r.isSavedFromCommunity == _savedTab).toList(),
    );

    // The title floats away as the list scrolls and returns on the first
    // scroll back up; the add button stays in its corner throughout.
    return NotificationListener<ScrollNotification>(
      onNotification: _onScroll,
      child: ClayFloatingHeaderView(
        // Lets a short list be pulled past its top too, to open the cooked rows.
        physics: const AlwaysScrollableScrollPhysics(),
        title: t.books.myRecipes,
        subtitle: t.books.recipesSubtitle,
        // A plus, not the AI sparkle: people did not read the sparkle as
        // "add a recipe".
        trailing: WalkthroughTarget(
          id: WalkthroughIds.recipesAdd,
          child: ClayIconButton(
            icon: Icons.add_rounded,
            filled: true,
            size: 48,
            tooltip: t.ingestion.title,
            onTap: () async {
              await context.pushNamed(Routing.ingestion);
              if (context.mounted) bloc.add(const MyRecipesEvent.init());
            },
          ),
        ),
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.marginMobile,
            ),
            sliver: SliverList.list(
              children: [
                // Premium-only for a free account: still pulled open, onto
                // a card that says so.
                if (!widget.narrowed &&
                    (FeaturesFlags.recentCooked.isEnabled ||
                        FeaturesFlags.recentCooked.isLocked))
                  CookedRows(
                    locked: FeaturesFlags.recentCooked.isLocked,
                    armed: _pullArmed,
                    recipes: widget.recipes,
                    cardBuilder: (recipe) => _card(context, bloc, recipe),
                    collapsed: !_cookedOpen,
                    onReveal: () => setState(() => _cookedOpen = true),
                    onOpen: (recipe) async {
                      await context.pushNamed(
                        Routing.recipeDetails,
                        extra: RecipeDetailsArgs(recipe: recipe),
                      );
                      _foldCooked();
                    },
                  ),
                // The switch between what was written and what was saved is the
                // page's main division, so it stands on its own right under the
                // title; the search and the topic chips, which only narrow the list,
                // sit together in one card below it.
                WalkthroughTarget(
                  id: WalkthroughIds.recipesSegments,
                  child: ClaySegmentedControl(
                    segments: [
                      ClaySegment(
                        label: t.recipe.mine,
                        icon: Icons.edit_note_rounded,
                      ),
                      ClaySegment(
                        label: t.recipe.saved,
                        icon: Icons.bookmark_rounded,
                      ),
                    ],
                    selectedIndex: _savedTab ? 1 : 0,
                    onSelected: (index) =>
                        setState(() => _savedTab = index == 1),
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                WalkthroughTarget(
                  id: WalkthroughIds.recipesFilters,
                  child: ClayCard(
                    radius: AppRadius.md,
                    padding: const EdgeInsets.all(AppSpacing.gutter),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Recessed search pill, per the Stitch library screen.
                        ClayInset(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.gutter,
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.search_rounded,
                                color: AppColors.outline,
                              ),
                              const SizedBox(width: AppSpacing.sm),
                              Expanded(
                                child: TextField(
                                  style: AppTextStyles.bodyMd,
                                  decoration: InputDecoration(
                                    hintText: t.common.search,
                                    filled: false,
                                    border: InputBorder.none,
                                    enabledBorder: InputBorder.none,
                                    focusedBorder: InputBorder.none,
                                    contentPadding: const EdgeInsets.symmetric(
                                      vertical: AppSpacing.gutter,
                                    ),
                                  ),
                                  onChanged: (value) =>
                                      bloc.add(.search(value)),
                                ),
                              ),
                              // The layout picker, showing the current one.
                              if (FeaturesFlags.recipeViewModes.isEnabled)
                                IconButton(
                                  tooltip: t.recipe.viewModes.title,
                                  onPressed: () => _pickViewMode(recipes),
                                  icon: Icon(
                                    _viewMode.icon,
                                    color: AppColors.primary,
                                  ),
                                ),
                            ],
                          ),
                        ),
                        const SizedBox(height: AppSpacing.gutter),
                        Text(
                          t.editor.topics,
                          style: AppTextStyles.labelSm.copyWith(
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.base),
                        DietaryChipSelector(
                          selected: filters,
                          onToggle: (pref) {
                            final updated = [...filters];
                            updated.contains(pref)
                                ? updated.remove(pref)
                                : updated.add(pref);
                            bloc.add(.filterByDietary(updated));
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
              ],
            ),
          ),
          // The grid is a sliver of its own, not a shrink-wrapped GridView
          // inside the list above: shrink-wrap lays out and decodes every
          // card at once, so nothing was virtualised and a long collection
          // paid for all its photos before the first frame.
          if (recipes.isEmpty)
            SliverPadding(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.marginMobile,
                AppSpacing.lg,
                AppSpacing.marginMobile,
                ClayNavDock.bottomPadding(context),
              ),
              sliver: SliverToBoxAdapter(
                child: ClayEmptyState(
                  icon: _savedTab
                      ? Icons.bookmark_border_rounded
                      : Icons.restaurant_menu_rounded,
                  message: _savedTab ? t.recipe.noneSaved : t.recipe.noneMine,
                  action: _savedTab
                      ? null
                      : ClayButton(
                          label: t.ingestion.title,
                          icon: Icons.add_rounded,
                          onPressed: () => context.pushNamed(Routing.ingestion),
                        ),
                ),
              ),
            )
          else
            SliverPadding(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.marginMobile,
                0,
                AppSpacing.marginMobile,
                ClayNavDock.bottomPadding(context),
              ),
              sliver: _recipesSliver(context, bloc, recipes, _effectiveMode),
            ),
        ],
      ),
    );
  }
}
