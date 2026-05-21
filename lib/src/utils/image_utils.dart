import 'dart:async';

import 'package:flutter/widgets.dart';

/// Helpers for working with images and widget measurements.
class ImageUtils {
  ImageUtils._();

  /// Returns the rendered size of a widget identified by [key].
  static Size sizeOfKey(GlobalKey key) {
    final box = key.currentContext?.findRenderObject() as RenderBox?;
    return box?.size ?? Size.zero;
  }

  /// Resolves the intrinsic dimensions of a network image.
  static Future<Size> networkImageSize(String url) {
    final completer = Completer<Size>();
    final stream = Image.network(url).image.resolve(ImageConfiguration.empty);
    late ImageStreamListener listener;
    listener = ImageStreamListener(
      (info, _) {
        stream.removeListener(listener);
        completer.complete(
          Size(info.image.width.toDouble(), info.image.height.toDouble()),
        );
      },
      onError: (error, stack) {
        stream.removeListener(listener);
        completer.completeError(error, stack);
      },
    );
    stream.addListener(listener);
    return completer.future;
  }
}
