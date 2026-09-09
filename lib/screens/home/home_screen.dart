import 'package:flutter/material.dart';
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
      duration: MediaQuery.disableAnimationsOf(context)
          ? Duration.zero
          : const Duration(milliseconds: 650),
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
            IntroductionPage(onTapSeeMyWorks: _showProjects),
            ProjectsShowcase(key: _projectsKey),
            const ExperiencePreview(),
            const AnimatedFooter(),
          ],
        ),
      ),
    );
  }
}
