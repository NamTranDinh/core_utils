import 'package:flutter/material.dart';

/// Wrappers around the Material date/year pickers with sensible defaults.
class PickerUtils {
  PickerUtils._();

  /// Opens a date picker. Returns the picked [DateTime] or `null` if cancelled.
  static Future<DateTime?> pickDate({
    required BuildContext context,
    DateTime? initialDate,
    DateTime? firstDate,
    DateTime? lastDate,
    Locale? locale,
    String? fieldLabelText,
    String? fieldHintText,
    String? errorInvalidText,
    String? errorFormatText,
  }) {
    final now = DateTime.now();
    return showDatePicker(
      context: context,
      initialDate: initialDate ?? now,
      firstDate: firstDate ?? DateTime(now.year - 100),
      lastDate: lastDate ?? DateTime(now.year + 100),
      locale: locale,
      keyboardType: TextInputType.datetime,
      fieldLabelText: fieldLabelText,
      fieldHintText: fieldHintText,
      errorInvalidText: errorInvalidText,
      errorFormatText: errorFormatText,
    );
  }

  /// Opens a year picker dialog. Calls [onChanged] with the picked date.
  static Future<void> pickYear({
    required BuildContext context,
    required DateTime selectedDate,
    required ValueChanged<DateTime> onChanged,
    String? title,
    DateTime? firstDate,
    DateTime? lastDate,
  }) {
    final now = DateTime.now();
    return showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: title == null ? null : Text(title),
        content: SizedBox(
          width: 300,
          height: 300,
          child: YearPicker(
            firstDate: firstDate ?? DateTime(now.year - 100),
            lastDate: lastDate ?? DateTime(now.year + 1),
            selectedDate: selectedDate,
            onChanged: (date) {
              onChanged(date);
              Navigator.of(ctx).pop();
            },
          ),
        ),
      ),
    );
  }
}
