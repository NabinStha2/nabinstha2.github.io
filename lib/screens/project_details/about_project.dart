part of 'project_details_screen.dart';

class Aboutproject extends StatelessWidget {
  const Aboutproject({
    super.key,
    required this.controller,
    required this.projectData,
  });

  final AnimationController controller;
  final ProjectItemData projectData;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AnimatedTextSlideBoxTransition(
          controller: controller,
          text: 'About project',
          coverColor: AppColors.kPrimary,
          textStyle: TextStyle(
            fontFamily: 'CascadiaCode',
            fontSize: MediaQuery.sizeOf(context).width < 768 ? 28 : 42,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 30),
        Text(projectData.portfolioDescription, style: portfolioBodyStyle),
        if (projectData.features.isNotEmpty) ...[
          const SizedBox(height: 30),
          PortfolioBulletList(projectData.features),
        ],
        const SizedBox(height: 40),
        Wrap(
          spacing: 48,
          runSpacing: 28,
          children: [
            if (projectData.platform.isNotEmpty)
              _ProjectFact(label: 'Platform', value: projectData.platform),
            _ProjectFact(label: 'Category', value: projectData.category),
            if (projectData.technologyUsed != null)
              _ProjectFact(
                label: 'Technology',
                value: projectData.technologyUsed!,
              ),
          ],
        ),
        if (projectData.isLive || projectData.isPublic) ...[
          const SizedBox(height: 40),
          Wrap(
            spacing: 20,
            runSpacing: 20,
            children: [
              if (projectData.isLive && projectData.webUrl.isNotEmpty)
                CustomButton(
                  label: 'Launch App',
                  icon: Icons.open_in_new,
                  onPressed: () => PortfolioActions.open(
                    context,
                    Uri.parse(projectData.webUrl),
                  ),
                ),
              if (projectData.isPublic && projectData.gitHubUrl.isNotEmpty)
                CustomButton(
                  label: 'Source Code',
                  icon: Icons.code,
                  onPressed: () => PortfolioActions.open(
                    context,
                    Uri.parse(projectData.gitHubUrl),
                  ),
                ),
            ],
          ),
        ],
      ],
    );
  }
}

class _ProjectFact extends StatelessWidget {
  const _ProjectFact({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 320),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label.toUpperCase(),
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.grey600,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 10),
          Text(value, style: portfolioBodyStyle),
        ],
      ),
    );
  }
}
