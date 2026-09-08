import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../app/configs/portfolio_data.dart';

abstract final class PortfolioActions {
  static Future<void> open(BuildContext context, Uri uri) async {
    try {
      final opened = await launchUrl(uri, webOnlyWindowName: '_blank');
      if (!opened && context.mounted) _showError(context);
    } catch (_) {
      if (context.mounted) _showError(context);
    }
  }

  static void email(BuildContext context) {
    open(context, Uri(scheme: 'mailto', path: PortfolioData.profile.email));
  }

  static void resume(BuildContext context) {
    if (kIsWeb) {
      open(context, Uri.base.resolve(PortfolioData.resumeAssetPath));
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
