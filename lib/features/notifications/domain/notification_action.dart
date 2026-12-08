/// What a tap on an administrator's message does beyond opening the inbox:
/// the paywall, one of the app's screens, or a link. Written by the console
/// (functions/notificationAction.js) as `actionKind` / `actionTarget` /
/// `actionLabel` on the inbox item and in the push's data.
enum NotificationActionKind { paywall, screen, url }

class NotificationAction {
  final NotificationActionKind kind;

  /// A key of [screens] for [NotificationActionKind.screen], an https
  /// address for [NotificationActionKind.url], empty for the paywall.
  final String target;

  /// The button's words as the console typed them; empty takes the default.
  final String label;

  const NotificationAction({
    required this.kind,
    this.target = '',
    this.label = '',
  });

  /// The screens a message may open (keep in step with SCREENS in
  /// functions/notificationAction.js).
  static const screens = {
    'recipes',
    'books',
    'mealPlans',
    'groceries',
    'community',
    'addRecipe',
    'assistant',
    'priceBook',
    'settings',
    'preferences',
    'notificationSettings',
    'support',
    'household',
    'tutorial',
    'homeWidgets',
    'premium',
  };

  /// The action in a push's data or an inbox document, or null for none —
  /// also for anything this build cannot follow (an unknown screen from a
  /// newer console, a link that is not https).
  static NotificationAction? fromMap(Map<String, Object?> data) {
    final kind = NotificationActionKind.values
        .where((k) => k.name == data['actionKind'])
        .firstOrNull;
    if (kind == null) return null;
    final target = data['actionTarget']?.toString().trim() ?? '';
    final label = data['actionLabel']?.toString().trim() ?? '';
    switch (kind) {
      case NotificationActionKind.paywall:
        return NotificationAction(kind: kind, label: label);
      case NotificationActionKind.screen:
        if (!screens.contains(target)) return null;
        return NotificationAction(kind: kind, target: target, label: label);
      case NotificationActionKind.url:
        final uri = Uri.tryParse(target);
        if (uri == null || uri.scheme != 'https' || uri.host.isEmpty) {
          return null;
        }
        return NotificationAction(kind: kind, target: target, label: label);
    }
  }
}
