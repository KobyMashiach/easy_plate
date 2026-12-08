import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:hive_ce/hive.dart';
import 'package:timezone/timezone.dart' as tz;

import '../features/features_flags.dart';
import '../services/auth_session_service.dart';
import '../services/shopping_reminder_service.dart';
import '../utils/i18n/strings.g.dart';
import 'entitlement_service.dart';

/// The local reminders that invite a free account to try Premium:
///
/// * a short sequence — 1, 3 and 5 days after the account passed on the
///   first-run paywall;
/// * one reminder a day after a purchase was started and left unfinished.
///
/// No discount is ever promised: the texts speak of the free trial and of
/// cancelling at any time. Local rather than pushed so they need no server
/// and land in the device's evening; a tap opens the paywall. Everything is
/// cancelled the moment the account subscribes, the console hides
/// `ff_trial_nudges`, or the user switched off announcements.
class UpsellReminders {
  static final UpsellReminders _instance = UpsellReminders._internal();
  factory UpsellReminders() => _instance;
  UpsellReminders._internal();

  /// What a tap on one of these carries; ShoppingReminderService (which
  /// owns the plugin's tap callback) hands it to [pendingTap].
  static const payloadPrefix = 'upsell:';

  /// Set by a tap; the app shell opens the paywall once a session is ready
  /// and clears it. A cold start from the tap lands here before any route.
  static final pendingTap = ValueNotifier<bool>(false);

  /// The plugin ids these own, clear of the shopping reminders (0–27) and
  /// the cook-mode timers (9000 and up).
  static const _sequenceIds = [20001, 20002, 20003];
  static const _abandonedId = 20010;
  static const _sequenceDays = [1, 3, 5];

  /// Evening, when people plan tomorrow's food.
  static const _hour = 19;

  static const _channelId = 'premium_offers';
  static const _boxName = 'upsellBox';
  static const _sequenceKey = 'sequenceScheduled';

  NotificationDetails get _details => NotificationDetails(
    android: AndroidNotificationDetails(
      _channelId,
      t.upsell.channelName,
      importance: Importance.defaultImportance,
    ),
    iOS: const DarwinNotificationDetails(),
  );

  /// Whether this account may be reminded at all right now.
  bool get _allowed {
    if (!FeaturesFlags.trialNudges.isEnabled) return false;
    if (!FeaturesFlags.premium.isEnabled) return false;
    if (EntitlementService().isPremium) return false;
    final preferences = AuthSessionService().preferencesListenable.value;
    if (preferences != null &&
        (!preferences.pushEnabled || !preferences.notifyAnnouncements)) {
      return false;
    }
    return AuthSessionService().user != null;
  }

  /// The 1 / 3 / 5 day sequence, once per account on this device.
  Future<void> scheduleSequence() async {
    final uid = AuthSessionService().user?.uid;
    if (uid == null || !_allowed) return;
    try {
      final box = await Hive.openBox<int>(_boxName);
      final key = '$uid.$_sequenceKey';
      if (box.get(key) != null) return;
      await box.put(key, DateTime.now().millisecondsSinceEpoch);
      final texts = [
        (t.upsell.nudge1Title, t.upsell.nudge1Body),
        (t.upsell.nudge3Title, t.upsell.nudge3Body),
        (t.upsell.nudge5Title, t.upsell.nudge5Body),
      ];
      final plugin = await _plugin();
      for (var i = 0; i < _sequenceIds.length; i++) {
        await plugin.zonedSchedule(
          id: _sequenceIds[i],
          title: texts[i].$1,
          body: texts[i].$2,
          scheduledDate: _at(daysFromNow(_sequenceDays[i], hour: _hour)),
          notificationDetails: _details,
          androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
          payload: '${payloadPrefix}nudge',
        );
      }
    } catch (e) {
      debugPrint('Scheduling the Premium reminders failed: $e');
    }
  }

  /// One reminder a day after a purchase sheet was closed without buying.
  /// A second abandon moves it rather than adding another.
  Future<void> scheduleAbandoned() async {
    if (!_allowed) return;
    try {
      final plugin = await _plugin();
      await plugin.zonedSchedule(
        id: _abandonedId,
        title: t.upsell.abandonedTitle,
        body: t.upsell.abandonedBody,
        scheduledDate: _at(abandonedAt(DateTime.now())),
        notificationDetails: _details,
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        payload: '${payloadPrefix}abandoned',
      );
    } catch (e) {
      debugPrint('Scheduling the purchase reminder failed: $e');
    }
  }

  /// Re-decides after a plan, flag or preference change: a subscriber, a
  /// hidden flag or announcements switched off clears whatever is pending.
  Future<void> reconcile() async {
    if (_allowed) return;
    await cancel();
  }

  Future<void> cancel() async {
    try {
      final plugin = await _plugin();
      for (final id in [..._sequenceIds, _abandonedId]) {
        await plugin.cancel(id: id);
      }
    } catch (e) {
      debugPrint('Cancelling the Premium reminders failed: $e');
    }
  }

  Future<FlutterLocalNotificationsPlugin> _plugin() async {
    // Initialised there so the tap callback (which routes our payload too)
    // is the one registered.
    await ShoppingReminderService().initialize();
    return ShoppingReminderService().plugin;
  }

  tz.TZDateTime _at(DateTime local) => tz.TZDateTime.from(local, tz.local);

  /// [days] after today at [hour], local time.
  @visibleForTesting
  static DateTime daysFromNow(int days, {required int hour, DateTime? now}) {
    final base = now ?? DateTime.now();
    return DateTime(base.year, base.month, base.day + days, hour);
  }

  /// A day after [now], kept between 10:00 and 20:00 so it never rings at
  /// night.
  @visibleForTesting
  static DateTime abandonedAt(DateTime now) {
    final next = now.add(const Duration(days: 1));
    final hour = next.hour.clamp(10, 20);
    return DateTime(
      next.year,
      next.month,
      next.day,
      hour,
      hour == next.hour ? next.minute : 0,
    );
  }
}
