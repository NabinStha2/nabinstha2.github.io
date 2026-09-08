import 'package:flutter/material.dart';
import '../../widgets/animated_page_title.dart';

class ProjectTitlePage extends StatelessWidget {
  const ProjectTitlePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const AnimatedPageTitle(title: 'Browse My Projects');
  }
}
