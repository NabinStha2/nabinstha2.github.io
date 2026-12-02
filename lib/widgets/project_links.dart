import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/link.dart';

import '../app/configs/colors.dart';
import 'project_item.dart';

/// Shared external destinations for gallery cards, showcases, and details.
class ProjectLinks extends StatelessWidget {
  const ProjectLinks({super.key, required this.project, this.onDark = false});

  final ProjectItemData project;
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    final links = <({String label, String url, IconData icon})>[
      if (project.playStoreUrl.isNotEmpty)
        (
          label: 'Google Play',
          url: project.playStoreUrl,
          icon: Icons.shop_outlined,
        ),
      if (project.gitHubUrl.isNotEmpty)
        (label: 'GitHub', url: project.gitHubUrl, icon: Icons.code),
      if (project.webUrl.isNotEmpty)
        (label: 'Visit website', url: project.webUrl, icon: Icons.open_in_new),
    ];
    if (links.isEmpty) return const SizedBox.shrink();
    return Wrap(
      spacing: 12,
      runSpacing: 8,
      children: [
        for (final link in links)
          if (Uri.tryParse(link.url) case final uri?
              when uri.scheme == 'https' &&
                  uri.host.isNotEmpty &&
                  uri.userInfo.isEmpty)
            Link(
              uri: uri,
              target: LinkTarget.blank,
              builder: (context, followLink) => OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: onDark
                      ? AppColors.kSecondary
                      : AppColors.kBlack,
                  side: BorderSide(
                    color: onDark ? AppColors.grey600 : AppColors.grey700,
                  ),
                  minimumSize: const Size(0, 44),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  textStyle: const TextStyle(
                    fontFamily: 'CascadiaCode',
                    fontSize: 12,
                  ),
                ),
                onPressed: followLink,
                icon: Icon(link.icon, size: 16),
                label: Text(link.label),
              ),
            ),
      ],
    );
  }
}
