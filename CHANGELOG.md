## 0.1.0

Major refactor to publish on pub.dev. Requires Flutter `3.35.0+` / Dart `3.9+`.

### Breaking changes

- Restructured into focused modules: `extensions/`, `utils/`, `validators/`, `enums/`, `storage/`.
- Removed `flutter_bloc` integration (`BaseCubitState`, `safeEmit`) — moved out of scope for this package.
- Removed `FlutterToast` / `FToast` (was a copy of the `fluttertoast` package). Use `fluttertoast` or `ScaffoldMessenger` directly.
- Removed `SortUtils` (use Dart's built-in `List.sort`).
- Removed `HexUtils` (use `package:convert` if needed).
- Removed Vietnamese-hardcoded helpers (`copyPhoneExtension`, `copyMailExtension`, default `vi` locale in date pickers). Replaced by generic `ClipboardUtils` and `PickerUtils` with parameterised locale.
- Renamed: `BaseLocalStorage` → `LocalStorage`, `BaseSecureStorage` → `SecureStorage`, `EnumTypeFile` → `FileType`, `EnumDataSourceType` → `DataSourceType`, `EnumNetworkSpeedType` → `NetworkSpeedType`.
- Renamed extensions and several methods for clarity (e.g. `toFirstCapital` → `toTitleCase`, `widthDevice` → `screenWidth`, `dynamicWidth` → `widthFraction`).
- `removeDiacritics` now actually removes Vietnamese diacritics (the previous version stripped all non-ASCII characters).
- `BaseHelper` split into: `ClipboardUtils`, `DurationUtils`, `ImageUtils`, `LauncherUtils`, `ParseUtils`, `PickerUtils`, `ScrollUtils`, and `ColorUtils.swatch`.
- Removed unused dependencies: `dio`, `http`, `mime`, `path_provider`, `file_picker`, `flutter_animate`.

### Added

- `DateFormats` class: centralised `intl` patterns (date-only, time-only, date+time, ISO 8601) plus `commonDateOnly` / `commonDateTime` lists used by validators.
- `AppValidator.isValidDate` now supports multi-format input (auto-detects `dd/MM/yyyy`, `dd-MM-yyyy`, `yyyy-MM-dd`, `MM/dd/yyyy`, …) and rejects impossible calendar dates such as `31/02/2025`. Accepts an explicit `format` parameter.
- `AppValidator.isValidDateTime` for date-time strings (ISO 8601 + common patterns).
- `DateTimeExtension`: `isToday`, `isYesterday`, `isTomorrow`, `isWeekend`, `startOfDay`, `endOfDay`, `startOfMonth`, `endOfMonth`, `daysBetween`, `format`.
- `IntExtension`: `milliseconds`/`seconds`/`minutes`/`hours`/`days` Duration helpers, `isHttpSuccess`.
- `NumExtension.isBetween`.
- `StringExtension`: `mask`, `chunk`, `isNumeric`, `nullIfEmpty`, `capitalizeFirst`.
- `IterableExtension`: `firstOrNull`, `lastOrNull`, `firstWhereOrNull`, `groupBy`, `distinctBy`.
- `AppValidator.isStrongPassword`.
- `ClipboardUtils.copy` / `paste`.
- `LauncherUtils.openUrl` plus generic `sms` body / `mail` subject+body support.
- `LocalStorage`: synchronous `getValue` (matches `SharedPreferences`), `keys` getter, `List<String>` support.

### Internal

- Switched to `flutter_lints` analyzer rules.
- Removed deprecated `Color.value` usage.
- Dropped `Random()` for `Random.secure()` where applicable.
