import 'package:flutter/material.dart';
import 'package:my_portfolio/app/extensions/extensions.dart';
import 'package:my_portfolio/screens/experience/experience_screen.dart';
import 'package:my_portfolio/screens/home/home_screen.dart';
import 'package:my_portfolio/screens/project_details/project_details_screen.dart';
import 'package:my_portfolio/screens/projects/project_screen.dart';
import 'package:my_portfolio/widgets/project_item.dart';

import 'route_transitions.dart';

class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    final arguments = settings.arguments;
    switch (settings.name) {
      case Routes.home:
        return _buildRoute(const HomeScreen(), settings: settings);
      case Routes.projects:
        return _buildRoute(const ProjectScreen(), settings: settings);
      case Routes.projectDetails:
        return _buildRoute(
          ProjectDetailsScreen(
            project: arguments as ProjectItemData,
          ),
          settings: RouteSettings(
            name: '${settings.name}/${arguments.title}',
          ),
        );
      case Routes.experience:
        return _buildRoute(const ExperienceScreen(), settings: settings);
      // case Routes.certificates:
      //   return _buildRoute(const CertificatesView(), settings: settings);
      // case Routes.about:
      //   return _buildRoute(const AboutView(), settings: settings);
      // case Routes.contact:
      //   return _buildRoute(const ContactMeView(), settings: settings);
      default:
        return _buildRoute(const ErrorView(), settings: settings);
    }
  }

  static PageRouteBuilder _buildRoute(Widget child, {RouteSettings? settings}) {
    return SlideRouteTransition(
      settings: settings,
      enterWidget: child,
    );
  }
}

class Routes {
  static const home = "/";
  static const certificates = "/certificates";
  static const projects = "/projects";
  static const experience = "/experience";
  static const projectDetails = "/project_details";
  static const about = "/about";
  static const contact = "/contact_me";
}

class ErrorView extends StatelessWidget {
  const ErrorView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Error Page'),
      ),
      body: Center(
        child: Text(
          "404 - Page Not Found!",
          style: context.titleLarge,
        ),
      ),
    );
  }
}
