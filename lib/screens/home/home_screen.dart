import 'package:material_ui/material_ui.dart';

import '../../app/configs/motion.dart';
import '../wrapper.dart';
import 'animated_footer.dart';
import 'introduction_page.dart';
import 'projects_showcase.dart';
import 'experience_preview.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _scrollController = ScrollController();
  final _projectsKey = GlobalKey();

  void _showProjects() {
    final target = _projectsKey.currentContext;
    if (target == null) return;
    Scrollable.ensureVisible(
      target,
      duration: PortfolioMotion.scroll(context),
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Wrapper(
      page: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          children: [
            // Keep section animations from repainting the whole scroll view.
            RepaintBoundary(
              child: IntroductionPage(onTapSeeMyWorks: _showProjects),
            ),
            RepaintBoundary(child: ProjectsShowcase(key: _projectsKey)),
            const RepaintBoundary(child: ExperiencePreview()),
            const RepaintBoundary(child: AnimatedFooter()),
          ],
        ),
      ),
    );
  }
}
