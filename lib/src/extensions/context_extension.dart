import 'package:flutter/material.dart';

/// Convenient accessors for theme, media query, and keyboard state on [BuildContext].
extension ContextExtension on BuildContext {
  /// Gets the current [ThemeData].
  ThemeData get theme => Theme.of(this);

  /// Gets the current [TextTheme].
  TextTheme get textTheme => Theme.of(this).textTheme;

  /// Gets the current [ColorScheme].
  ColorScheme get colorScheme => Theme.of(this).colorScheme;

  /// Whether dark mode is currently enabled.
  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;

  /// Gets the system brightness setting.
  Brightness get platformBrightness => MediaQuery.platformBrightnessOf(this);

  /// Gets the current [MediaQueryData].
  MediaQueryData get mediaQuery => MediaQuery.of(this);

  /// Gets the screen size as a [Size].
  Size get screenSize => MediaQuery.sizeOf(this);

  /// Gets the screen height in logical pixels.
  double get screenHeight => MediaQuery.sizeOf(this).height;

  /// Gets the screen width in logical pixels.
  double get screenWidth => MediaQuery.sizeOf(this).width;

  /// Gets the view insets (e.g., keyboard height).
  EdgeInsets get viewInsets => MediaQuery.viewInsetsOf(this);

  /// Gets the view padding (e.g., safe area).
  EdgeInsets get viewPadding => MediaQuery.viewPaddingOf(this);

  /// Whether the soft keyboard is currently visible.
  bool get isKeyboardOpen => MediaQuery.viewInsetsOf(this).bottom > 0;

  /// Gets the text scale factor.
  TextScaler get textScaler => MediaQuery.textScalerOf(this);

  /// Calculates a fraction of the screen width.
  /// 
  /// Example: `context.widthFraction(0.5)` returns half the screen width.
  double widthFraction(double factor) => screenWidth * factor;

  /// Calculates a fraction of the screen height.
  /// 
  /// Example: `context.heightFraction(0.3)` returns 30% of the screen height.
  double heightFraction(double factor) => screenHeight * factor;

  /// Dismisses the soft keyboard.
  void hideKeyboard() {
    final currentFocus = FocusScope.of(this);
    if (!currentFocus.hasPrimaryFocus && currentFocus.focusedChild != null) {
      currentFocus.focusedChild?.unfocus();
    } else {
      FocusManager.instance.primaryFocus?.unfocus();
    }
  }
}
