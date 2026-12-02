import 'package:material_ui/material_ui.dart';
import 'package:my_portfolio/app/extensions/extensions.dart';
import 'package:my_portfolio/app/route/routes.dart';

import 'utils/custom_scroll_behaviour.dart';
import 'utils/portfolio_route_observer.dart';
import 'utils/motion_preferences.dart';

class MyPortfolio extends StatelessWidget {
  const MyPortfolio({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Nabin Shrestha — Software Engineer | Mobile & Backend',
      scrollBehavior: AppScrollBehavior(),
      debugShowCheckedModeBanner: false,
      theme: context.theme(),
      onGenerateRoute: RouteGenerator.generateRoute,
      navigatorObservers: [PortfolioRouteObserver()],
      builder: (context, child) =>
          MotionPreferences(child: child ?? const SizedBox.shrink()),
    );
  }
}
