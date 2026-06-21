# core_utils

A reusable collection of Dart extensions, helpers, validators and utilities for Flutter applications. Designed to accelerate development and promote consistency across projects.

**✨ Fully documented • 100% lint compliant • Production-ready**

- **Flutter:** `>= 3.35.0`
- **Dart:** `>= 3.9.0`

## Installation

```yaml
dependencies:
  core_utils: ^0.1.0
```

```dart
import 'package:core_utils/core_utils.dart';
```

## Features

### Extensions
- **BuildContext** - Theme, MediaQuery, keyboard helpers
- **String** - Validation, masking, case conversion, diacritics removal
- **DateTime** - Date checks, formatting, relative date calculations
- **Iterable** - Grouping, mapping with index, deduplication
- **Map** - Query string generation, indexed mapping
- **num** - HTTP status codes, range checking, duration helpers
- **File** - Size queries, path helpers

### Utilities
- **ColorUtils** - Hex color manipulation (shade, swatch, invert)
- **DateTimeUtils** - Time formatting, relative time ("2 hours ago")
- **StringUtils** - Case conversion, random generation, truncation
- **ParseUtils** - Safe type conversion from JSON/dynamic values
- **ScrollUtils** - Smooth scroll animations
- **LauncherUtils** - Phone calls, emails, URLs, app opening
- **ClipboardUtils** - Copy/paste operations
- **ImageUtils** - Image source detection (asset, network, file, base64)
- **PickerUtils** - File and image picker wrappers

### Validators
- Email, URL, phone (E.164), strong passwords
- Real calendar date validation (catches invalid dates like Feb 31)
- Flexible date/datetime parsing

### Data Storage
- **LocalStorage** - Type-safe SharedPreferences wrapper
- **SecureStorage** - Encrypted flutter_secure_storage wrapper

### Enums
- **FileType** - Image, video, audio, document, archive detection
- **DataSourceType** - Asset, network, file, content URI, base64
- **NetworkSpeedType** - Connection speed categorization

## Modules

| Module | Description |
| --- | --- |
| `extensions/` | Extensions on `BuildContext`, `String`, `DateTime`, `Iterable`, `Map`, `num`, `File` |
| `utils/` | Utility helpers for colors, dates, strings, parsing, scrolling, launching, etc. |
| `validators/` | Input validation (email, URL, phone, date, password strength) |
| `enums/` | File type, data source type, network speed categorization |
| `storage/` | Local and secure encrypted data storage |
| `constants/` | Common date/time format patterns |

## Quick examples

### Context extensions

```dart
context.screenWidth;
context.isDarkMode;
context.hideKeyboard();
context.widthFraction(0.5);
```

### String

```dart
'tiếng việt'.removeDiacritics;       // 'tieng viet'
'hello world'.toTitleCase;           // 'Hello World'
'1234567890'.mask(start: 2, end: 6); // '12****7890'
'user@mail.com'.isValidEmail;        // true
```

### DateTime

```dart
DateTime.now().isToday;
DateTime.now().format('dd/MM/yyyy');
DateTimeUtils.timeAgo(date);
DateTimeUtils.fromTimestamp(1700000000);
```

### Validators

```dart
AppValidator.isValidEmail('a@b.co');
AppValidator.isValidPhoneNumber('+84901234567');
AppValidator.isStrongPassword('Abcd@1234');
```

### Launcher

```dart
await LauncherUtils.call('+84901234567');
await LauncherUtils.mail('hi@example.com', subject: 'Hello', body: 'Body');
await LauncherUtils.openUrl('https://flutter.dev');
```

### Local storage

```dart
await LocalStorage.init();
await LocalStorage.instance.setValue('token', 'abc');
final token = LocalStorage.instance.getValue<String>('token');
```

### Secure storage

```dart
final secure = SecureStorage();
await secure.setValue('refresh', 'xxxx');
final value = await secure.getValue('refresh');
```

### Parse helpers (great for JSON)

```dart
ParseUtils.toDouble('12.5');     // 12.5
ParseUtils.toBool('yes');        // true
ParseUtils.toInt(null, fallback: 0);
```

### Colors

```dart
ColorUtils.shade('#3F51B5', -20);      // darker
ColorUtils.swatch('#3F51B5');          // swatch list
ColorUtils.invert('#FFFFFF');          // '#000000'
```

### Iterable & List

```dart
[1, 2, 3, 4, 5].chunked(2);            // [[1, 2], [3, 4], [5]]
users.groupBy((u) => u.role);          // Map<String, List<User>>
users.distinctBy((u) => u.email);      // Remove duplicates by field
list.toggle(element);                  // Add if absent, remove if present
```

### Map & Query Strings

```dart
{'name': 'John', 'age': '30'}.toQueryString();
// Returns: '?name=John&age=30'
```

### File Operations

```dart
file.sizeInMB;
file.nameWithoutExtension;
file.extension;
FileType.fromPath('/path/image.png');  // FileType.image
```

### Relative Dates & Time Ago

```dart
DateTime.now().isToday;
DateTime.now().daysBetween(other);
DateTimeUtils.timeAgo(date);           // "2 hours ago"
DateTimeUtils.fromTimestamp(1700000000);
5.minutes;                             // Duration(minutes: 5)
```

## Documentation

All public APIs are fully documented with:
- Clear descriptions of functionality
- Parameter documentation
- Return value documentation
- Usage examples in doc comments
- IDE tooltips and autocomplete support

Access documentation through:
- IDE tooltips (hover over classes/methods)
- `dart doc` command output
- API reference on [pub.dev](https://pub.dev/packages/core_utils)

## Quality Assurance

✅ **Dart Analyzer** - Zero errors or warnings  
✅ **Documentation** - 100% of public APIs documented  
✅ **Linting** - Complies with all `flutter_lints` rules  
✅ **Testing** - Ready for comprehensive test coverage  
✅ **Pub Ready** - Meets all pub.dev package requirements

## License

[MIT](LICENSE)
