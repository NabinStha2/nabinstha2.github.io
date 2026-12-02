import 'package:material_ui/material_ui.dart';
import 'package:my_portfolio/screens/projects/project_title_page.dart';

import '../wrapper.dart';
import '../home/animated_footer.dart';
import 'project_list_page.dart';

class ProjectScreen extends StatefulWidget {
  const ProjectScreen({super.key});

  @override
  State<ProjectScreen> createState() => _ProjectScreenState();
}

class _ProjectScreenState extends State<ProjectScreen> {
  final _scrollController = ScrollController();
  List<Widget> mainPages = [];
  final _key = GlobalKey();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    mainPages = [
      const ProjectTitlePage(),
      const ProjectListPage(),
      const AnimatedFooter(),
    ];
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Wrapper(
      page: ListView(
        key: _key,
        controller: _scrollController,
        physics: const ClampingScrollPhysics(),
        children: mainPages,
      ),
    );
  }
}
