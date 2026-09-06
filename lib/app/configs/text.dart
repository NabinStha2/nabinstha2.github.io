import 'package:my_portfolio/app/data/model/route_model.dart';
import 'package:my_portfolio/app/route/routes.dart';

const ksExperience = 'Professional Experience';
const ksBrowseProjects = 'Browse My Projects';
const ksCraftedProjects = 'Projects documented in my resume';

final List<RouteModel> ksMenu = [
  RouteModel(label: 'Home', route: Routes.home),
  RouteModel(label: 'About', route: Routes.about),
  RouteModel(label: 'Experience', route: Routes.experience),
  RouteModel(label: 'Skills', route: Routes.skills),
  RouteModel(label: 'Projects', route: Routes.projects),
  RouteModel(label: 'Education', route: Routes.education),
  RouteModel(label: 'Contact', route: Routes.contact),
];
