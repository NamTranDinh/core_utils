import 'package:flutter/widgets.dart';

/// Helpers for animating a [ScrollController].
class ScrollUtils {
  ScrollUtils._();

  static const _defaultDuration = Duration(milliseconds: 350);
  static const _defaultCurve = Curves.easeOut;

  static Future<void> toTop(
    ScrollController controller, {
    Duration duration = _defaultDuration,
    Curve curve = _defaultCurve,
  }) =>
      _animate(controller, 0, duration, curve);

  static Future<void> toBottom(
    ScrollController controller, {
    Duration duration = _defaultDuration,
    Curve curve = _defaultCurve,
  }) =>
      _animate(controller, controller.position.maxScrollExtent, duration, curve);

  static Future<void> toPosition(
    ScrollController controller,
    double position, {
    Duration duration = _defaultDuration,
    Curve curve = _defaultCurve,
  }) {
    if (!controller.hasClients) return Future.value();
    final clamped = position.clamp(0.0, controller.position.maxScrollExtent);
    return _animate(controller, clamped, duration, curve);
  }

  static Future<void> _animate(
    ScrollController controller,
    double offset,
    Duration duration,
    Curve curve,
  ) {
    if (!controller.hasClients) return Future.value();
    return controller.animateTo(offset, duration: duration, curve: curve);
  }
}
