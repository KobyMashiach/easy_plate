import 'package:easy_plate/features/notifications/domain/notification_action.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('no action, or an unknown kind, is none', () {
    expect(NotificationAction.fromMap({}), isNull);
    expect(NotificationAction.fromMap({'actionKind': ''}), isNull);
    expect(NotificationAction.fromMap({'actionKind': 'delete'}), isNull);
  });

  test('the paywall, with or without words', () {
    final a = NotificationAction.fromMap({
      'actionKind': 'paywall',
      'actionTarget': 'ignored',
      'actionLabel': ' לנסות ',
    })!;
    expect(a.kind, NotificationActionKind.paywall);
    expect(a.target, '');
    expect(a.label, 'לנסות');
  });

  test('a screen this build knows, and not one it does not', () {
    expect(
      NotificationAction.fromMap({
        'actionKind': 'screen',
        'actionTarget': 'groceries',
      })!.target,
      'groceries',
    );
    expect(
      NotificationAction.fromMap({
        'actionKind': 'screen',
        'actionTarget': 'admin_dashboard',
      }),
      isNull,
    );
  });

  test('only an https link is followed', () {
    expect(
      NotificationAction.fromMap({
        'actionKind': 'url',
        'actionTarget': 'https://aieasyplate.app/app',
      }),
      isNotNull,
    );
    for (final bad in ['http://a.com', 'javascript:alert(1)', 'https://', '']) {
      expect(
        NotificationAction.fromMap({'actionKind': 'url', 'actionTarget': bad}),
        isNull,
        reason: bad,
      );
    }
  });

  test('push data (all strings) reads the same', () {
    final data = <String, String>{
      'type': 'adminMessage',
      'actionKind': 'screen',
      'actionTarget': 'addRecipe',
      'actionLabel': '',
    };
    expect(NotificationAction.fromMap(data)!.target, 'addRecipe');
  });
}
