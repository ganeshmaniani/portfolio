import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

/// Utility helpers for launching external links, emails, and phone calls safely.
abstract final class UrlHelper {
  static Future<bool> openUrl(
    String rawUrl, {
    BuildContext? context,
  }) async {
    final uri = Uri.tryParse(rawUrl);
    if (uri == null) return false;

    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.platformDefault,
      );
      if (!launched && context != null && context.mounted) {
        _showErrorSnackBar(context, 'Could not open $rawUrl');
      }
      return launched;
    } catch (_) {
      if (context != null && context.mounted) {
        _showErrorSnackBar(context, 'Unable to open link right now.');
      }
      return false;
    }
  }

  static Future<bool> openEmail({
    required String email,
    String? subject,
    String? body,
    BuildContext? context,
  }) {
    final queryParams = <String, String>{};
    if (subject != null && subject.isNotEmpty) queryParams['subject'] = subject;
    if (body != null && body.isNotEmpty) queryParams['body'] = body;

    final uri = Uri(
      scheme: 'mailto',
      path: email,
      query: queryParams.isEmpty
          ? null
          : queryParams.entries
              .map((e) =>
                  '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}')
              .join('&'),
    );
    return openUrl(uri.toString(), context: context);
  }

  static Future<bool> callPhone(String phone, {BuildContext? context}) {
    final normalized = phone.replaceAll(RegExp(r'[^0-9+]'), '');
    return openUrl('tel:$normalized', context: context);
  }

  static void _showErrorSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }
}
