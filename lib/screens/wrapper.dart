import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../app/configs/colors.dart';
import '../app/configs/motion.dart';
import '../app/configs/text.dart';
import '../app/route/routes.dart';
import '../widgets/animated_app_bar.dart';
import '../widgets/custom_page_transition.dart';
import '../widgets/logo.dart';
import '../widgets/menu_button.dart';
import '../utils/portfolio_actions.dart';
import 'menu/menu_page.dart';

class Wrapper extends StatefulWidget {
  const Wrapper({super.key, required this.page});

  final Widget page;

  @override
  State<Wrapper> createState() => _WrapperState();
}

class _WrapperState extends State<Wrapper> with TickerProviderStateMixin {
  static const _sectors = 10;
  late final _menuController = AnimationController(
    vsync: this,
    duration: PortfolioMotion.menu,
  );
  late final _menuButtonController = AnimationController(
    vsync: this,
    duration: PortfolioMotion.hover,
  );
  late final _loadingController = AnimationController(
    vsync: this,
    duration: PortfolioMotion.navigation,
  );
  late final _appBarController = AnimationController(
    vsync: this,
    duration: PortfolioMotion.navigation,
  );
  bool _menuOpen = false;
  bool _navigating = false;

  void _toggleMenu() {
    if (_navigating) return;
    setState(() => _menuOpen = !_menuOpen);
    if (MediaQuery.disableAnimationsOf(context)) {
      _menuController.value = _menuOpen ? 1 : 0;
      _menuButtonController.value = _menuOpen ? 1 : 0;
      return;
    }
    if (_menuOpen) {
      _menuController.forward();
      _menuButtonController.forward();
    } else {
      _menuController.reverse();
      _menuButtonController.reverse();
    }
  }

  Future<void> _navigate(String route) async {
    if (_navigating) return;
    if (Uri.tryParse(ModalRoute.of(context)?.settings.name ?? '/')?.path ==
        route) {
      if (_menuOpen) _toggleMenu();
      return;
    }
    setState(() {
      _navigating = true;
      _menuOpen = false;
    });
    _menuButtonController.reverse();
    _menuController.reverse();
    final reducedMotion = MediaQuery.disableAnimationsOf(context);
    if (!reducedMotion) {
      _appBarController.forward();
      _loadingController.forward();
    }
    // Reset the outgoing page once the destination has arrived. It remains
    // usable when the browser or system back button returns to it.
    final destination = Navigator.of(context).pushNamed(route);
    // Run the outgoing wipe, menu close, and incoming slide together. There is
    // no animation queue before navigation, so the destination responds now.
    await Future<void>.delayed(
      reducedMotion ? Duration.zero : PortfolioMotion.navigation,
    );
    if (mounted) {
      _loadingController.reset();
      _appBarController.reset();
      setState(() => _navigating = false);
    }
    await destination;
  }

  @override
  void dispose() {
    _menuController.dispose();
    _menuButtonController.dispose();
    _loadingController.dispose();
    _appBarController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final currentRoute = Uri.tryParse(
      ModalRoute.of(context)?.settings.name ?? '/',
    )?.path;
    return PopScope(
      canPop: !_menuOpen,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop && _menuOpen) _toggleMenu();
      },
      child: CallbackShortcuts(
        bindings: {
          const SingleActivator(LogicalKeyboardKey.escape): () {
            if (_menuOpen) _toggleMenu();
          },
        },
        child: Focus(
          autofocus: true,
          child: Scaffold(
            backgroundColor: AppColors.kPrimary,
            extendBodyBehindAppBar: true,
            appBar: AnimatedAppBar(
              animation: _appBarController,
              appBar: AppBar(
                automaticallyImplyLeading: false,
                backgroundColor: AppColors.kPrimary,
                surfaceTintColor: Colors.transparent,
                leadingWidth: size.width < 768 ? 64 : 100,
                leading: Logo(onTap: () => _navigate(Routes.home)),
                actions: [
                  if (!_menuOpen && size.width >= 1100)
                    for (final destination in [
                      (label: 'Work', route: Routes.projects),
                      (label: 'Experience', route: Routes.experience),
                      (label: 'Contact', route: Routes.contact),
                    ])
                      TextButton(
                        onPressed: _navigating
                            ? null
                            : () => _navigate(destination.route),
                        style: TextButton.styleFrom(
                          foregroundColor: AppColors.kBlack,
                          backgroundColor: currentRoute == destination.route
                              ? AppColors.kSecondary
                              : null,
                          textStyle: const TextStyle(
                            fontFamily: 'CascadiaCode',
                            fontSize: 13,
                          ),
                        ),
                        child: Text(destination.label),
                      ),
                  if (!_menuOpen && size.width >= 768) ...[
                    const SizedBox(width: 16),
                    OutlinedButton.icon(
                      onPressed: () => PortfolioActions.resume(context),
                      icon: const Icon(Icons.download_outlined, size: 16),
                      label: const Text('Resume'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.kBlack,
                      ),
                    ),
                    const SizedBox(width: 24),
                  ],
                  MenuButton(
                    onPressed: _toggleMenu,
                    hasMenuTapped: _menuOpen,
                    menuButtonController: _menuButtonController,
                  ),
                  SizedBox(width: size.width < 768 ? 20 : 40),
                ],
              ),
            ),
            body: Stack(
              fit: StackFit.expand,
              children: [
                ExcludeFocus(
                  excluding: _menuOpen || _navigating,
                  child: ExcludeSemantics(
                    excluding: _menuOpen,
                    child: IgnorePointer(
                      ignoring: _menuOpen || _navigating,
                      child: widget.page,
                    ),
                  ),
                ),
                ExcludeFocus(
                  excluding: !_menuOpen,
                  child: ExcludeSemantics(
                    excluding: !_menuOpen,
                    child: IgnorePointer(
                      ignoring: !_menuOpen,
                      child: AnimatedBuilder(
                        animation: _menuController,
                        builder: (context, child) => Offstage(
                          offstage: _menuController.isDismissed,
                          child: child,
                        ),
                        child: RepaintBoundary(
                          child: MenuPage(
                            currentRoute: currentRoute,
                            onMenuItemTapped: (index) =>
                                _navigate(ksMenu[index].route),
                            animation: _menuController,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                IgnorePointer(
                  child: Row(
                    children: List.generate(
                      _sectors,
                      (index) => Expanded(
                        child: CustomPageTransition(
                          startController: _loadingController,
                          height: size.height,
                          width: size.width / _sectors,
                          boxColor: AppColors.kBlack,
                          coverColor: AppColors.kPrimary,
                          index: index,
                          slideInterval: Interval(
                            index * 0.025,
                            0.65 + index * 0.025,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
