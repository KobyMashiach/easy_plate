import 'dart:convert';

import 'package:clock/clock.dart';
import 'package:flutter/foundation.dart';

import '../../../../core/hive/user_scope.dart';
import '../../domain/entities/recipe_entity.dart';

/// How often, and how lately, one recipe was cooked on this device.
@immutable
class CookRecord {
  final String recipeId;
  final int count;
  final DateTime lastAt;

  const CookRecord(this.recipeId, {required this.count, required this.lastAt});

  Map<String, Object> toJson() => {
    'count': count,
    'lastAt': lastAt.millisecondsSinceEpoch,
  };

  static CookRecord? fromJson(String recipeId, Object? json) {
    if (json is! Map) return null;
    final count = json['count'];
    final lastAt = json['lastAt'];
    if (count is! int || count < 1 || lastAt is! int) return null;
    return CookRecord(
      recipeId,
      count: count,
      lastAt: DateTime.fromMillisecondsSinceEpoch(lastAt),
    );
  }
}

/// The recipes for the "recently cooked" row: newest cook first, only those
/// still in [recipes] (a deleted recipe's record is ignored, not shown).
List<RecipeEntity> recentlyCooked(
  Map<String, CookRecord> history,
  List<RecipeEntity> recipes, {
  int limit = 10,
}) {
  final byId = {for (final r in recipes) r.id: r};
  final records =
      history.values.where((h) => byId.containsKey(h.recipeId)).toList()
        ..sort((a, b) => b.lastAt.compareTo(a.lastAt));
  return [for (final h in records.take(limit)) byId[h.recipeId]!];
}

/// Every cooked recipe still in [recipes], with its record: most cooked
/// first, the more recent breaking a tie. What the full ranked list shows.
List<(RecipeEntity, CookRecord)> cookRanking(
  Map<String, CookRecord> history,
  List<RecipeEntity> recipes,
) {
  final byId = {for (final r in recipes) r.id: r};
  final records =
      history.values.where((h) => byId.containsKey(h.recipeId)).toList()
        ..sort((a, b) {
          final byCount = b.count.compareTo(a.count);
          return byCount != 0 ? byCount : b.lastAt.compareTo(a.lastAt);
        });
  return [for (final h in records) (byId[h.recipeId]!, h)];
}

/// The recipes for the "most cooked" row: those cooked at least [minCount]
/// times, most first, up to [limit]. Fewer than [minShown] of those and
/// the row fills up to [minShown] with the next in the ranking — the most
/// recent of the once-cooked — so it never shows only one or two while
/// more was cooked. Less cooked than that and it shows what there is.
List<(RecipeEntity, CookRecord)> mostCooked(
  Map<String, CookRecord> history,
  List<RecipeEntity> recipes, {
  int limit = 10,
  int minCount = 2,
  int minShown = 3,
}) {
  final ranked = cookRanking(history, recipes);
  final favourites = ranked.where((e) => e.$2.count >= minCount).length;
  final shown = favourites.clamp(minShown, limit);
  return ranked.take(shown).toList();
}

/// [history] with one more cook of [recipeId] at [at], trimmed to the
/// [keep] most recent records so the box cannot grow without bound.
Map<String, CookRecord> withCook(
  Map<String, CookRecord> history,
  String recipeId,
  DateTime at, {
  int keep = 200,
}) {
  final previous = history[recipeId];
  final next = {
    ...history,
    recipeId: CookRecord(
      recipeId,
      count: (previous?.count ?? 0) + 1,
      lastAt: at,
    ),
  };
  if (next.length <= keep) return next;
  final newest = next.values.toList()
    ..sort((a, b) => b.lastAt.compareTo(a.lastAt));
  return {for (final r in newest.take(keep)) r.recipeId: r};
}

/// Small per-account memories of the recipe screens: which recipes were
/// cooked and when (the recently / most cooked rows), and the book a recipe
/// was last added to (offered first next time).
///
/// On this device only, per account through [UserScope] (wiped on sign-out
/// with every other scoped box); never synced, never sent anywhere. Stored
/// as JSON strings so no generated adapter is needed.
class RecipesUiStore {
  static final RecipesUiStore instance = RecipesUiStore._();
  RecipesUiStore._();

  static const boxName = 'recipesUiBox';
  static const _cooksKey = 'cookHistory';
  static const _lastBookKey = 'lastBookId';
  static const _viewModeKey = 'recipesViewMode';
  static const _orderKey = 'recipesOrder';
  static const _bookOrderKey = 'booksOrder';

  /// Moves on after every write, so a row on screen can read again.
  final ValueNotifier<int> revision = ValueNotifier(0);

  Future<Map<String, CookRecord>> cookHistory() async {
    try {
      final box = await UserScope().open<String>(boxName);
      final raw = box.get(_cooksKey);
      if (raw == null) return const {};
      final json = jsonDecode(raw);
      if (json is! Map) return const {};
      final records = <String, CookRecord>{};
      for (final entry in json.entries) {
        final record = CookRecord.fromJson('${entry.key}', entry.value);
        if (record != null) records[record.recipeId] = record;
      }
      return records;
    } catch (e) {
      debugPrint('Cook history read failed: $e');
      return const {};
    }
  }

  /// One more cook of [recipeId], now.
  Future<void> recordCook(String recipeId) async {
    try {
      final next = withCook(await cookHistory(), recipeId, clock.now());
      final box = await UserScope().open<String>(boxName);
      await box.put(
        _cooksKey,
        jsonEncode({for (final r in next.values) r.recipeId: r.toJson()}),
      );
      revision.value++;
    } catch (e) {
      debugPrint('Cook history write failed: $e');
    }
  }

  Future<String?> lastBookId() async {
    try {
      final box = await UserScope().open<String>(boxName);
      return box.get(_lastBookKey);
    } catch (e) {
      debugPrint('Last book read failed: $e');
      return null;
    }
  }

  Future<void> setLastBookId(String bookId) async {
    try {
      final box = await UserScope().open<String>(boxName);
      await box.put(_lastBookKey, bookId);
    } catch (e) {
      debugPrint('Last book write failed: $e');
    }
  }

  /// How My Recipes lays its recipes out: the name of a view mode, or null
  /// for the default. Kept per account on this device.
  Future<String?> viewMode() async {
    try {
      final box = await UserScope().open<String>(boxName);
      return box.get(_viewModeKey);
    } catch (e) {
      debugPrint('View mode read failed: $e');
      return null;
    }
  }

  Future<void> setViewMode(String mode) async {
    try {
      final box = await UserScope().open<String>(boxName);
      await box.put(_viewModeKey, mode);
    } catch (e) {
      debugPrint('View mode write failed: $e');
    }
  }

  /// The order the cook dragged My Recipes into: recipe ids, first to
  /// last. Empty until they reorder, or after a reset.
  Future<List<String>> recipeOrder() async {
    try {
      final box = await UserScope().open<String>(boxName);
      final raw = box.get(_orderKey);
      if (raw == null) return const [];
      final json = jsonDecode(raw);
      return json is List ? [for (final id in json) '$id'] : const [];
    } catch (e) {
      debugPrint('Recipe order read failed: $e');
      return const [];
    }
  }

  /// The order the shelf's books were dragged into; empty until then.
  Future<List<String>> bookOrder() => _readIds(_bookOrderKey);

  Future<void> setBookOrder(List<String> ids) => _writeIds(_bookOrderKey, ids);

  Future<List<String>> _readIds(String key) async {
    try {
      final box = await UserScope().open<String>(boxName);
      final raw = box.get(key);
      if (raw == null) return const [];
      final json = jsonDecode(raw);
      return json is List ? [for (final id in json) '$id'] : const [];
    } catch (e) {
      debugPrint('Order read failed ($key): $e');
      return const [];
    }
  }

  Future<void> _writeIds(String key, List<String> ids) async {
    try {
      final box = await UserScope().open<String>(boxName);
      ids.isEmpty ? await box.delete(key) : await box.put(key, jsonEncode(ids));
    } catch (e) {
      debugPrint('Order write failed ($key): $e');
    }
  }

  Future<void> setRecipeOrder(List<String> ids) async {
    try {
      final box = await UserScope().open<String>(boxName);
      ids.isEmpty
          ? await box.delete(_orderKey)
          : await box.put(_orderKey, jsonEncode(ids));
    } catch (e) {
      debugPrint('Recipe order write failed: $e');
    }
  }
}

/// [items] in a dragged [order] of ids. An item the order does not know
/// yet (added since) comes first, where it is found; ids of items gone are
/// simply skipped.
List<T> inDraggedOrder<T>(
  List<T> items,
  List<String> order,
  String Function(T) idOf,
) {
  if (order.isEmpty) return items;
  final rank = {for (final (i, id) in order.indexed) id: i};
  final fresh = [
    for (final item in items)
      if (!rank.containsKey(idOf(item))) item,
  ];
  final known = [
    for (final item in items)
      if (rank.containsKey(idOf(item))) item,
  ]..sort((a, b) => rank[idOf(a)]!.compareTo(rank[idOf(b)]!));
  return [...fresh, ...known];
}

/// The whole order after part of it was dragged: [all] as shown now, with
/// the places of [reordered]'s items refilled in their new order. A tab or
/// a search reorders only what it shows; the rest keeps its place.
List<String> draggedOrderWithMoved<T>(
  List<T> all,
  List<T> reordered,
  String Function(T) idOf,
) {
  final moved = {for (final item in reordered) idOf(item)};
  final next = reordered.iterator;
  return [
    for (final item in all)
      if (moved.contains(idOf(item)) && next.moveNext())
        idOf(next.current)
      else
        idOf(item),
  ];
}

/// My Recipes in the cook's dragged [order] (see [inDraggedOrder]).
List<RecipeEntity> inCustomOrder(
  List<RecipeEntity> recipes,
  List<String> order,
) => inDraggedOrder(recipes, order, (r) => r.id);

List<String> orderWithMoved(
  List<RecipeEntity> all,
  List<RecipeEntity> reordered,
) => draggedOrderWithMoved(all, reordered, (r) => r.id);
