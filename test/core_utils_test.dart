import 'package:core_utils/core_utils.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('StringExtension', () {
    test('removeDiacritics removes Vietnamese diacritics', () {
      expect('Tiếng Việt'.removeDiacritics, 'Tieng Viet');
    });

    test('toTitleCase capitalises every word', () {
      expect('hello world'.toTitleCase, 'Hello World');
    });

    test('mask hides characters in range', () {
      expect('1234567890'.mask(start: 2, end: 6), '12****7890');
    });
  });

  group('AppValidator', () {
    test('isValidEmail', () {
      expect(AppValidator.isValidEmail('user@mail.com'), isTrue);
      expect(AppValidator.isValidEmail('not-an-email'), isFalse);
    });

    test('isStrongPassword', () {
      expect(AppValidator.isStrongPassword('Abcd@1234'), isTrue);
      expect(AppValidator.isStrongPassword('abc'), isFalse);
    });

    test('isValidDate auto-detects common formats', () {
      expect(AppValidator.isValidDate('12/01/2025'), isTrue);
      expect(AppValidator.isValidDate('12-01-2025'), isTrue);
      expect(AppValidator.isValidDate('2025-01-12'), isTrue);
      expect(AppValidator.isValidDate('01/12/2025'), isTrue);
      // Real calendar check — Feb 31st is rejected.
      expect(AppValidator.isValidDate('31/02/2025'), isFalse);
      expect(AppValidator.isValidDate('not-a-date'), isFalse);
    });

    test('isValidDate respects explicit format', () {
      expect(
        AppValidator.isValidDate(
          '2025-01-12',
          format: DateFormats.yyyyMMdd,
        ),
        isTrue,
      );
      expect(
        AppValidator.isValidDate(
          '12/01/2025',
          format: DateFormats.yyyyMMdd,
        ),
        isFalse,
      );
    });

    test('isValidDateTime accepts ISO 8601 + common patterns', () {
      expect(AppValidator.isValidDateTime('2025-01-12T10:30:00'), isTrue);
      expect(AppValidator.isValidDateTime('2025-01-12 10:30'), isTrue);
      expect(AppValidator.isValidDateTime('12/01/2025 10:30'), isTrue);
      expect(AppValidator.isValidDateTime('nope'), isFalse);
    });
  });

  group('ColorUtils', () {
    test('hexToInt and intToHex round-trip', () {
      final value = ColorUtils.hexToInt('#FF00AA');
      expect(ColorUtils.intToHex(value), '#FF00AA');
    });

    test('invert white -> black', () {
      expect(ColorUtils.invert('#FFFFFF'), '#000000');
    });
  });

  group('ParseUtils', () {
    test('toDouble parses strings and numbers', () {
      expect(ParseUtils.toDouble('12.5'), 12.5);
      expect(ParseUtils.toDouble(7), 7.0);
      expect(ParseUtils.toDouble('bad', fallback: -1), -1);
    });

    test('toBool understands common truthy strings', () {
      expect(ParseUtils.toBool('yes'), isTrue);
      expect(ParseUtils.toBool('0'), isFalse);
    });
  });

  group('DurationUtils', () {
    test('formats over an hour as HH:MM:SS', () {
      expect(DurationUtils.formatMs(11596473), '03:13:16');
    });

    test('formats under an hour as MM:SS', () {
      expect(DurationUtils.formatMs(65000), '01:05');
    });
  });

  group('FileType', () {
    test('detects image', () {
      expect(FileType.fromPath('photo.PNG'), FileType.image);
      expect(FileType.fromPath('movie.mp4'), FileType.video);
      expect(FileType.fromPath('file.xyz'), FileType.unknown);
    });
  });
}
