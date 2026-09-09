import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../app/configs/portfolio_data.dart';
import '../../app/data/model/portfolio_models.dart';
import '../../utils/portfolio_actions.dart';
import '../../widgets/animated_page_title.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/portfolio_widgets.dart';
import '../wrapper.dart';
import 'animated_footer.dart';

class PortfolioContentScreen extends StatelessWidget {
  const PortfolioContentScreen({super.key, required this.section});

  final PortfolioSection section;

  @override
  Widget build(BuildContext context) {
    final content = switch (section) {
      PortfolioSection.about => const AboutSection(),
      PortfolioSection.skills => const SkillsSection(),
      PortfolioSection.education => const EducationSection(),
      PortfolioSection.contact => const ContactSection(),
      _ => throw ArgumentError('Use the dedicated screen for this section.'),
    };
    return Wrapper(
      page: SingleChildScrollView(
        child: Column(
          children: [
            if (section == PortfolioSection.contact)
              const SizedBox(height: 100)
            else
              AnimatedPageTitle(title: section.label),
            content,
            const AnimatedFooter(),
          ],
        ),
      ),
    );
  }
}

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return PortfolioSectionFrame(
      eyebrow: 'About me',
      title: 'Mobile development. Broader engineering.',
      description: PortfolioData.profile.about,
      child: const PortfolioEntry(
        number: 1,
        label: 'Focus',
        title: 'What I bring to a team',
        body: PortfolioBulletList(PortfolioData.highlights),
      ),
    );
  }
}

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return PortfolioSectionFrame(
      eyebrow: 'Tools & technology',
      title: 'What I work with.',
      child: Column(
        children: [
          for (var i = 0; i < PortfolioData.skillGroups.length; i++)
            PortfolioEntry(
              number: i + 1,
              label: 'Technologies',
              title: PortfolioData.skillGroups[i].name,
              body: Wrap(
                spacing: 28,
                runSpacing: 18,
                children: [
                  for (final skill in PortfolioData.skillGroups[i].skills)
                    Text(skill, style: portfolioBodyStyle),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class EducationSection extends StatelessWidget {
  const EducationSection({super.key});

  @override
  Widget build(BuildContext context) {
    return PortfolioSectionFrame(
      eyebrow: 'Education',
      title: 'Learning & growing.',
      child: Column(
        children: [
          for (var i = 0; i < PortfolioData.education.length; i++)
            PortfolioEntry(
              number: i + 1,
              label: PortfolioData.education[i].period,
              title: PortfolioData.education[i].degree,
              subtitle: PortfolioData.education[i].institution,
              body: PortfolioData.education[i].major == null
                  ? const SizedBox.shrink()
                  : Text(
                      PortfolioData.education[i].major!,
                      style: portfolioBodyStyle,
                    ),
            ),
        ],
      ),
    );
  }
}

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    return PortfolioSectionFrame(
      eyebrow: 'Contact',
      title: "Let's work together.",
      description:
          'I am exploring software engineering opportunities across Flutter, native Android, and Java backend development. Send me an email to discuss a role or my work.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PortfolioEntry(
            number: 1,
            label: 'Contact info',
            title: PortfolioData.profile.location,
            body: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SelectableText(
                  PortfolioData.profile.email,
                  style: portfolioBodyStyle,
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 12,
                  runSpacing: 8,
                  children: [
                    TextButton.icon(
                      onPressed: () => PortfolioActions.email(context),
                      icon: const Icon(Icons.mail_outline),
                      label: const Text('Email me'),
                    ),
                    TextButton.icon(
                      onPressed: () => PortfolioActions.copy(
                        context,
                        PortfolioData.profile.email,
                        label: 'Email address',
                      ),
                      icon: const Icon(Icons.copy_outlined),
                      label: const Text('Copy email'),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () => PortfolioActions.open(
                    context,
                    Uri(
                      scheme: 'tel',
                      path: PortfolioData.profile.phone.replaceAll(' ', ''),
                    ),
                  ),
                  child: Text(
                    PortfolioData.profile.phone,
                    style: portfolioBodyStyle,
                  ),
                ),
              ],
            ),
          ),
          Wrap(
            spacing: 22,
            runSpacing: 20,
            children: [
              CustomButton(
                label: 'LinkedIn',
                iconWidget: const FaIcon(FontAwesomeIcons.linkedinIn),
                onPressed: () => PortfolioActions.open(
                  context,
                  Uri.parse(PortfolioData.profile.linkedInUrl),
                ),
              ),
              CustomButton(
                label: 'GitHub',
                iconWidget: const FaIcon(FontAwesomeIcons.github),
                onPressed: () => PortfolioActions.open(
                  context,
                  Uri.parse(PortfolioData.profile.githubUrl),
                ),
              ),
              CustomButton(
                label: 'Download Resume',
                icon: Icons.download_outlined,
                onPressed: () => PortfolioActions.resume(context),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
