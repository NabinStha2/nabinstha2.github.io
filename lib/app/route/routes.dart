import 'package:flutter/material.dart';
import 'package:my_portfolio/app/configs/data.dart';
import 'package:my_portfolio/app/extensions/extensions.dart';
import 'package:my_portfolio/app/data/model/portfolio_models.dart';
import 'package:my_portfolio/screens/home/home_screen.dart';
import 'package:my_portfolio/screens/home/portfolio_sections.dart';
import 'package:my_portfolio/screens/experience/experience_screen.dart';
import 'package:my_portfolio/screens/projects/project_screen.dart';
import 'package:my_portfolio/screens/project_details/project_details_screen.dart';
import 'package:my_portfolio/widgets/project_item.dart';

import 'route_transitions.dart';

class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    final arguments = settings.arguments;
    final uri = Uri.tryParse(settings.name ?? Routes.home);
    if (uri != null &&
        uri.pathSegments.length == 2 &&
        uri.pathSegments.first == 'project_details') {
      for (final project in Data.projects) {
        if (project.title == uri.pathSegments.last) {
          return _buildRoute(
            ProjectDetailsScreen(project: project),
            settings: settings,
          );
        }
      }
      return _buildRoute(const ErrorView(), settings: settings);
    }
    switch (settings.name) {
      case Routes.home:
        return _buildRoute(const HomeScreen(), settings: settings);
      case Routes.about:
        return _sectionRoute(PortfolioSection.about, settings);
      case Routes.experience:
        return _buildRoute(const ExperienceScreen(), settings: settings);
      case Routes.skills:
        return _sectionRoute(PortfolioSection.skills, settings);
      case Routes.projects:
        return _buildRoute(const ProjectScreen(), settings: settings);
      case Routes.education:
        return _sectionRoute(PortfolioSection.education, settings);
      case Routes.contact:
        return _sectionRoute(PortfolioSection.contact, settings);
      case Routes.projectDetails:
        if (arguments is! ProjectItemData) {
          return _buildRoute(const ErrorView(), settings: settings);
        }
        return _buildRoute(
          ProjectDetailsScreen(
            project: arguments,
          ),
          settings: RouteSettings(
            name: '${settings.name}/${Uri.encodeComponent(arguments.title)}',
          ),
        );
      default:
        return _buildRoute(const ErrorView(), settings: settings);
    }
  }

  static PageRouteBuilder _sectionRoute(
    PortfolioSection section,
    RouteSettings settings,
  ) {
    return _buildRoute(
      PortfolioContentScreen(section: section),
      settings: settings,
    );
  }

  static PageRouteBuilder _buildRoute(Widget child, {RouteSettings? settings}) {
    final uri = Uri.tryParse(settings?.name ?? '/');
    final pageTitle = switch (uri?.path) {
      Routes.home => 'Software Engineer | Mobile & Backend',
      Routes.about => 'About',
      Routes.projects => 'Projects',
      Routes.experience => 'Experience',
      Routes.skills => 'Skills',
      Routes.education => 'Education',
      Routes.contact => 'Contact',
      _ => uri?.pathSegments.length == 2 &&
              uri?.pathSegments.first == 'project_details'
          ? uri!.pathSegments.last
          : 'Page not found',
    };
    return SlideRouteTransition(
      settings: settings,
      enterWidget: Title(
          title: '$pageTitle — Nabin Shrestha',
          color: Colors.black,
          child: child),
    );
  }
}

class Routes {
  static const home = "/";
  static const about = "/about";
  static const experience = "/experience";
  static const skills = "/skills";
  static const projects = "/projects";
  static const education = "/education";
  static const contact = "/contact";
  static const projectDetails = "/project_details";
}

class ErrorView extends StatelessWidget {
  const ErrorView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Page not found'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('This page could not be found.',
                  style: context.titleLarge, textAlign: TextAlign.center),
              const SizedBox(height: 24),
              OutlinedButton(
                onPressed: () =>
                    Navigator.pushReplacementNamed(context, Routes.home),
                child: const Text('Back to portfolio'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
