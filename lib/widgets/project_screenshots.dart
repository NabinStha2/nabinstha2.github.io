import 'package:material_ui/material_ui.dart';

import '../app/configs/colors.dart';
import 'project_item.dart';

/// Locally bundled Google Play listing imagery, shown without cropping.
class ProjectScreenshots extends StatelessWidget {
  const ProjectScreenshots({
    super.key,
    required this.project,
    this.height = 200,
    this.showCaptions = false,
  });

  final ProjectItemData project;
  final double height;
  final bool showCaptions;

  String _caption(int index) => index < project.screenshotCaptions.length
      ? project.screenshotCaptions[index]
      : '${project.title} · Google Play preview ${index + 1}';

  void _expand(BuildContext context, String asset, int index) {
    showDialog<void>(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: AppColors.kPrimary,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 850),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: IconButton(
                  tooltip: 'Close screenshot',
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close),
                ),
              ),
              if (showCaptions)
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
                  child: Text(
                    _caption(index),
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 14, height: 1.6),
                  ),
                ),
              Flexible(
                child: InteractiveViewer(
                  minScale: 1,
                  maxScale: 3,
                  child: Image.asset(
                    asset,
                    fit: BoxFit.contain,
                    semanticLabel:
                        '${project.title} store screenshot ${index + 1}',
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (project.projectAssets.isEmpty) return const SizedBox.shrink();
    if (showCaptions) {
      return LayoutBuilder(
        builder: (context, constraints) {
          final stacked =
              constraints.maxWidth < 560 ||
              MediaQuery.textScalerOf(context).scale(1) > 1.3;
          final previews = [
            for (final entry in project.projectAssets.take(2).indexed)
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _thumbnail(context, entry.$2, entry.$1),
                  const SizedBox(height: 12),
                  Text(
                    _caption(entry.$1),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 13,
                      height: 1.6,
                      color: AppColors.grey700,
                    ),
                  ),
                ],
              ),
          ];
          if (stacked) {
            return Column(
              children: [
                for (final preview in previews)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 24),
                    child: preview,
                  ),
              ],
            );
          }
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final preview in previews)
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: preview,
                  ),
                ),
            ],
          );
        },
      );
    }
    return SizedBox(
      height: height,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for (final entry in project.projectAssets.take(2).indexed)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: _thumbnail(context, entry.$2, entry.$1),
              ),
            ),
        ],
      ),
    );
  }

  Widget _thumbnail(BuildContext context, String asset, int index) => SizedBox(
    height: height,
    child: Tooltip(
      message: 'Enlarge ${project.title} screenshot ${index + 1}',
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(8),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => _expand(context, asset, index),
          child: Image.asset(
            asset,
            width: double.infinity,
            height: height,
            fit: BoxFit.contain,
            semanticLabel: _caption(index),
            errorBuilder: (context, error, stackTrace) => const Center(
              child: Icon(
                Icons.image_not_supported_outlined,
                color: AppColors.grey600,
              ),
            ),
          ),
        ),
      ),
    ),
  );
}
