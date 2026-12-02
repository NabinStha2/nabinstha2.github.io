import 'package:material_ui/material_ui.dart';

import '../../app/configs/colors.dart';
import '../../app/configs/data.dart';
import '../../app/configs/motion.dart';
import '../../app/route/routes.dart';
import '../../utils/portfolio_actions.dart';
import '../../widgets/animated_text_slide_box_transition.dart';
import '../../widgets/portfolio_widgets.dart';
import '../../widgets/project_item.dart';
import '../../widgets/project_links.dart';
import '../../widgets/project_screenshots.dart';
import '../../widgets/scroll_reveal.dart';
import 'project_case_study.dart';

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
    duration: PortfolioMotion.reveal,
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
            tooltip: 'Copy project link',
            onPressed: () =>
                PortfolioActions.shareProject(context, widget.project.title),
            icon: const Icon(Icons.link),
          ),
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
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 720),
                    child: Text(
                      widget.project.subtitle,
                      textAlign: TextAlign.center,
                      style: portfolioBodyStyle,
                    ),
                  ),
                  const SizedBox(height: 24),
                  ProjectLinks(project: widget.project),
                  if (widget.project.caseStudy != null) ...[
                    const SizedBox(height: 16),
                    OutlinedButton.icon(
                      onPressed: () {
                        final target = _aboutKey.currentContext;
                        if (target != null) {
                          Scrollable.ensureVisible(
                            target,
                            duration: PortfolioMotion.scroll(context),
                          );
                        }
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.kBlack,
                      ),
                      icon: const Icon(Icons.article_outlined, size: 18),
                      label: const Text('Read project walkthrough'),
                    ),
                  ],
                  const SizedBox(height: 24),
                  if (widget.project.projectAssets.isNotEmpty) ...[
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 800),
                      child: ProjectScreenshots(
                        project: widget.project,
                        height: size.width < 768 ? 300 : 440,
                        showCaptions: true,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Google Play previews · Select an image to enlarge',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AppColors.grey700, fontSize: 12),
                    ),
                    const SizedBox(height: 16),
                  ],
                  IconButton(
                    tooltip: 'About this project',
                    onPressed: () => Scrollable.ensureVisible(
                      _aboutKey.currentContext!,
                      duration: PortfolioMotion.scroll(context),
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
            Container(
              width: double.infinity,
              color: AppColors.kSecondary,
              padding: EdgeInsets.symmetric(horizontal: padding, vertical: 40),
              child: Wrap(
                spacing: 20,
                runSpacing: 16,
                alignment: WrapAlignment.spaceBetween,
                children: [
                  TextButton.icon(
                    onPressed: () => PortfolioActions.email(
                      context,
                      subject: 'Let’s talk about ${widget.project.title}',
                    ),
                    icon: const Icon(Icons.mail_outline),
                    label: const Text('Discuss this project'),
                  ),
                  TextButton.icon(
                    onPressed: () => PortfolioActions.resume(context),
                    icon: const Icon(Icons.description_outlined),
                    label: const Text('Read my resume'),
                  ),
                  TextButton.icon(
                    onPressed: () => Navigator.pushReplacementNamed(
                      context,
                      Routes.projects,
                    ),
                    icon: const Icon(Icons.grid_view_outlined),
                    label: const Text('All projects'),
                  ),
                  TextButton.icon(
                    onPressed: () {
                      final index = Data.projects.indexWhere(
                        (item) => item.title == widget.project.title,
                      );
                      Navigator.pushReplacementNamed(
                        context,
                        Routes.projectDetails,
                        arguments:
                            Data.projects[(index + 1) % Data.projects.length],
                      );
                    },
                    icon: const Icon(Icons.arrow_forward),
                    label: const Text('Next project'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
