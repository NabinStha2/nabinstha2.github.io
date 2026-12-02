import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import '../app/configs/portfolio_data.dart';
import 'browser_base_stub.dart'
    if (dart.library.js_interop) 'browser_base_web.dart';

abstract final class PortfolioActions {
  static Uri get textProfileUri => deploymentBaseUri.resolve('profile.html');

  static Future<void> open(BuildContext context, Uri uri) async {
    if (!allowsDestination(uri, base: deploymentBaseUri)) {
      _showError(context);
      return;
    }
    try {
      final opened = await launchUrl(uri, webOnlyWindowName: '_blank');
      if (!opened && context.mounted) _showError(context);
    } catch (_) {
      if (context.mounted) _showError(context);
    }
  }

  static bool allowsDestination(Uri uri, {required Uri base}) {
    if (uri.userInfo.isNotEmpty) return false;
    if (uri.scheme == 'https') return uri.host.isNotEmpty;
    if (uri.scheme == 'mailto' || uri.scheme == 'tel') {
      return !uri.hasAuthority && uri.path.isNotEmpty;
    }
    return uri.scheme == 'http' &&
        base.scheme == 'http' &&
        uri.host.isNotEmpty &&
        uri.origin == base.origin;
  }

  static void email(BuildContext context, {String? subject}) {
    open(
      context,
      Uri(
        scheme: 'mailto',
        path: PortfolioData.profile.email,
        query: subject == null
            ? null
            : 'subject=${Uri.encodeComponent(subject)}',
      ),
    );
  }

  static Future<void> copy(
    BuildContext context,
    String value, {
    required String label,
  }) async {
    try {
      await Clipboard.setData(ClipboardData(text: value));
      if (context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('$label copied.')));
      }
    } catch (_) {
      if (context.mounted) _showError(context);
    }
  }

  static void shareProject(BuildContext context, String title) {
    final path = 'project_details/${Uri.encodeComponent(title)}';
    copy(
      context,
      deploymentBaseUri.resolve(path).toString(),
      label: 'Project link',
    );
  }

  static void resume(BuildContext context) {
    if (kIsWeb) {
      open(context, deploymentBaseUri.resolve(PortfolioData.resumeAssetPath));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('The resume PDF is available on the web portfolio.'),
        ),
      );
    }
  }

  static void _showError(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('This link could not be opened.')),
    );
  }
}
