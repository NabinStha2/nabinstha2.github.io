import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:my_portfolio/app/configs/colors.dart';
import 'package:my_portfolio/app/configs/portfolio_data.dart';
import 'package:my_portfolio/app/data/model/portfolio_models.dart';
import 'package:my_portfolio/widgets/portfolio_widgets.dart';

class PortfolioHero extends StatelessWidget {
  const PortfolioHero({
    required this.onViewProjects,
    required this.onContact,
    required this.onDownloadResume,
    super.key,
  });

  final VoidCallback onViewProjects;
  final VoidCallback onContact;
  final VoidCallback onDownloadResume;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isDesktop = width >= 980;
    final horizontalPadding = width >= 1440
        ? 80.0
        : width >= 1024
            ? 56.0
            : width >= 768
                ? 40.0
                : 20.0;

    final copy = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: AppColors.kSecondary,
            borderRadius: BorderRadius.circular(30),
          ),
          child: const Text(
            'BASED IN SYDNEY, AUSTRALIA',
            style: TextStyle(
              fontFamily: 'CascadiaCode',
              fontSize: 12,
              fontWeight: FontWeight.w700,
              letterSpacing: 1,
            ),
          ),
        ),
        const SizedBox(height: 28),
        Text(
          'Hello, I’m\n${PortfolioData.profile.name}.',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: isDesktop ? 66 : (width >= 600 ? 52 : 42),
            fontWeight: FontWeight.w700,
            height: 1.05,
            letterSpacing: -2,
          ),
        ),
        const SizedBox(height: 20),
        Text(
          PortfolioData.profile.role,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: isDesktop ? 24 : 20,
            fontWeight: FontWeight.w600,
            color: AppColors.grey700,
          ),
        ),
        const SizedBox(height: 20),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: Text(
            PortfolioData.profile.introduction,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 17,
              height: 1.75,
              color: AppColors.grey700,
            ),
          ),
        ),
        const SizedBox(height: 34),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            PortfolioActionButton(
              label: 'View Projects',
              icon: Icons.arrow_downward_rounded,
              onPressed: onViewProjects,
            ),
            PortfolioActionButton(
              label: 'Contact Me',
              icon: Icons.mail_outline_rounded,
              filled: false,
              onPressed: onContact,
            ),
            PortfolioActionButton(
              label: 'Download Resume',
              icon: Icons.download_rounded,
              filled: false,
              onPressed: onDownloadResume,
            ),
          ],
        ),
      ],
    );

    final portrait = Semantics(
      image: true,
      label: 'Portrait of Nabin Shrestha',
      child: Container(
        width: isDesktop ? 390 : 310,
        height: isDesktop ? 480 : 380,
        decoration: BoxDecoration(
          color: AppColors.kSecondary,
          borderRadius: BorderRadius.circular(36),
        ),
        padding: const EdgeInsets.fromLTRB(18, 18, 18, 0),
        child: ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(25),
            topRight: Radius.circular(25),
            bottomLeft: Radius.circular(18),
            bottomRight: Radius.circular(18),
          ),
          child: Image.asset(
            'assets/images/picture.jpeg',
            fit: BoxFit.cover,
            alignment: Alignment.topCenter,
          ),
        ),
      ),
    );

    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(
        horizontalPadding,
        isDesktop ? 92 : 64,
        horizontalPadding,
        isDesktop ? 116 : 80,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: isDesktop
              ? Row(
                  children: [
                    Expanded(child: copy),
                    const SizedBox(width: 72),
                    portrait,
                  ],
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    copy,
                    const SizedBox(height: 52),
                    Align(alignment: Alignment.center, child: portrait),
                  ],
                ),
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
      eyebrow: 'About',
      title: 'Engineering useful mobile experiences.',
      description: PortfolioData.profile.about,
      backgroundColor: AppColors.kWhite,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final columns = constraints.maxWidth >= 900 ? 2 : 1;
          final cardWidth = _cardWidth(constraints.maxWidth, columns, 16);
          return Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              for (var i = 0; i < PortfolioData.highlights.length; i++)
                SizedBox(
                  width: cardWidth,
                  child: PortfolioCard(
                    color: AppColors.kPrimary,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 42,
                          height: 42,
                          alignment: Alignment.center,
                          decoration: const BoxDecoration(
                            color: AppColors.kSecondary,
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            '${i + 1}'.padLeft(2, '0'),
                            style: const TextStyle(
                              fontFamily: 'CascadiaCode',
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Text(
                            PortfolioData.highlights[i],
                            style: const TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              height: 1.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    return PortfolioSectionFrame(
      eyebrow: 'Experience',
      title: 'Professional experience',
      description:
          'Flutter roles spanning production delivery, freelance collaboration, and team-based application development.',
      child: Column(
        children: [
          for (var i = 0; i < PortfolioData.experiences.length; i++) ...[
            _ExperienceCard(
              number: i + 1,
              experience: PortfolioData.experiences[i],
            ),
            if (i < PortfolioData.experiences.length - 1)
              const SizedBox(height: 20),
          ],
        ],
      ),
    );
  }
}

class _ExperienceCard extends StatelessWidget {
  const _ExperienceCard({required this.number, required this.experience});

  final int number;
  final PortfolioExperience experience;

  @override
  Widget build(BuildContext context) {
    return PortfolioCard(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 760;
          final heading = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                experience.period,
                style: const TextStyle(
                  color: AppColors.grey600,
                  fontFamily: 'CascadiaCode',
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                experience.role,
                style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  height: 1.25,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                experience.company,
                style: const TextStyle(
                  color: AppColors.grey700,
                  fontFamily: 'Poppins',
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          );
          final details = Column(
            children: [
              for (final responsibility in experience.responsibilities)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Padding(
                        padding: EdgeInsets.only(top: 8),
                        child: Icon(Icons.circle, size: 7),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          responsibility,
                          style: const TextStyle(
                            color: AppColors.grey700,
                            fontFamily: 'Poppins',
                            fontSize: 15,
                            height: 1.65,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          );

          return isWide
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 54,
                      child: Text(
                        number.toString().padLeft(2, '0'),
                        style: const TextStyle(
                          fontFamily: 'CascadiaCode',
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    SizedBox(width: 310, child: heading),
                    const SizedBox(width: 40),
                    Expanded(child: details),
                  ],
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      number.toString().padLeft(2, '0'),
                      style: const TextStyle(
                        fontFamily: 'CascadiaCode',
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 18),
                    heading,
                    const SizedBox(height: 24),
                    details,
                  ],
                );
        },
      ),
    );
  }
}

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return PortfolioSectionFrame(
      eyebrow: 'Skills',
      title: 'Tools and technologies',
      description:
          'Resume-verified technologies grouped by the areas where I use and study them—without arbitrary proficiency percentages.',
      backgroundColor: AppColors.kWhite,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final columns = constraints.maxWidth >= 1060
              ? 4
              : constraints.maxWidth >= 620
                  ? 2
                  : 1;
          final cardWidth = _cardWidth(constraints.maxWidth, columns, 18);
          return Wrap(
            spacing: 18,
            runSpacing: 18,
            children: [
              for (final group in PortfolioData.skillGroups)
                SizedBox(
                  width: cardWidth,
                  child: PortfolioCard(
                    color: AppColors.kPrimary,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          group.name,
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Wrap(
                          spacing: 8,
                          runSpacing: 10,
                          children: [
                            for (final skill in group.skills)
                              PortfolioChip(skill),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return PortfolioSectionFrame(
      eyebrow: 'Projects',
      title: 'Selected project work',
      description:
          'Projects documented in my resume. Repository, store, and live-product links are intentionally omitted until verified.',
      child: LayoutBuilder(
        builder: (context, constraints) {
          final columns = constraints.maxWidth >= 1080
              ? 3
              : constraints.maxWidth >= 650
                  ? 2
                  : 1;
          final cardWidth = _cardWidth(constraints.maxWidth, columns, 20);
          return Wrap(
            spacing: 20,
            runSpacing: 20,
            children: [
              for (var i = 0; i < PortfolioData.projects.length; i++)
                SizedBox(
                  width: cardWidth,
                  child: _ProjectCard(
                    number: i + 1,
                    project: PortfolioData.projects[i],
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _ProjectCard extends StatelessWidget {
  const _ProjectCard({required this.number, required this.project});

  final int number;
  final PortfolioProject project;

  @override
  Widget build(BuildContext context) {
    return PortfolioCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                number.toString().padLeft(2, '0'),
                style: const TextStyle(
                  color: AppColors.grey600,
                  fontFamily: 'CascadiaCode',
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Icon(Icons.arrow_outward_rounded, size: 20),
            ],
          ),
          const SizedBox(height: 30),
          Text(
            project.name,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 21,
              fontWeight: FontWeight.w700,
              height: 1.25,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            project.description,
            style: const TextStyle(
              color: AppColors.grey700,
              fontFamily: 'Poppins',
              fontSize: 14,
              height: 1.65,
            ),
          ),
          if (project.features.isNotEmpty) ...[
            const SizedBox(height: 18),
            for (final feature in project.features)
              Padding(
                padding: const EdgeInsets.only(bottom: 7),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(top: 7),
                      child: Icon(Icons.circle, size: 6),
                    ),
                    const SizedBox(width: 9),
                    Expanded(
                      child: Text(
                        feature,
                        style: const TextStyle(
                          color: AppColors.grey700,
                          fontFamily: 'Poppins',
                          fontSize: 13,
                          height: 1.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
          if (project.verifiedTechnologies.isNotEmpty) ...[
            const SizedBox(height: 18),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final technology in project.verifiedTechnologies)
                  PortfolioChip(technology),
              ],
            ),
          ],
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
      title: 'Education and ongoing study',
      backgroundColor: AppColors.kWhite,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final columns = constraints.maxWidth >= 760 ? 2 : 1;
          final cardWidth = _cardWidth(constraints.maxWidth, columns, 20);
          return Wrap(
            spacing: 20,
            runSpacing: 20,
            children: [
              for (final item in PortfolioData.education)
                SizedBox(
                  width: cardWidth,
                  child: PortfolioCard(
                    color: AppColors.kPrimary,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.period,
                          style: const TextStyle(
                            color: AppColors.grey600,
                            fontFamily: 'CascadiaCode',
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 18),
                        Text(
                          item.degree,
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 21,
                            fontWeight: FontWeight.w700,
                            height: 1.35,
                          ),
                        ),
                        if (item.major != null) ...[
                          const SizedBox(height: 10),
                          Text(
                            item.major!,
                            style: const TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                        const SizedBox(height: 14),
                        Text(
                          item.institution,
                          style: const TextStyle(
                            color: AppColors.grey700,
                            fontFamily: 'Poppins',
                            fontSize: 15,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class ContactSection extends StatelessWidget {
  const ContactSection({
    required this.onEmail,
    required this.onLinkedIn,
    required this.onGitHub,
    super.key,
  });

  final VoidCallback onEmail;
  final VoidCallback onLinkedIn;
  final VoidCallback onGitHub;

  @override
  Widget build(BuildContext context) {
    return PortfolioSectionFrame(
      eyebrow: 'Contact',
      title: 'Let’s build something useful.',
      description:
          'I am open to conversations about Flutter, mobile application development, and software engineering opportunities in Australia.',
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 760;
          final details = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _ContactDetail(
                icon: Icons.mail_outline_rounded,
                label: 'Email',
                value: PortfolioData.profile.email,
                onTap: onEmail,
              ),
              const SizedBox(height: 22),
              _ContactDetail(
                icon: Icons.location_on_outlined,
                label: 'Location',
                value: PortfolioData.profile.location,
              ),
              const SizedBox(height: 22),
              _ContactDetail(
                icon: Icons.phone_outlined,
                label: 'Phone',
                value: PortfolioData.profile.phone,
              ),
            ],
          );
          final socials = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Professional profiles',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 18),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  PortfolioActionButton(
                    label: 'LinkedIn',
                    icon: FontAwesomeIcons.linkedinIn,
                    onPressed: onLinkedIn,
                  ),
                  PortfolioActionButton(
                    label: 'GitHub',
                    icon: FontAwesomeIcons.github,
                    filled: false,
                    onPressed: onGitHub,
                  ),
                ],
              ),
            ],
          );

          return PortfolioCard(
            color: AppColors.kWhite,
            padding: EdgeInsets.all(isWide ? 38 : 26),
            child: isWide
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: details),
                      Container(
                        width: 1,
                        height: 180,
                        margin: const EdgeInsets.symmetric(horizontal: 44),
                        color: AppColors.kBlack12,
                      ),
                      Expanded(child: socials),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      details,
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 30),
                        child: Divider(),
                      ),
                      socials,
                    ],
                  ),
          );
        },
      ),
    );
  }
}

class _ContactDetail extends StatelessWidget {
  const _ContactDetail({
    required this.icon,
    required this.label,
    required this.value,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final String value;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      mouseCursor:
          onTap == null ? SystemMouseCursors.basic : SystemMouseCursors.click,
      borderRadius: BorderRadius.circular(10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 22),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    color: AppColors.grey600,
                    fontFamily: 'CascadiaCode',
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class PortfolioFooter extends StatelessWidget {
  const PortfolioFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: AppColors.kBlack,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
      child: const Text(
        '© 2026 Nabin Shrestha. Built with Flutter.',
        textAlign: TextAlign.center,
        style: TextStyle(
          color: AppColors.kWhite,
          fontFamily: 'Poppins',
          fontSize: 13,
        ),
      ),
    );
  }
}

double _cardWidth(double availableWidth, int columns, double spacing) {
  return (availableWidth - (spacing * (columns - 1))) / columns;
}
