import 'package:easy_plate/features/my_recipes/domain/cook_voice_command.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const next = CookVoiceCommand.next;

  test('"הבא" as the Hebrew recognizer writes it', () {
    for (final heard in [
      'הבא',
      'הבא.',
      'אבא',
      'הבה',
      'בא',
      'ה בא',
      'שלב הבא',
    ]) {
      expect(CookVoiceCommands.match(heard), next, reason: heard);
    }
  });

  test('"הקודם" still goes back', () {
    expect(CookVoiceCommands.match('הקודם'), CookVoiceCommand.previous);
  });

  test('a misheard best guess falls back to the second guess', () {
    expect(CookVoiceCommands.matchAny(['הבל', 'הבא']), next);
    expect(CookVoiceCommands.matchAny(['שלום', 'מה קורה']), isNull);
  });

  test('a long sentence with "אבא" is talk, not a command', () {
    expect(CookVoiceCommands.match('אבא תביא לי את הכף בבקשה'), isNull);
  });
}
