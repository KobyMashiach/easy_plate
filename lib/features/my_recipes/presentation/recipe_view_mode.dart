import 'package:flutter/material.dart';

import '../../../core/utils/i18n/strings.g.dart';

/// How My Recipes lays its recipes out (flag `recipeViewModes`). The cook
/// picks one from the button beside the search; it is kept per account on
/// this device. [two] — two photo cards to a row — is the default.
enum RecipeViewMode {
  /// One large photo card to a row: the photo leads.
  one,

  /// Two photo cards to a row, like a cookbook's picture index.
  two,

  /// Four small photo tiles to a row: many recipes at a glance.
  four,

  /// A list: thumbnail, name, time and calories on one line each.
  list,

  /// Text only, dense: for a long collection searched by name.
  compact,

  /// A large card, then two side by side, and again: a magazine spread.
  magazine,

  /// Two short cards stacked beside one tall card as high as both, the
  /// tall one changing sides every row.
  mosaic
  ;

  static const fallback = RecipeViewMode.two;

  static RecipeViewMode parse(String? name) => RecipeViewMode.values.firstWhere(
    (m) => m.name == name,
    orElse: () => fallback,
  );

  IconData get icon => switch (this) {
    one => Icons.crop_landscape_rounded,
    two => Icons.grid_view_rounded,
    four => Icons.apps_rounded,
    list => Icons.view_list_rounded,
    compact => Icons.reorder_rounded,
    magazine => Icons.dashboard_rounded,
    mosaic => Icons.view_quilt_rounded,
  };

  String get label => switch (this) {
    one => t.recipe.viewModes.one,
    two => t.recipe.viewModes.two,
    four => t.recipe.viewModes.four,
    list => t.recipe.viewModes.list,
    compact => t.recipe.viewModes.compact,
    magazine => t.recipe.viewModes.magazine,
    mosaic => t.recipe.viewModes.mosaic,
  };

  String get hint => switch (this) {
    one => t.recipe.viewModes.oneHint,
    two => t.recipe.viewModes.twoHint,
    four => t.recipe.viewModes.fourHint,
    list => t.recipe.viewModes.listHint,
    compact => t.recipe.viewModes.compactHint,
    magazine => t.recipe.viewModes.magazineHint,
    mosaic => t.recipe.viewModes.mosaicHint,
  };
}
