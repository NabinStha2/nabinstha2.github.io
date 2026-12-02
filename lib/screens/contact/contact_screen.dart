import 'package:material_ui/material_ui.dart';

import '../../app/data/model/portfolio_models.dart';
import '../home/portfolio_sections.dart';

/// Compatibility entry point for the original contact screen.
/// Reuse the actual contact section instead of an unfinished email form.
class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  @override
  Widget build(BuildContext context) =>
      const PortfolioContentScreen(section: PortfolioSection.contact);
}
