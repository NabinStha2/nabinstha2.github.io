import 'package:flutter/material.dart';
import 'package:my_portfolio/app/extensions/extensions.dart';
import 'package:my_portfolio/app/route/routes.dart';

import 'utils/custom_scroll_behaviour.dart';

class MyPortfolio extends StatelessWidget {
  const MyPortfolio({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Nabin Shrestha — Software Engineer | Flutter Developer',
      scrollBehavior: AppScrollBehavior(),
      debugShowCheckedModeBanner: false,
      theme: context.theme(),
      initialRoute: initialRoute,
      onGenerateRoute: RouteGenerator.generateRoute,
    );
  }

  String get initialRoute => Routes.home;
}
