import 'package:material_ui/material_ui.dart';

import '../../app/configs/colors.dart';

/// Code-native hero artwork: no stock imagery or invented project preview.
class DeveloperVisual extends StatelessWidget {
  const DeveloperVisual({super.key, required this.animation});

  final Animation<double> animation;

  @override
  Widget build(BuildContext context) {
    final reducedMotion = MediaQuery.disableAnimationsOf(context);
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        final progress = reducedMotion
            ? 1.0
            : Curves.easeOutCubic.transform(animation.value);
        return Opacity(
          opacity: progress,
          child: Transform.translate(
            offset: Offset(0, 24 * (1 - progress)),
            child: child,
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(right: 12, bottom: 12),
        decoration: BoxDecoration(
          color: AppColors.kDeepBlack,
          border: Border.all(color: AppColors.kBlack, width: 2),
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(color: AppColors.kSecondary, offset: Offset(12, 12)),
          ],
        ),
        child: DefaultTextStyle(
          style: const TextStyle(
            fontFamily: 'CascadiaCode',
            fontSize: 13,
            height: 1.7,
            color: AppColors.kPrimary,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    ...List.generate(
                      3,
                      (_) => Container(
                        width: 7,
                        height: 7,
                        margin: const EdgeInsets.only(right: 6),
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.kSecondary,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Expanded(child: Text('developer.stack')),
                  ],
                ),
              ),
              const Divider(height: 1, color: AppColors.grey700),
              const Padding(
                padding: EdgeInsets.fromLTRB(24, 24, 24, 28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ExcludeSemantics(
                      child: Text(
                        '</>',
                        style: TextStyle(
                          fontSize: 44,
                          height: 1.3,
                          fontWeight: FontWeight.w600,
                          color: AppColors.kSecondary,
                        ),
                      ),
                    ),
                    SizedBox(height: 12),
                    Text(
                      '// Mobile to backend',
                      style: TextStyle(color: AppColors.kSecondary),
                    ),
                    SizedBox(height: 16),
                    Text(
                      'Software engineering',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text('From mobile interfaces to backend APIs.'),
                    SizedBox(height: 24),
                    _StackArea(
                      label: '01 / CROSS-PLATFORM',
                      technologies: 'Flutter · Dart',
                    ),
                    _StackArea(
                      label: '02 / NATIVE ANDROID',
                      technologies: 'Kotlin · Jetpack Compose',
                    ),
                    _StackArea(
                      label: '03 / BACKEND',
                      technologies: 'Java · Spring Boot',
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StackArea extends StatelessWidget {
  const _StackArea({required this.label, required this.technologies});

  final String label;
  final String technologies;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: AppColors.grey700)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: AppColors.kSecondary,
              fontSize: 10,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 4),
          Text(technologies),
        ],
      ),
    );
  }
}
