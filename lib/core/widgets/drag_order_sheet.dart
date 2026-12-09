import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../constants/app_colors.dart';
import '../constants/app_spacing.dart';
import '../constants/app_text_styles.dart';
import '../utils/i18n/strings.g.dart';

/// Items as a list to drag into order — recipes in My Recipes, books on
/// the shelf: hold a row anywhere, or take its handle at once. Every drop
/// is reported through [onChanged] (the caller keeps it at once);
/// [onReset] goes back to the stored order.
Future<void> showDragOrderSheet<T>(
  BuildContext context, {
  required List<T> items,
  required String Function(T) idOf,
  required String Function(T) titleOf,
  required Widget Function(T) thumbnailOf,
  required ValueChanged<List<T>> onChanged,
  required VoidCallback onReset,
}) {
  return showModalBottomSheet<void>(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (_) => _DragOrderSheet<T>(
      items: items,
      idOf: idOf,
      titleOf: titleOf,
      thumbnailOf: thumbnailOf,
      onChanged: onChanged,
      onReset: onReset,
    ),
  );
}

class _DragOrderSheet<T> extends StatefulWidget {
  final List<T> items;
  final String Function(T) idOf;
  final String Function(T) titleOf;
  final Widget Function(T) thumbnailOf;
  final ValueChanged<List<T>> onChanged;
  final VoidCallback onReset;

  const _DragOrderSheet({
    required this.items,
    required this.idOf,
    required this.titleOf,
    required this.thumbnailOf,
    required this.onChanged,
    required this.onReset,
  });

  @override
  State<_DragOrderSheet<T>> createState() => _DragOrderSheetState<T>();
}

class _DragOrderSheetState<T> extends State<_DragOrderSheet<T>> {
  late final List<T> _items = [...widget.items];

  void _move(int from, int to) {
    // The list API counts the target before the item is taken out.
    if (to > from) to -= 1;
    if (to == from) return;
    setState(() => _items.insert(to, _items.removeAt(from)));
    HapticFeedback.selectionClick();
    widget.onChanged(List.unmodifiable(_items));
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.85,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      expand: false,
      builder: (context, controller) => DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLowest,
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(AppRadius.lg),
          ),
        ),
        child: Column(
          children: [
            const SizedBox(height: AppSpacing.sm),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.outlineVariant,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.marginMobile,
                AppSpacing.gutter,
                AppSpacing.marginMobile,
                AppSpacing.xs,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      t.recipe.viewModes.reorder,
                      style: AppTextStyles.headlineMd,
                    ),
                  ),
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text(t.recipe.viewModes.reorderDone),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.marginMobile,
              ),
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  t.recipe.viewModes.reorderHint,
                  style: AppTextStyles.labelMd.copyWith(
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Expanded(
              child: ReorderableListView.builder(
                scrollController: controller,
                buildDefaultDragHandles: false,
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.marginMobile,
                  0,
                  AppSpacing.marginMobile,
                  AppSpacing.sm,
                ),
                itemCount: _items.length,
                onReorder: _move,
                proxyDecorator: (child, index, animation) => Material(
                  color: Colors.transparent,
                  elevation: 6,
                  shadowColor: AppColors.primary.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  child: child,
                ),
                itemBuilder: (context, index) {
                  final item = _items[index];
                  return ReorderableDelayedDragStartListener(
                    key: ValueKey(widget.idOf(item)),
                    index: index,
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                      child: Container(
                        height: 64,
                        padding: const EdgeInsets.all(AppSpacing.xs),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceContainerLow,
                          borderRadius: BorderRadius.circular(AppRadius.md),
                        ),
                        child: Row(
                          children: [
                            AspectRatio(
                              aspectRatio: 1,
                              child: widget.thumbnailOf(item),
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            Expanded(
                              child: Text(
                                widget.titleOf(item),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: AppTextStyles.bodyMd.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            ReorderableDragStartListener(
                              index: index,
                              child: Padding(
                                padding: const EdgeInsets.all(AppSpacing.sm),
                                child: Icon(
                                  Icons.drag_indicator_rounded,
                                  color: AppColors.outline,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.marginMobile,
                  vertical: AppSpacing.sm,
                ),
                child: TextButton.icon(
                  onPressed: () {
                    Navigator.of(context).pop();
                    widget.onReset();
                  },
                  icon: const Icon(Icons.restart_alt_rounded),
                  label: Text(t.recipe.viewModes.reorderReset),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
