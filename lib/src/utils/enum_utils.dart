/// Helper class for Enum operations.
class EnumUtils {
  EnumUtils._();

  /// Finds an enum value from [values] by [name], returns [defaultValue] if not found.
  static T byName<T extends Enum>(
    String name,
    List<T> values,
    T defaultValue, {
    bool ignoreCase = false,
  }) {
    for (final v in values) {
      final match = ignoreCase
          ? v.name.toLowerCase() == name.toLowerCase()
          : v.name == name;
      if (match) return v;
    }
    return defaultValue;
  }

  /// Checks whether [name] is a valid value of [values].
  static bool isValidName(
    String name,
    List<Enum> values, {
    bool ignoreCase = false,
  }) =>
      values.any(
        (v) => ignoreCase
            ? v.name.toLowerCase() == name.toLowerCase()
            : v.name == name,
      );

  /// Builds a `name -> enum` map from [values].
  static Map<String, T> asNameMap<T extends Enum>(List<T> values) =>
      {for (final v in values) v.name: v};
}
