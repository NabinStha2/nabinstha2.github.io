import 'package:material_ui/material_ui.dart';
import 'package:my_portfolio/screens/experience/experience_list_page.dart';
import 'package:my_portfolio/screens/experience/experience_title_page.dart';
import 'package:my_portfolio/screens/wrapper.dart';

import '../home/animated_footer.dart';

class ExperienceScreen extends StatefulWidget {
  const ExperienceScreen({super.key});

  @override
  State<ExperienceScreen> createState() => _ExperienceScreenState();
}

class _ExperienceScreenState extends State<ExperienceScreen> {
  List<Widget> mainPages = [];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    mainPages = [
      const ExperienceTitlePage(),
      const ExperienceListPage(),
      const AnimatedFooter(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Wrapper(
      page: ListView(
        physics: const ClampingScrollPhysics(),
        children: mainPages,
      ),
    );
  }
}
