import 'package:flutter/material.dart';
import '../../app/configs/colors.dart';
import '../../app/route/routes.dart';
import '../../widgets/animated_text_slide_box_transition.dart';
import '../../widgets/project_links.dart';
import '../../widgets/project_screenshots.dart';
import '../../widgets/portfolio_widgets.dart';
import '../../widgets/project_item.dart';
import '../../widgets/scroll_reveal.dart';

part 'about_project.dart';

class ProjectDetailsScreen extends StatefulWidget {
  const ProjectDetailsScreen({super.key, required this.project});

  final ProjectItemData project;

  @override
  State<ProjectDetailsScreen> createState() => _ProjectDetailsScreenState();
}

class _ProjectDetailsScreenState extends State<ProjectDetailsScreen>
    with SingleTickerProviderStateMixin {
  late final _titleController = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  )..forward();
  final _aboutKey = GlobalKey();

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final padding = size.width < 768 ? 24.0 : size.width * 0.1;
    return Scaffold(
      backgroundColor: AppColors.kPrimary,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: AppColors.kPrimary,
        surfaceTintColor: Colors.transparent,
        title: Text(
          widget.project.title,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          maxLines: 2,
        ),
        actions: [
          IconButton(
            tooltip: 'Close project',
            onPressed: () {
              if (Navigator.canPop(context)) {
                Navigator.pop(context);
              } else {
                Navigator.pushReplacementNamed(context, Routes.projects);
              }
            },
            icon: const Icon(Icons.close),
          ),
          const SizedBox(width: 20),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              constraints: BoxConstraints(
                minHeight: (size.height * 0.65).clamp(380, 680),
              ),
              padding: EdgeInsets.symmetric(horizontal: padding, vertical: 54),
              child: Column(
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Image.asset(
                        'assets/images/circle.png',
                        width: 200,
                        height: 200,
                        color: AppColors.kSecondary,
                        excludeFromSemantics: true,
                      ),
                      AnimatedTextSlideBoxTransition(
                        controller: _titleController,
                        text: widget.project.title,
                        coverColor: AppColors.kPrimary,
                        textAlign: TextAlign.center,
                        textStyle: TextStyle(
                          fontFamily: 'CascadiaCode',
                          fontSize: size.width < 768 ? 32 : 56,
                          fontWeight: FontWeight.w600,
                          height: 1.35,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                  if (widget.project.projectAssets.isNotEmpty) ...[
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 800),
                      child: ProjectScreenshots(
                        project: widget.project,
                        height: size.width < 768 ? 300 : 440,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                        'Google Play previews · Select an image to enlarge',
                        textAlign: TextAlign.center,
                        style:
                            TextStyle(color: AppColors.grey700, fontSize: 12)),
                    const SizedBox(height: 16),
                  ],
                  IconButton(
                    tooltip: 'About this project',
                    onPressed: () => Scrollable.ensureVisible(
                      _aboutKey.currentContext!,
                      duration: const Duration(milliseconds: 500),
                    ),
                    icon: const Icon(Icons.arrow_downward),
                  ),
                ],
              ),
            ),
            Padding(
              key: _aboutKey,
              padding: EdgeInsets.fromLTRB(padding, 40, padding, 100),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1100),
                  child: ScrollReveal(
                    builder: (context, controller) => Aboutproject(
                      controller: controller,
                      projectData: widget.project,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
