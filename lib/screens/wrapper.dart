import 'package:flutter/material.dart';
import 'package:my_portfolio/app/extensions/extensions.dart';

import '../app/configs/colors.dart';
import '../app/configs/dimensions.dart';
import '../app/configs/states.dart';
import '../app/configs/text.dart';
import '../app/route/routes.dart';
import '../widgets/animated_app_bar.dart';
import '../widgets/custom_page_transition.dart';
import '../widgets/logo.dart';
import '../widgets/menu_button.dart';
import '../widgets/responsive_builder.dart';
import 'menu/menu_page.dart';

class Wrapper extends StatefulWidget {
  const Wrapper({super.key, required this.page});

  final Widget page;

  @override
  State<Wrapper> createState() => _WrapperState();
}

class _WrapperState extends State<Wrapper> with TickerProviderStateMixin {
  int sectors = 10;
  double screenWidth = s0;
  double sectorWidth = s0;

  final GlobalKey _globalKey = GlobalKey();

  late AnimationController _menuController;
  late AnimationController _menuButtonController;
  late AnimationController _loadingController;
  late AnimationController _appBarController;

  final List<Interval> _itemSlideIntervals = [];

  Duration get staggeredDuration => duration50;

  Duration get itemSlideDuration => duration1000;

  Duration get labelDuration => duration1000;

  Duration get slideDuration =>
      staggeredDuration +
      (staggeredDuration * sectors) +
      itemSlideDuration +
      duration200;

  void createStaggeredIntervals() {
    for (int i = 0; i < sectors; i++) {
      final Duration start = staggeredDuration + (staggeredDuration * i);
      final Duration end = start + itemSlideDuration;
      _itemSlideIntervals.add(
        Interval(
          start.inMilliseconds / slideDuration.inMilliseconds,
          end.inMilliseconds / slideDuration.inMilliseconds,
        ),
      );
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    createStaggeredIntervals();

    _menuController = AnimationController(
      vsync: this,
      duration: duration500,
    );
    _menuButtonController = AnimationController(
      vsync: this,
      duration: duration300,
    );
    _loadingController = AnimationController(
      vsync: this,
      duration: slideDuration,
    );
    _appBarController = AnimationController(
      vsync: this,
      duration: duration300,
    );
    screenWidth = context.screenWidth;
    sectorWidth = screenWidth / sectors;
  }

  @override
  void dispose() {
    _menuController.dispose();
    _menuButtonController.dispose();
    _loadingController.dispose();
    _appBarController.dispose();
    super.dispose();
  }

  void onMenuTapped() {
    isDrawerOpen.value = !(isDrawerOpen.value);
    if (isDrawerOpen.value) {
      _menuController.forward();
    } else {
      _menuController.reverse();
    }
  }

  void _handleNavigation(String routeName) {
    _menuController.reverse().then((value) {
      if (_menuController.status == AnimationStatus.dismissed) {
        _loadingController.forward();
        _appBarController.forward();
        isDrawerOpen.value = !(isDrawerOpen.value);
        _menuButtonController.reset();
        navigate(routeName);
      }
    });
  }

  void navigate(String routeName) {
    _loadingController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        Navigator.pushNamed(
          context,
          routeName,
        );
      }
    });
  }

  void navigateToHomePage() {
    _loadingController.forward();
    navigate(Routes.home);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _globalKey,
      backgroundColor: AppColors.kPrimary,
      extendBodyBehindAppBar: true,
      appBar: AnimatedAppBar(
        animation: _appBarController.view,
        appBar: AppBar(
          leadingWidth: ResponsiveBuilder.getSize(
              context: context, mobileSize: s40, desktopSize: s70),
          leading: Logo(
            onTap: navigateToHomePage,
          ),
          actions: [
            ValueListenableBuilder(
              valueListenable: isDrawerOpen,
              builder: (context, value, child) => MenuButton(
                onPressed: onMenuTapped,
                hasMenuTapped: isDrawerOpen.value,
                menuButtonController: _menuButtonController,
              ),
            ),
            horizontalSpaceLarge,
          ],
        ),
      ),
      body: Stack(
        alignment: Alignment.topLeft,
        fit: StackFit.loose,
        children: [
          widget.page,
          MenuPage(
            onMenuItemTapped: (index) => _handleNavigation(ksMenu[index].route),
            animation: _menuController.view,
          ),
          Row(
            children: <Widget>[
              ...List.generate(
                sectors,
                (index) => CustomPageTransition(
                  startController: _loadingController,
                  height: context.screenHeight,
                  width: sectorWidth,
                  boxColor: AppColors.kBlack,
                  coverColor: AppColors.kPrimary,
                  index: index,
                  slideInterval: _itemSlideIntervals[index],
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
