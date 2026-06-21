import 'package:url_launcher/url_launcher.dart';

/// Wraps [url_launcher] for common actions (call, sms, mail, open URL).
class LauncherUtils {
  LauncherUtils._();

  /// Initiates a phone call to [phoneNumber].
  /// Throws if the platform cannot handle the `tel:` scheme.
  static Future<bool> call(String phoneNumber) =>
      _launch(Uri(scheme: 'tel', path: phoneNumber));

  /// Opens the SMS composer for [phoneNumber], optionally pre-filling [body].
  static Future<bool> sms(String phoneNumber, {String? body}) => _launch(
        Uri(
          scheme: 'sms',
          path: phoneNumber,
          queryParameters: body == null ? null : {'body': body},
        ),
      );

  /// Opens the default mail client.
  static Future<bool> mail(
    String address, {
    String? subject,
    String? body,
  }) =>
      _launch(
        Uri(
          scheme: 'mailto',
          path: address,
          queryParameters: {
            if (subject case final s) 'subject': s,
            if (body case final b) 'body': b,
          },
        ),
      );

  /// Opens [url] in an external browser (or in-app webview if [external] is false).
  static Future<bool> openUrl(String url, {bool external = true}) {
    final uri = Uri.parse(url);
    return launchUrl(
      uri,
      mode: external
          ? LaunchMode.externalApplication
          : LaunchMode.inAppBrowserView,
    );
  }

  static Future<bool> _launch(Uri uri) async {
    if (!await canLaunchUrl(uri)) return false;
    return launchUrl(uri);
  }
}
