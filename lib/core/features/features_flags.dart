import 'package:flutter/foundation.dart';

import '../monetization/entitlement_service.dart';
import '../services/admin_access.dart';
import '../services/auth_session_service.dart';
import '../services/firebase_service.dart';
import '../utils/i18n/strings.g.dart';

/// What the console says about a feature: the five values of every
/// `ff_*` Remote Config parameter.
enum FeatureFlagValue {
  /// `0` — the entry point is not drawn at all.
  hidden,

  /// `1` — drawn, disabled, marked "coming soon".
  comingSoon,

  /// `2` — the feature as built, for everyone. The default everywhere.
  enabled,

  /// `3` — for paying accounts; a free account sees it locked, and a tap
  /// opens the paywall.
  premiumOnly,

  /// `4` — drawn, disabled, marked "maintenance": a feature that was open
  /// and is switched off for a while, for everyone, Premium included.
  maintenance
  ;

  static FeatureFlagValue fromInt(int value) => switch (value) {
    0 => hidden,
    1 => comingSoon,
    3 => premiumOnly,
    4 => maintenance,
    _ => enabled,
  };
}

/// What to draw for *this* account: the console's value with the plan
/// applied to it, which is the only thing a screen has to look at.
///
/// The order is from least to most open: [FeaturesFlags.ofAny] takes the
/// highest.
enum FeatureAccess {
  hidden,
  comingSoon,

  /// Under maintenance: drawn disabled for every account.
  maintenance,

  /// Premium-only, and this account is not: drawn locked, taps go to the
  /// paywall.
  locked,
  enabled
  ;

  bool get isVisible => this != hidden;
  bool get isEnabled => this == enabled;
  bool get isLocked => this == locked;
}

/// Every user-facing feature the console can switch, one parameter each,
/// all in the `featureFlags` parameter group of the Remote Config template
/// (`remoteconfig.template.json`, where the Hebrew descriptions live).
///
/// `FeaturesFlags.notifications.access` is what a screen asks; the
/// [FeatureGate] widget draws the answer. The recipes tab is not here: it
/// is the home screen, and an app with no home has nothing to show a
/// "coming soon" on.
enum FeaturesFlags {
  // Main tabs.
  books('ff_books'),
  mealPlans('ff_meal_plans'),
  groceryLists('ff_grocery_lists'),
  community('ff_community'),

  // Ways a recipe comes in.
  ingestText('ff_ingest_text'),
  ingestWebSearch('ff_ingest_web_search'),
  ingestLink('ff_ingest_link'),
  ingestSocialVideo('ff_ingest_social_video'),

  /// The pictures that come with a recipe read from a video: the post's
  /// cover goes on the recipe by itself, and the stills of the food the
  /// server cut are offered on the review screen. Hidden, the recipe is
  /// saved without a picture, as before.
  socialVideoPhoto('ff_social_video_photo'),
  ingestAiRequest('ff_ingest_ai_request'),
  ingestFile('ff_ingest_file'),
  ingestAutoChannel('ff_ingest_auto_channel'),
  ingestPasteAutoRun('ff_ingest_paste_autorun'),
  ingestRecent('ff_ingest_recent'),
  ingestVoice('ff_ingest_voice'),
  saveToBookPrompt('ff_save_to_book_prompt'),
  clipboardLinkPrompt('ff_clipboard_link_prompt'),
  ingestPhoto('ff_ingest_photo'),
  reviewStickySave('ff_review_sticky_save'),
  bulkImport('ff_bulk_import'),
  recipeQuickMenu('ff_recipe_quick_menu'),
  undoInsteadOfConfirm('ff_undo_instead_of_confirm'),
  rememberLastChoices('ff_remember_last_choices'),
  recentCooked('ff_recent_cooked'),
  planAutofill('ff_plan_autofill'),
  planCopyWeek('ff_plan_copy_week'),
  groceryVoiceAdd('ff_grocery_voice_add'),
  groceryAisleSort('ff_grocery_aisle_sort'),
  groceryCheckAll('ff_grocery_check_all'),
  textSize('ff_text_size'),
  cookVoiceNext('ff_cook_voice_next'),
  shareIn('ff_share_in'),
  saveWithAi('ff_save_with_ai'),

  // On a recipe.
  cookMode('ff_cook_mode'),
  cookTimers('ff_cook_timers'),
  nutrition('ff_nutrition'),
  recipeImageAi('ff_recipe_image_ai'),
  recipeImageSearch('ff_recipe_image_search'),

  /// The "original recipe" row on the recipe screen, opening the page or
  /// the video the recipe was imported from.
  recipeSourceLink('ff_recipe_source_link'),
  groceryFromRecipe('ff_grocery_from_recipe'),

  // Community.
  sharedRecipes('ff_shared_recipes'),
  forum('ff_forum'),
  likes('ff_likes'),

  /// Swear words and slurs refused in threads, replies and community
  /// recipes (ProfanityFilter); hidden = the filter is off.
  profanityFilter('ff_profanity_filter'),

  // Sharing with other accounts.
  shareRecipes('ff_share_recipes'),
  shareBooks('ff_share_books'),
  sharePlans('ff_share_plans'),
  shareGroceryLists('ff_share_grocery_lists'),
  shareCodes('ff_share_codes'),
  households('ff_households'),

  // Groceries and prices.
  priceBook('ff_price_book'),
  receiptScan('ff_receipt_scan'),
  groceryCost('ff_grocery_cost'),
  shoppingReminder('ff_shopping_reminder'),

  /// More than one shopping day a week in the preferences, each with its
  /// own reminders. Closed, the picker takes one day, as before.
  multiShoppingDays('ff_multi_shopping_days'),

  // Across the app.
  assistant('ff_assistant'),
  assistantScoped('ff_assistant_scoped'),
  assistantVoice('ff_assistant_voice'),
  notifications('ff_notifications'),

  /// One push kind each, under התראות in the console: read by the server
  /// after ff_notifications (a closed kind keeps the inbox item, the phone
  /// does not ring) and by the settings screen, which hides or locks the
  /// kind's switch.
  pushReplyMyPost('ff_push_reply_my_post'),
  pushReplyThread('ff_push_reply_thread'),
  pushShareInvite('ff_push_share_invite'),
  pushSharedUpdate('ff_push_shared_update'),
  pushAdminReply('ff_push_admin_reply'),
  pushAnnouncements('ff_push_announcements'),
  premium('ff_premium'),
  contentTranslation('ff_content_translation'),
  theming('ff_theming'),
  walkthrough('ff_walkthrough'),
  tutorialBook('ff_tutorial_book'),
  feedback('ff_feedback'),

  /// One device per account: not a screen but a policy the server enforces;
  /// 2 refuses a second device, anything else lets them share.
  singleSession('ff_single_session'),

  /// Sign-up without a phone for Google and Apple accounts: on (2), an
  /// account that carries a Google or Apple identity passes the gate
  /// without an SMS; anything else, every account proves a phone first.
  /// Email/password accounts always prove one. Not a screen but a policy:
  /// the server reads the same flag (aiProxy.verifyPaidCaller), and a
  /// phone-less account's AI allowance is shared per device, so it needs
  /// [singleSession] visible (the session record carries the device).
  phoneOptional('ff_phone_optional'),

  /// The home-screen widgets (Shefi button, quick add, the list, today's
  /// menu) and the settings screen that places them. Hidden, the widgets
  /// on the phone show only a way into the app.
  homeWidgets('ff_home_widgets'),

  /// "Hey Shefi": the wake words open a spoken Shefi conversation, while
  /// the app is open and (Android) after it is closed. Rides on
  /// [assistant] and [assistantVoice]: listening needs all three.
  wakeWord('ff_wake_word'),

  /// Shefi through the system assistants: Siri (CarPlay included) runs a
  /// request in the background and reads the answer out; the Android side
  /// is ready for Gemini once Google opens app functions. Rides on
  /// [assistant].
  voiceAssistants('ff_voice_assistants'),

  /// Android: the "שפי" app-drawer icon that opens Shefi listening, which
  /// also lets "Hey Google, open Shefi" start a conversation with no
  /// microphone of ours open. Shown only where [assistant] is open too.
  shefiLauncher('ff_shefi_launcher'),

  /// "What's new": the book of release highlights a returning account is
  /// shown once after an update, drawn from the `whats_new_releases`
  /// collection the web console edits. Hidden, nothing is shown and the
  /// seen-build pointer is left where it is.
  whatsNew('ff_whats_new'),

  /// The support conversation: the user's follow-ups and the chat screen
  /// behind a message from the support form, the list of their
  /// conversations, and Shefi's contact_support tool. Hidden, the form
  /// still sends a one-off message that is answered through the inbox.
  supportChat('ff_support_chat'),

  /// The store's own "rate this app" sheet (App Store / Google Play
  /// in-app review), asked once after the second saved recipe and then
  /// no more than once a season. Hidden, the sheet is never requested.
  storeReview('ff_store_review'),

  /// The "rate us in the store" row in Settings: opens the App Store's
  /// write-a-review screen (stars + text) or the Google Play listing.
  /// Hidden, the row is gone; the automatic ask (storeReview) is separate.
  rateApp('ff_rate_app'),

  /// The app icon's long-press menu: talk to Shefi, add to the grocery
  /// list, add a receipt, contact support. Each shortcut also needs its
  /// own feature visible; hidden, the menu is empty.
  quickActions('ff_quick_actions'),

  /// The bin on a recipe's own screen: deletes the recipe (and, when it was
  /// never published or shared, its photo) after a confirmation. On a shared
  /// recipe it removes only this account's copy. Hidden, recipes can still
  /// be removed through Shefi and a saved community copy from its card.
  deleteRecipe('ff_delete_recipe'),

  /// Headings over the groups of a divided ingredient list ("רוטב", "בשר")
  /// on the recipe screen, the review, cook mode and the book page. Hidden,
  /// the list is drawn as one run; the sections stay in the data, and a
  /// heading never reaches a grocery list either way.
  ingredientSections('ff_ingredient_sections'),

  /// "Suggestions for me" on the web-search channel: up to ten recipes
  /// found for the account's diet and the dishes it keeps, opened and
  /// analysed one at a time, a save returning to the list for the next.
  recipeSuggestions('ff_recipe_suggestions'),

  /// Premium bought on the website (aieasyplate.app/app) through PayPlus
  /// (Israeli accounts) or RevenueCat's Paddle checkout (abroad; per-provider switches
  /// ff_web_checkout_il / ff_web_checkout_intl live on the website only)
  /// instead of the stores: the "upgrade / manage on the web" row in the
  /// account menu and the paywall's web hand-off. The server reads the same
  /// flag, so hidden here also refuses checkout and upgrade links there.
  /// Store policy on linking out to an external purchase differs by
  /// region, which is why this one ships hidden.
  webCheckout('ff_web_checkout'),

  /// The WhatsApp grocery bot: groceries written in a WhatsApp message to
  /// EasyPlate's number land on the grocery list. The "Connect WhatsApp"
  /// row in settings and its screen (link code, usage, target list,
  /// unlink). The server reads the same flag (whatsappBot.js); it ships
  /// hidden, which leaves it to the superuser and the administrator.
  whatsappBot('ff_whatsapp_bot'),

  // Selling Premium. None of these is a screen of its own; each is one
  // more place the paywall is offered to a free account.

  /// The paywall once per free account: a new account sees it right after
  /// sign-up (before the tour), an existing one on its next launch, with a
  /// "continue for free" way out. `paywall_first_run_timing` = 1 moves it
  /// to the first saved recipe instead.
  paywallFirstRun('ff_paywall_first_run'),

  /// A small "try Premium" sheet at good moments: the Nth saved recipe
  /// (`upsell_recipe_moment`) and the first recipe saved through the AI,
  /// no more often than `upsell_cooldown_days`.
  paywallMoments('ff_paywall_moments'),

  /// A spent daily quota offers Premium: a "try Premium" button beside the
  /// rewarded video, and the paywall instead of a bare warning once the
  /// videos are spent too.
  paywallOnQuota('ff_paywall_on_quota'),

  /// Local reminders to a free account: 1, 3 and 5 days after it passed
  /// on the first-run paywall, and one a day after a purchase left
  /// unfinished. Cancelled the moment the account subscribes.
  trialNudges('ff_trial_nudges'),

  /// A message from the console may carry what its tap does: open the
  /// paywall, one of the app's screens, or a link — on the push, in the
  /// popup while the app is open, and as a button on the inbox item.
  /// Hidden, such a message opens the inbox like any other.
  notificationActions('ff_notification_actions'),

  /// A "start cooking" button on each recipe page of a book, so cook mode
  /// opens without leaving the book for the recipe screen. Still behind
  /// [cookMode] (Premium) — hidden there, hidden here.
  bookCookMode('ff_book_cook_mode'),

  /// In cook mode, a step written with a range ("10–13 minutes") lets the
  /// cook pick the timer's length within it before starting. Hidden, the
  /// timer runs the range's lower end as before.
  cookTimerRange('ff_cook_timer_range'),

  /// Cook mode with the microphone on: every move to another step (by
  /// voice, button or swipe) reads the new step aloud. Hidden, steps are
  /// read only when the cook says "השמע".
  cookVoiceReadStep('ff_cook_voice_read_step'),

  /// The arrow beside "בישלתם הכי הרבה" in My Recipes: every recipe this
  /// device cooked, as a ranked list (gold, silver, bronze for the top
  /// three) with its photo, prep time and how many times it was cooked.
  /// Still under [recentCooked]: hidden there, hidden here.
  mostCookedList('ff_most_cooked_list'),

  /// My Recipes' layout picker beside the search: large, 2 or 4 per row,
  /// list, compact list or magazine. Hidden, the page keeps two cards to a
  /// row and the button is gone.
  recipeViewModes('ff_recipe_view_modes'),

  /// My Recipes in the cook's own order: a sheet (from the layout picker)
  /// where recipes are held and dragged into place. Hidden, the order is
  /// the stored one and any dragged order is ignored.
  recipeReorder('ff_recipe_reorder'),

  /// The shelf in the reader's own order: a button beside the plus opens
  /// a sheet where books are held and dragged into place, kept on this
  /// device. Hidden, the shelf keeps its stored order.
  bookReorder('ff_book_reorder')
  ;

  /// The Remote Config parameter name.
  final String key;

  /// The feature's name in the UI's language, for "X is Premium only".
  String get label => switch (t['featureName.$name']) {
    final String text => text,
    _ => name,
  };

  const FeaturesFlags(this.key);

  static const defaultValue = 2;

  /// The in-app defaults for [FirebaseService.remoteDefaults]: every
  /// feature on for everyone, so a build that never reaches the console
  /// hides nothing.
  static Map<String, int> get remoteDefaults => {
    for (final feature in values) feature.key: defaultValue,
  };

  /// Overrides for tests and the walkthrough; null reads the console.
  @visibleForTesting
  static Map<FeaturesFlags, FeatureFlagValue>? overrides;

  /// Ticks when Remote Config activates or the plan changes — the two
  /// things an answer here depends on.
  static final Listenable listenable = Listenable.merge([
    FirebaseService().configRevision,
    EntitlementService(),
    // The permission (superuser, admin with "all features") rides on the
    // profile the session resolves.
    AuthSessionService(),
  ]);

  /// The console's value, resolved on every read in the manner of
  /// `MonetizationConfig`.
  FeatureFlagValue get value {
    final override = overrides?[this];
    if (override != null) return override;
    return FeatureFlagValue.fromInt(FirebaseService().remoteInt(key));
  }

  /// [value] with this account's plan applied: the answer a screen draws.
  FeatureAccess get access => resolve(
    value,
    EntitlementService().isPremium,
    allFeatures: AdminAccess.hasAllFeatures,
  );

  /// The rule on its own, for tests. [allFeatures] is the superuser (or the
  /// administrator with `admin_all_features`): nothing is hidden, coming
  /// soon or locked for them.
  static FeatureAccess resolve(
    FeatureFlagValue value,
    bool premium, {
    bool allFeatures = false,
  }) => allFeatures
      ? FeatureAccess.enabled
      : switch (value) {
          FeatureFlagValue.hidden => FeatureAccess.hidden,
          FeatureFlagValue.comingSoon => FeatureAccess.comingSoon,
          FeatureFlagValue.maintenance => FeatureAccess.maintenance,
          FeatureFlagValue.enabled => FeatureAccess.enabled,
          FeatureFlagValue.premiumOnly =>
            premium ? FeatureAccess.enabled : FeatureAccess.locked,
        };

  bool get isVisible => access.isVisible;
  bool get isEnabled => access.isEnabled;

  /// Premium-only in the console, and this account is not paying.
  bool get isLocked => access.isLocked;

  /// The most permissive access among [features]: an entry point that
  /// serves several of them stays as long as one of them does.
  static FeatureAccess ofAny(List<FeaturesFlags> features) {
    var best = FeatureAccess.hidden;
    for (final feature in features) {
      final state = feature.access;
      if (state.index > best.index) best = state;
    }
    return features.isEmpty ? FeatureAccess.enabled : best;
  }
}
