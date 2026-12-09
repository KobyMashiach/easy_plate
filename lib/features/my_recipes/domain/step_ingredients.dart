import 'entities/recipe_ingredient_entity.dart';

final _wordSplit = RegExp(r'[^\p{L}\p{N}]+', unicode: true);

final _latin = RegExp(r'^[a-zà-ÿ]+$');

/// Hebrew writes "the", "and", "in", "to", "from", "that", "as" onto the
/// word: "הקמח", "והשמן", "בקערה". Up to three of them stack ("ומהקמח").
const _hebrewPrefixes = 'והבכלמש';

/// The forms a step word can be matched under: itself, and for Hebrew,
/// itself without each of its leading prefix letters.
Set<String> _forms(String word) {
  final forms = {word};
  var rest = word;
  for (var i = 0; i < 3 && rest.length > 2; i++) {
    if (!_hebrewPrefixes.contains(rest[0])) break;
    rest = rest.substring(1);
    forms.add(rest);
  }
  return forms;
}

/// The ingredients a step mentions, in the recipe's order, so the amount
/// sits right under the instruction that uses it.
///
/// A step rarely repeats an ingredient line word for word: "add the flour"
/// for "self-raising flour", "מוסיפים את הקמח התופח" for "קמח תופח". So an
/// ingredient matches when its whole name appears, or when its first word
/// does as a whole step word — in Hebrew also behind a prefix ("הקמח",
/// "והשמן") — or, for a longer first word, as the start of a step word
/// ("eggs" for "egg", "salmon's"). Whole words keep "oil" out of "boil".
List<RecipeIngredientEntity> ingredientsInStep(
  String step,
  List<RecipeIngredientEntity> ingredients,
) {
  final words = step.toLowerCase().split(_wordSplit).where((w) => w.isNotEmpty);
  final forms = {for (final w in words) ..._forms(w)};
  // Space-bounded, so a whole name is found only as whole words.
  final phrase = ' ${words.join(' ')} ';
  return ingredients.where((ingredient) {
    final name = ingredient.name.trim().toLowerCase();
    if (name.length < 3) return false;
    final nameWords = name.split(_wordSplit).where((w) => w.isNotEmpty);
    if (nameWords.isEmpty) return false;
    if (phrase.contains(' ${nameWords.join(' ')} ')) return true;
    final head = nameWords.first;
    if (head.length < 3) return false;
    if (forms.contains(head)) return true;
    // Plurals and possessives of a Latin word: "eggs", "onions", "salmon's".
    // Not in Hebrew, where a longer word is often another food ("חלבון"
    // is not "חלב").
    if (!_latin.hasMatch(head)) return false;
    return forms.any((w) => w.startsWith(head) && w.length <= head.length + 2);
  }).toList();
}
