import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:my_portfolio/app/configs/colors.dart';
import 'package:my_portfolio/app/configs/portfolio_data.dart';
import 'package:my_portfolio/app/data/model/portfolio_models.dart';
import 'package:my_portfolio/screens/home/portfolio_sections.dart';
import 'package:url_launcher/url_launcher.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    this.initialSection = PortfolioSection.home,
    super.key,
  });

  final PortfolioSection initialSection;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  final _scrollController = ScrollController();
  late final Map<PortfolioSection, GlobalKey> _sectionKeys = {
    for (final section in PortfolioSection.values) section: GlobalKey(),
  };

  @override
  void initState() {
    super.initState();
    if (widget.initialSection != PortfolioSection.home) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _scrollTo(widget.initialSection, immediate: true);
      });
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _scrollTo(
    PortfolioSection section, {
    bool immediate = false,
  }) async {
    final sectionContext = _sectionKeys[section]?.currentContext;
    if (sectionContext == null) return;
    await Scrollable.ensureVisible(
      sectionContext,
      duration: immediate ? Duration.zero : const Duration(milliseconds: 650),
      curve: Curves.easeInOutCubic,
      alignment: 0,
    );
  }

  Future<void> _launch(Uri uri, {String? webWindowName}) async {
    final didLaunch = await launchUrl(
      uri,
      mode: LaunchMode.platformDefault,
      webOnlyWindowName: webWindowName,
    );
    if (!didLaunch && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('This link could not be opened.')),
      );
    }
  }

  Future<void> _downloadResume() async {
    if (!kIsWeb) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Resume download is available on the web portfolio.'),
          ),
        );
      }
      return;
    }
    await _launch(
      Uri.base.resolve(PortfolioData.resumeAssetPath),
      webWindowName: '_blank',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      appBar: _PortfolioAppBar(
        onNavigate: _scrollTo,
        onOpenMenu: () => _scaffoldKey.currentState?.openDrawer(),
      ),
      drawer: _PortfolioDrawer(
        onNavigate: (section) {
          Navigator.of(context).pop();
          Future<void>.delayed(
            const Duration(milliseconds: 180),
            () => _scrollTo(section),
          );
        },
      ),
      body: SelectionArea(
        child: ListView(
          controller: _scrollController,
          physics: const ClampingScrollPhysics(),
          children: [
            KeyedSubtree(
              key: _sectionKeys[PortfolioSection.home],
              child: PortfolioHero(
                onViewProjects: () => _scrollTo(PortfolioSection.projects),
                onContact: () => _scrollTo(PortfolioSection.contact),
                onDownloadResume: _downloadResume,
              ),
            ),
            KeyedSubtree(
              key: _sectionKeys[PortfolioSection.about],
              child: const AboutSection(),
            ),
            KeyedSubtree(
              key: _sectionKeys[PortfolioSection.experience],
              child: const ExperienceSection(),
            ),
            KeyedSubtree(
              key: _sectionKeys[PortfolioSection.skills],
              child: const SkillsSection(),
            ),
            KeyedSubtree(
              key: _sectionKeys[PortfolioSection.projects],
              child: const ProjectsSection(),
            ),
            KeyedSubtree(
              key: _sectionKeys[PortfolioSection.education],
              child: const EducationSection(),
            ),
            KeyedSubtree(
              key: _sectionKeys[PortfolioSection.contact],
              child: ContactSection(
                onEmail: () => _launch(
                  Uri(
                    scheme: 'mailto',
                    path: PortfolioData.profile.email,
                    queryParameters: const {
                      'subject': 'Portfolio enquiry',
                    },
                  ),
                ),
                onLinkedIn: () => _launch(
                  Uri.parse(PortfolioData.profile.linkedInUrl),
                  webWindowName: '_blank',
                ),
                onGitHub: () => _launch(
                  Uri.parse(PortfolioData.profile.githubUrl),
                  webWindowName: '_blank',
                ),
              ),
            ),
            const PortfolioFooter(),
          ],
        ),
      ),
    );
  }
}

class _PortfolioAppBar extends StatelessWidget implements PreferredSizeWidget {
  const _PortfolioAppBar({
    required this.onNavigate,
    required this.onOpenMenu,
  });

  final ValueChanged<PortfolioSection> onNavigate;
  final VoidCallback onOpenMenu;

  @override
  Size get preferredSize => const Size.fromHeight(78);

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.sizeOf(context).width >= 1100;
    return AppBar(
      automaticallyImplyLeading: false,
      toolbarHeight: 78,
      surfaceTintColor: Colors.transparent,
      backgroundColor: AppColors.kPrimary.withValues(alpha: 0.96),
      shape: const Border(
        bottom: BorderSide(color: AppColors.kBlack12),
      ),
      titleSpacing: MediaQuery.sizeOf(context).width >= 1024 ? 56 : 20,
      title: InkWell(
        onTap: () => onNavigate(PortfolioSection.home),
        mouseCursor: SystemMouseCursors.click,
        borderRadius: BorderRadius.circular(10),
        child: const Padding(
          padding: EdgeInsets.symmetric(horizontal: 4, vertical: 8),
          child: Text(
            'NS.',
            style: TextStyle(
              color: AppColors.kBlack,
              fontFamily: 'Poppins',
              fontSize: 25,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ),
      actions: isDesktop
          ? [
              for (final section in PortfolioSection.values)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: TextButton(
                    onPressed: () => onNavigate(section),
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.kBlack,
                      padding: const EdgeInsets.symmetric(horizontal: 11),
                    ),
                    child: Text(
                      section.label,
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              const SizedBox(width: 44),
            ]
          : [
              IconButton(
                tooltip: 'Open navigation',
                onPressed: onOpenMenu,
                mouseCursor: SystemMouseCursors.click,
                icon: const Icon(Icons.menu_rounded),
              ),
              const SizedBox(width: 10),
            ],
    );
  }
}

class _PortfolioDrawer extends StatelessWidget {
  const _PortfolioDrawer({required this.onNavigate});

  final ValueChanged<PortfolioSection> onNavigate;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: MediaQuery.sizeOf(context).width.clamp(0, 340).toDouble(),
      backgroundColor: AppColors.kPrimary,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'NS.',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 25,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  IconButton(
                    tooltip: 'Close navigation',
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close_rounded),
                  ),
                ],
              ),
              const SizedBox(height: 30),
              for (final section in PortfolioSection.values)
                ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                  title: Text(
                    section.label,
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  trailing: const Icon(Icons.arrow_forward_rounded, size: 18),
                  onTap: () => onNavigate(section),
                  mouseCursor: SystemMouseCursors.click,
                ),
              const Spacer(),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 8),
                child: Text(
                  'Software Engineer / Flutter Developer\nSydney, Australia',
                  style: TextStyle(
                    color: AppColors.grey700,
                    fontFamily: 'Poppins',
                    fontSize: 13,
                    height: 1.6,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
