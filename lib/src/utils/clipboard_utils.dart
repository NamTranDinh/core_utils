import 'package:flutter/services.dart';

/// Convenience wrapper around the system clipboard.
class ClipboardUtils {
  ClipboardUtils._();

  /// Copies [text] to the system clipboard.
  static Future<void> copy(String text) =>
      Clipboard.setData(ClipboardData(text: text));

  /// Returns the current plain-text clipboard content, or `null` if empty.
  static Future<String?> paste() async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    return data?.text;
  }
}
