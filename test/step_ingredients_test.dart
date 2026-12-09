import 'package:easy_plate/features/my_recipes/domain/entities/recipe_ingredient_entity.dart';
import 'package:easy_plate/features/my_recipes/domain/step_ingredients.dart';
import 'package:flutter_test/flutter_test.dart';

RecipeIngredientEntity _i(String name) =>
    RecipeIngredientEntity(name: name, amount: 1);

List<String> _names(String step, List<String> ingredients) => [
  for (final i in ingredientsInStep(step, [for (final n in ingredients) _i(n)]))
    i.name,
];

void main() {
  test('Hebrew step with prefixed words finds flour and oil', () {
    const step =
        'טורפים בקערה את הביצה, היוגורט, השמן, הסילאן ותמצית הווניל. '
        'מוסיפים את הקמח התופח ומערבבים בעדינות בכף רק עד שהבלילה אחידה.';
    expect(
      _names(step, [
        'יוגורט טבעי 3%-4.5% או שמנת חמוצה',
        'ביצה קטנה (גודל S) או חצי ביצה טרופה',
        'סילאן טבעי ללא סוכר',
        'תמצית וניל',
        'קמח תופח',
        'שמן קנולה',
        'מלח',
      ]),
      [
        'יוגורט טבעי 3%-4.5% או שמנת חמוצה',
        'ביצה קטנה (גודל S) או חצי ביצה טרופה',
        'סילאן טבעי ללא סוכר',
        'תמצית וניל',
        'קמח תופח',
        'שמן קנולה',
      ],
    );
  });

  test('stacked prefixes', () {
    expect(_names('ומהקמח שנשאר מפזרים', ['קמח לבן']), ['קמח לבן']);
  });

  test('Hebrew does not match a longer word', () {
    expect(_names('מקציפים את החלבון', ['חלב 3%']), isEmpty);
  });

  test('English: whole words and plurals, not substrings', () {
    expect(_names('Whisk the eggs with the flour.', ['egg', 'flour, sifted']), [
      'egg',
      'flour, sifted',
    ]);
    expect(_names('Bring to a boil.', ['oil']), isEmpty);
  });
}
