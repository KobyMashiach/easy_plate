import 'dart:async';
import 'dart:typed_data';

import 'package:easy_plate/core/constants/app_enums.dart';
import 'package:easy_plate/features/price_book/domain/entities/receipt_scan_entity.dart';
import 'package:easy_plate/features/recipe_ingestion/data/datasources/recipe_ai_datasource.dart'
    show ReceiptPage;
import 'package:easy_plate/features/my_recipes/domain/entities/recipe_entity.dart';
import 'package:easy_plate/features/my_recipes/domain/entities/recipe_ingredient_entity.dart';
import 'package:easy_plate/features/my_recipes/presentation/pages/recipe_editor_page.dart';
import 'package:easy_plate/features/recipe_ingestion/domain/entities/original_recipe_page_entity.dart';
import 'package:easy_plate/features/recipe_ingestion/domain/entities/web_search_result_entity.dart';
import 'package:easy_plate/features/recipe_ingestion/domain/entities/ingestion_file.dart';
import 'package:easy_plate/features/recipe_ingestion/domain/entities/recipe_image_candidate.dart';
import 'package:easy_plate/features/recipe_ingestion/domain/repositories/recipe_ingestion_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_plate/core/widgets/clay/clay.dart';
import 'package:easy_plate/core/utils/i18n/strings.g.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeIngestionRepository implements RecipeIngestionRepository {
  RecipeEntity? refined;
  bool? refinedTimesChanged;
  int refineCalls = 0;

  /// Stands in for the model's rewrite of the free-text fields.
  RecipeEntity Function(RecipeEntity)? onRefine;

  /// When set, a refine answers only once the test lets it through.
  Completer<void>? gate;

  @override
  Future<RecipeEntity> estimateNutrition(RecipeEntity recipe) async => recipe;

  @override
  Future<Uint8List> generateImage(
    String prompt, {
    String purpose = 'image_other',
  }) => throw UnimplementedError();
  @override
  Future<ReceiptScanEntity> scanReceipt(List<ReceiptPage> pages) =>
      throw UnimplementedError();

  @override
  Future<RecipeEntity> refineRecipe(
    RecipeEntity recipe, {
    required bool timesChanged,
  }) async {
    refineCalls++;
    refined = recipe;
    refinedTimesChanged = timesChanged;
    if (gate != null) await gate!.future;
    return onRefine?.call(recipe) ?? recipe;
  }

  @override
  Future<RecipeEntity> parseRawText(
    String text,
    List<DietaryPreference> preferences,
  ) => throw UnimplementedError();

  @override
  Future<List<WebSearchResultEntity>> suggestRecipes(
    List<DietaryPreference> preferences, {
    List<String> knownTitles = const [],
    String topic = '',
    List<Allergen> allergens = const [],
  }) => throw UnimplementedError();

  @override
  Future<List<WebSearchResultEntity>> searchWeb(
    String q,
    List<DietaryPreference> p,
  ) => throw UnimplementedError();

  @override
  Future<RecipeEntity> parseFromUrl(
    String url,
    List<DietaryPreference> preferences,
  ) => throw UnimplementedError();

  @override
  Future<RecipeEntity> parseFromFiles(
    List<IngestionFile> files,
    List<DietaryPreference> p,
  ) => throw UnimplementedError();

  @override
  Future<SocialVideoRecipe> parseFromSocialVideo(
    String url,
    List<DietaryPreference> preferences,
  ) => throw UnimplementedError();

  @override
  Future<RecipeEntity> generateRecipe(
    String request,
    List<DietaryPreference> preferences,
  ) => throw UnimplementedError();

  @override
  Future<OriginalRecipePageEntity> fetchOriginalPage(String url) =>
      throw UnimplementedError();
}

RecipeEntity buildRecipe() => RecipeEntity(
  id: 'r1',
  title: 'שקשוקה',
  prepTimeMinutes: 10,
  cookTimeMinutes: 20,
  ingredients: const [
    RecipeIngredientEntity(
      name: 'עגבניות',
      amount: 400,
      unit: MeasurementUnit.gram,
    ),
  ],
  steps: const ['ערבוב עפ מלח פלפל', 'מבשלים 20 דקות'],
  createdAt: DateTime(2026, 1, 1),
);

// Field order in the editor: title, prep, cook, then each ingredient's amount
// and name, then one field per step.
const _title = 0;
const _prep = 1;
const _cook = 2;
// The nutrition card sits between the times and the ingredients: servings,
// calories, protein, carbs, fat — five fields that shift everything after.
const _nutritionFields = 5;
const _firstStep = 5 + _nutritionFields;

void main() {
  late _FakeIngestionRepository repository;
  RecipeEntity? popped;

  /// Mirrors the app, where the repositories are provided above
  /// `MaterialApp.router` and are therefore ancestors of every pushed route.
  Future<void> openEditor(WidgetTester tester, RecipeEntity recipe) async {
    popped = null;
    await tester.pumpWidget(
      RepositoryProvider<RecipeIngestionRepository>.value(
        value: repository,
        child: MaterialApp(
          home: Builder(
            builder: (context) => Scaffold(
              body: TextButton(
                onPressed: () async {
                  popped = await Navigator.of(context).push<RecipeEntity>(
                    MaterialPageRoute(
                      builder: (_) => RecipeEditorPage(recipe: recipe),
                    ),
                  );
                },
                child: const Text('open'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  Future<void> openSaveSheet(WidgetTester tester) async {
    // By label, not by icon: an open allergen toggle draws the same check.
    await tester.tap(find.widgetWithText(ClayButton, 'שמירה'));
    await tester.pumpAndSettle();
  }

  /// Plain save: pops straight away, never touches the model.
  Future<void> save(WidgetTester tester) async {
    await openSaveSheet(tester);
    await tester.tap(find.text('שמירת השינויים כפי שהם, ללא המתנה'));
    await tester.pumpAndSettle();
  }

  /// Save with the AI pass — the only route that reaches the model on save.
  Future<void> saveWithAi(WidgetTester tester) async {
    await openSaveSheet(tester);
    await tester.tap(find.text('שמירה עם עיבוד AI'));
    await tester.pumpAndSettle();
  }

  /// Drags step [from] onto step [to]. The move is walked in small increments
  /// because the reorder recognizer recomputes the drop slot per pointer
  /// update — a single jump reports one move and lands nowhere.
  Future<void> dragStep(WidgetTester tester, int from, int to) async {
    final handles = find.byIcon(Icons.drag_handle_rounded);
    final start = tester.getCenter(handles.at(from));
    final end = tester.getCenter(handles.at(to));

    final gesture = await tester.startGesture(start);
    await tester.pump(const Duration(milliseconds: 100));

    const steps = 12;
    final step = (end - start) / steps.toDouble();
    for (var i = 0; i < steps; i++) {
      await gesture.moveBy(step);
      await tester.pump(const Duration(milliseconds: 16));
    }

    await gesture.up();
    await tester.pumpAndSettle();
  }

  setUp(() {
    repository = _FakeIngestionRepository();

    // The editor is a lazy ListView; a tall viewport keeps every field built so
    // the indices above stay stable.
    final view = TestWidgetsFlutterBinding.ensureInitialized()
        .platformDispatcher
        .views
        .first;
    view.physicalSize = const Size(1200, 4000);
    view.devicePixelRatio = 1.0;
    addTearDown(() {
      view.resetPhysicalSize();
      view.resetDevicePixelRatio();
    });
  });

  testWidgets('loads the recipe into the structured fields', (tester) async {
    await openEditor(tester, buildRecipe());

    final fields = tester
        .widgetList<TextField>(find.byType(TextField))
        .toList();
    expect(fields[_title].controller?.text, 'שקשוקה');
    expect(fields[_prep].controller?.text, '10');
    expect(fields[_cook].controller?.text, '20');
    expect(fields[_firstStep].controller?.text, 'ערבוב עפ מלח פלפל');
  });

  testWidgets('edits the title and pops the recipe without calling the model', (
    tester,
  ) async {
    await openEditor(tester, buildRecipe());

    await tester.enterText(
      find.byType(TextField).at(_title),
      'שקשוקה ירושלמית',
    );
    await save(tester);

    expect(popped?.title, 'שקשוקה ירושלמית');
    // Amounts and units survive a title-only edit.
    expect(popped?.ingredients.single.amount, 400);
    expect(popped?.ingredients.single.unit, MeasurementUnit.gram);
    expect(repository.refineCalls, 0, reason: 'times unchanged, so no refine');
  });

  testWidgets('a title is held to the 500 characters the rules allow', (
    tester,
  ) async {
    await openEditor(tester, buildRecipe());

    await tester.enterText(find.byType(TextField).at(_title), 'א' * 650);
    await save(tester);

    expect(popped?.title.length, 500);
  });

  testWidgets('an empty title blocks saving before the sheet even opens', (
    tester,
  ) async {
    await openEditor(tester, buildRecipe());

    await tester.enterText(find.byType(TextField).at(_title), '   ');
    await openSaveSheet(tester);

    expect(popped, isNull);
    expect(find.text('איך לשמור?'), findsNothing);
    expect(find.byType(RecipeEditorPage), findsOneWidget);
  });

  testWidgets('a plain save after a time change does not wait on the model', (
    tester,
  ) async {
    // The whole point of the sheet: a quick edit must stay quick.
    await openEditor(tester, buildRecipe());

    await tester.enterText(find.byType(TextField).at(_cook), '35');
    await save(tester);

    expect(repository.refineCalls, 0);
    expect(popped?.cookTimeMinutes, 35);
    // The steps are left exactly as typed — nothing rewrote "20 דקות".
    expect(popped?.steps.last, 'מבשלים 20 דקות');
  });

  testWidgets('saving with AI after a time change re-syncs the steps', (
    tester,
  ) async {
    repository.onRefine = (recipe) =>
        recipe.copyWith(steps: ['ערבוב עם מלח פלפל', 'מבשלים 35 דקות']);
    await openEditor(tester, buildRecipe());

    await tester.enterText(find.byType(TextField).at(_cook), '35');
    await saveWithAi(tester);

    expect(repository.refinedTimesChanged, isTrue);
    expect(repository.refined?.cookTimeMinutes, 35);
    expect(popped?.cookTimeMinutes, 35);
    expect(popped?.steps.last, 'מבשלים 35 דקות');
  });

  testWidgets('clearing a time field stores null instead of the old value', (
    tester,
  ) async {
    await openEditor(tester, buildRecipe());

    await tester.enterText(find.byType(TextField).at(_prep), '');
    await save(tester);

    expect(popped?.prepTimeMinutes, isNull);
    expect(popped?.cookTimeMinutes, 20);
  });

  testWidgets('the spellcheck action rewrites the fields in place', (
    tester,
  ) async {
    repository.onRefine = (recipe) =>
        recipe.copyWith(steps: ['ערבוב עם מלח פלפל', recipe.steps[1]]);
    await openEditor(tester, buildRecipe());

    await tester.tap(find.byIcon(Icons.spellcheck_rounded));
    await tester.pumpAndSettle();

    expect(repository.refinedTimesChanged, isFalse);
    final fields = tester
        .widgetList<TextField>(find.byType(TextField))
        .toList();
    expect(fields[_firstStep].controller?.text, 'ערבוב עם מלח פלפל');
  });

  testWidgets(
    'a correction that changes nothing does not claim it fixed something',
    (tester) async {
      // onRefine left null: the model hands the text straight back.
      await openEditor(tester, buildRecipe());

      await tester.tap(find.byIcon(Icons.spellcheck_rounded));
      await tester.pumpAndSettle();

      expect(find.text('לא נמצאו שגיאות כתיב'), findsOneWidget);
      expect(find.text('המתכון תוקן'), findsNothing);
    },
  );

  testWidgets('a real correction reports that it fixed something', (
    tester,
  ) async {
    repository.onRefine = (recipe) =>
        recipe.copyWith(steps: ['ערבוב עם מלח פלפל', recipe.steps[1]]);
    await openEditor(tester, buildRecipe());

    await tester.tap(find.byIcon(Icons.spellcheck_rounded));
    await tester.pumpAndSettle();

    expect(find.text('המתכון תוקן'), findsOneWidget);
  });

  testWidgets('a blank row does not shift the corrections onto it', (
    tester,
  ) async {
    // Blanking the first step leaves one step to correct, so a correction that
    // walked all rows would land the result on the blank row instead.
    repository.onRefine = (recipe) =>
        recipe.copyWith(steps: ['מבשלים 30 דקות']);
    await openEditor(tester, buildRecipe());

    await tester.enterText(find.byType(TextField).at(_firstStep), '');
    await tester.tap(find.byIcon(Icons.spellcheck_rounded));
    await tester.pumpAndSettle();

    expect(repository.refined?.steps, ['מבשלים 20 דקות']);
    final fields = tester
        .widgetList<TextField>(find.byType(TextField))
        .toList();
    expect(fields[_firstStep].controller?.text, isEmpty);
    expect(fields[_firstStep + 1].controller?.text, 'מבשלים 30 דקות');
  });

  testWidgets(
    'pass 10: save with AI tapped while a spelling fix runs waits for it '
    'and still runs the pass',
    (tester) async {
      // Each pass marks the title, so two passes read as two marks.
      repository.onRefine = (recipe) =>
          recipe.copyWith(title: '${recipe.title}!');
      repository.gate = Completer<void>();
      await openEditor(tester, buildRecipe());

      // Both taps in one frame: the second lands before the first greys
      // the buttons.
      await tester.tap(find.byIcon(Icons.spellcheck_rounded));
      await tester.tap(find.widgetWithText(ClayButton, 'שמירה'));
      // Not pumpAndSettle: the busy spinner turns while the fix is out.
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      await tester.tap(find.text('שמירה עם עיבוד AI'));
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      // The spelling fix is still out: nothing popped, no second call yet.
      expect(repository.refineCalls, 1);
      expect(popped, isNull);

      repository.gate!.complete();
      repository.gate = null;
      await tester.pumpAndSettle();

      // The fix landed, then the save's own pass ran over it — before, the
      // pass stepped aside and the recipe was saved as typed, silently.
      expect(repository.refineCalls, 2);
      expect(popped?.title, 'שקשוקה!!');
    },
  );

  testWidgets('a refine failure leaves the edits intact and still saves', (
    tester,
  ) async {
    repository.onRefine = (_) => throw Exception('offline');
    await openEditor(tester, buildRecipe());

    await tester.enterText(find.byType(TextField).at(_cook), '35');
    await saveWithAi(tester);

    expect(popped?.cookTimeMinutes, 35);
    expect(popped?.steps.first, 'ערבוב עפ מלח פלפל');
  });

  testWidgets('topics can be set on a recipe that had none', (tester) async {
    // Nothing else in the app sets dietaryTags, so without this the community's
    // topic filter could never match a recipe the user wrote.
    await openEditor(tester, buildRecipe());
    expect(buildRecipe().dietaryTags, isEmpty);

    await tester.tap(find.text('חלבי'));
    await tester.pumpAndSettle();
    await save(tester);

    expect(popped?.dietaryTags, [DietaryPreference.dairy]);
  });

  testWidgets('an existing topic can be removed', (tester) async {
    final tagged = RecipeEntity(
      id: 'r1',
      title: 'שקשוקה',
      ingredients: const [],
      steps: const ['ערבוב'],
      dietaryTags: const [
        DietaryPreference.dairy,
        DietaryPreference.vegetarian,
      ],
      createdAt: DateTime(2026, 1, 1),
    );
    await openEditor(tester, tagged);

    await tester.tap(find.text('חלבי'));
    await tester.pumpAndSettle();
    await save(tester);

    expect(popped?.dietaryTags, [DietaryPreference.vegetarian]);
  });

  testWidgets('dragging a step by its handle reorders the saved recipe', (
    tester,
  ) async {
    await openEditor(tester, buildRecipe());

    await dragStep(tester, 0, 1);
    await save(tester);

    expect(popped?.steps, ['מבשלים 20 דקות', 'ערבוב עפ מלח פלפל']);
  });

  testWidgets('reordering carries the text with the step, not the position', (
    tester,
  ) async {
    await openEditor(tester, buildRecipe());

    await tester.enterText(
      find.byType(TextField).at(_firstStep),
      'שלב ראשון ערוך',
    );
    await tester.pumpAndSettle();

    await dragStep(tester, 0, 1);
    await save(tester);

    expect(popped?.steps.last, 'שלב ראשון ערוך');
  });

  testWidgets('dropping a step removes it from the saved recipe', (
    tester,
  ) async {
    await openEditor(tester, buildRecipe());

    await tester.tap(find.byIcon(Icons.remove_circle_outline_rounded).last);
    await tester.pumpAndSettle();
    await save(tester);

    expect(popped?.steps, ['ערבוב עפ מלח פלפל']);
  });

  group('allergens', () {
    Future<void> tapVisible(WidgetTester tester, Finder finder) async {
      await tester.ensureVisible(finder);
      await tester.tap(finder);
      await tester.pumpAndSettle();
    }

    testWidgets(
      'the allergy topic opens the allergen lists, and both are saved',
      (tester) async {
        await openEditor(tester, buildRecipe());

        // Nothing about allergens until the topic is on.
        expect(find.text('סימון אלרגנים'), findsNothing);

        await tapVisible(tester, find.text('אלרגיה'));
        await tapVisible(tester, find.text('סימון אלרגנים'));
        await tapVisible(tester, find.text('ביצים'));
        await tapVisible(tester, find.text('עלול להכיל'));
        // Two pickers are open now; the trace list is the lower one.
        await tapVisible(tester, find.text('אגוזים').last);
        await save(tester);

        expect(popped?.dietaryTags, contains(DietaryPreference.allergy));
        expect(popped?.allergens, [Allergen.eggs]);
        expect(popped?.mayContain, [Allergen.treeNuts]);
      },
    );

    testWidgets('a recipe that arrives with allergens shows them open', (
      tester,
    ) async {
      final tagged = RecipeEntity(
        id: 'r1',
        title: 'עוגה',
        ingredients: const [],
        steps: const ['ערבוב'],
        dietaryTags: const [DietaryPreference.allergy],
        allergens: const [Allergen.eggs, Allergen.gluten],
        mayContain: const [Allergen.treeNuts],
        createdAt: DateTime(2026, 1, 1),
      );
      await openEditor(tester, tagged);

      // Both lists are open: the allergen names appear twice.
      expect(find.text('ביצים'), findsNWidgets(2));
      await save(tester);

      // Untouched, in the order they came.
      expect(popped?.allergens, [Allergen.eggs, Allergen.gluten]);
      expect(popped?.mayContain, [Allergen.treeNuts]);
    });

    testWidgets('dropping the allergy topic drops the allergens with it', (
      tester,
    ) async {
      final tagged = RecipeEntity(
        id: 'r1',
        title: 'עוגה',
        ingredients: const [],
        steps: const ['ערבוב'],
        dietaryTags: const [DietaryPreference.allergy, DietaryPreference.dairy],
        allergens: const [Allergen.eggs],
        createdAt: DateTime(2026, 1, 1),
      );
      await openEditor(tester, tagged);

      await tapVisible(tester, find.text('אלרגיה'));
      expect(find.text('סימון אלרגנים'), findsNothing);
      await save(tester);

      expect(popped?.dietaryTags, [DietaryPreference.dairy]);
      expect(popped?.allergens, isEmpty);
      expect(popped?.mayContain, isEmpty);
    });
  });

  testWidgets('removing a step or an ingredient row throws nothing', (
    tester,
  ) async {
    await openEditor(tester, buildRecipe());
    await tester.tap(find.byTooltip(t.editor.removeStep).first);
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip(t.editor.removeIngredient).first);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    await save(tester);
    expect(popped!.steps, ['מבשלים 20 דקות']);
    expect(popped!.ingredients, isEmpty);
  });

  testWidgets('removing an ingredient keeps each remaining row on its unit', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1200, 4000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await openEditor(
      tester,
      buildRecipe().copyWith(
        ingredients: const [
          RecipeIngredientEntity(
            name: 'עגבניות',
            amount: 400,
            unit: MeasurementUnit.gram,
          ),
          RecipeIngredientEntity(
            name: 'שמן',
            amount: 1,
            unit: MeasurementUnit.cup,
          ),
        ],
      ),
    );

    await tester.tap(find.byTooltip(t.editor.removeIngredient).first);
    await tester.pumpAndSettle();

    final shown = tester
        .state<FormFieldState<MeasurementUnit>>(
          find.byType(DropdownButtonFormField<MeasurementUnit>),
        )
        .value;
    expect(shown, MeasurementUnit.cup);
    await save(tester);
    expect(popped?.ingredients.single.unit, MeasurementUnit.cup);
  });

  testWidgets('a long recipe builds only the rows on screen and saves all', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final long = buildRecipe().copyWith(
      ingredients: [
        for (var i = 0; i < 80; i++)
          RecipeIngredientEntity(
            name: 'מרכיב $i',
            amount: 1,
            unit: MeasurementUnit.gram,
          ),
      ],
      steps: [for (var i = 0; i < 100; i++) 'שלב $i'],
    );
    await openEditor(tester, long);

    // 180 rows' fields (plus the header cards) if built eagerly.
    expect(find.byType(TextField).evaluate().length, lessThan(60));

    // The last step is reachable by scrolling and is a real field.
    await tester.scrollUntilVisible(
      find.text('שלב 99'),
      600,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('שלב 99'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await save(tester);
    expect(popped!.ingredients.length, 80);
    expect(popped!.steps.length, 100);
    expect(popped!.steps.last, 'שלב 99');
  });

  testWidgets('the record keeps its content language and version', (
    tester,
  ) async {
    await openEditor(
      tester,
      buildRecipe().copyWith(contentLang: 'he', contentVersion: 3),
    );
    await save(tester);
    expect(popped?.contentLang, 'he');
    expect(popped?.contentVersion, 3);
  });
}
