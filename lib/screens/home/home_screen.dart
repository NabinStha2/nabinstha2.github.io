import 'package:flutter/material.dart';
import 'package:my_portfolio/app/extensions/context_ex.dart';
import 'package:my_portfolio/screens/home/animated_footer.dart';
import 'package:my_portfolio/screens/home/projects_showcase.dart';
import 'package:my_portfolio/screens/wrapper.dart';

import '../../app/configs/dimensions.dart';
import 'introduction_page.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  final _scrollController = ScrollController();
  List<Widget> mainPages = [];
  final _key = GlobalKey();

  void _onTapSeeMyWorks() {
    _scrollController.animateTo(
      context.screenHeight,
      duration: duration500,
      curve: Curves.easeInOut,
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    mainPages = [
      IntroductionPage(
        onTapSeeMyWorks: _onTapSeeMyWorks,
      ),
      const ProjectsShowcase(),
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
