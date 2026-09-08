import 'package:flutter/material.dart';

import '../app/configs/colors.dart';
import 'project_item.dart';

/// Locally bundled Google Play listing imagery, shown without cropping.
class ProjectScreenshots extends StatelessWidget {
  const ProjectScreenshots(
      {super.key, required this.project, this.height = 200});

  final ProjectItemData project;
  final double height;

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
              Flexible(
                child: InteractiveViewer(
                  minScale: 1,
                  maxScale: 3,
                  child: Image.asset(asset,
                      fit: BoxFit.contain,
                      semanticLabel:
                          '${project.title} store screenshot ${index + 1}'),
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
    return SizedBox(
      height: height,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for (final entry in project.projectAssets.take(2).indexed)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: Tooltip(
                  message:
                      'Enlarge ${project.title} screenshot ${entry.$1 + 1}',
                  child: Material(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(8),
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: () => _expand(context, entry.$2, entry.$1),
                      child: Image.asset(
                        entry.$2,
                        width: double.infinity,
                        height: height,
                        fit: BoxFit.contain,
                        semanticLabel:
                            '${project.title} store screenshot ${entry.$1 + 1}',
                        errorBuilder: (context, error, stackTrace) =>
                            const Center(
                          child: Icon(Icons.image_not_supported_outlined,
                              color: AppColors.grey600),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
