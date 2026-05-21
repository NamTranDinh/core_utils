# core_utils

A reusable collection of Dart extensions, helpers, validators and utilities for Flutter applications. Designed to accelerate development and promote consistency across projects.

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

## Modules

| Module | Description |
| --- | --- |
| `extensions/` | Extensions on `BuildContext`, `String`, `DateTime`, `Iterable`, `Map`, `num`, `File` |
| `utils/` | `ColorUtils`, `DateTimeUtils`, `DurationUtils`, `StringUtils`, `IterableUtils`, `EnumUtils`, `ParseUtils`, `LauncherUtils`, `ScrollUtils`, `PickerUtils`, `ImageUtils`, `ClipboardUtils` |
| `validators/` | `AppValidator` (email, url, phone, date, strong password) |
| `enums/` | `FileType`, `DataSourceType`, `NetworkSpeedType` |
| `storage/` | `LocalStorage` (SharedPreferences), `SecureStorage` (flutter_secure_storage) |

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

## License

[MIT](LICENSE)
