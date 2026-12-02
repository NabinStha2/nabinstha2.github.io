import 'package:material_ui/material_ui.dart';

import '../../../app/configs/colors.dart';
import '../project_filters.dart';

class ProjectBrowserControls extends StatelessWidget {
  const ProjectBrowserControls({
    super.key,
    required this.searchController,
    required this.query,
    required this.technologies,
    required this.sourceCounts,
    required this.presentation,
    required this.resultCount,
    required this.totalCount,
    required this.onSearchChanged,
    required this.onSourceChanged,
    required this.onTechnologyChanged,
    required this.onPresentationChanged,
    required this.onReset,
  });

  final TextEditingController searchController;
  final ProjectQuery query;
  final List<String> technologies;
  final Map<ProjectSource, int> sourceCounts;
  final ProjectPresentation presentation;
  final int resultCount;
  final int totalCount;
  final ValueChanged<String> onSearchChanged;
  final ValueChanged<ProjectSource> onSourceChanged;
  final ValueChanged<String?> onTechnologyChanged;
  final ValueChanged<ProjectPresentation> onPresentationChanged;
  final VoidCallback onReset;

  static const _fieldStyle = TextStyle(
    fontFamily: 'CascadiaCode',
    fontSize: 14,
    color: AppColors.kBlack,
  );

  InputDecoration _decoration(String label) => InputDecoration(
    labelText: label,
    labelStyle: _fieldStyle,
    filled: true,
    fillColor: AppColors.kPrimary,
    border: const OutlineInputBorder(),
    focusedBorder: const OutlineInputBorder(
      borderSide: BorderSide(color: AppColors.kBlack, width: 2),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final search = TextField(
      controller: searchController,
      style: _fieldStyle,
      autocorrect: false,
      textInputAction: TextInputAction.search,
      onChanged: onSearchChanged,
      onSubmitted: (_) => FocusScope.of(context).unfocus(),
      decoration: _decoration('Search projects').copyWith(
        hintText: 'Name, feature or technology',
        hintStyle: _fieldStyle.copyWith(color: AppColors.grey700),
        prefixIcon: const Icon(Icons.search, color: AppColors.kBlack),
        suffixIcon: searchController.text.isEmpty
            ? null
            : IconButton(
                tooltip: 'Clear search',
                onPressed: () {
                  searchController.clear();
                  onSearchChanged('');
                },
                icon: const Icon(Icons.close, color: AppColors.kBlack),
              ),
      ),
    );
    final technology = InputDecorator(
      decoration: _decoration('Verified technology'),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: query.technology ?? '',
          isDense: true,
          isExpanded: true,
          style: _fieldStyle,
          dropdownColor: AppColors.kPrimary,
          items: [
            const DropdownMenuItem(value: '', child: Text('All technologies')),
            for (final technology in technologies)
              DropdownMenuItem(value: technology, child: Text(technology)),
          ],
          onChanged: (value) => onTechnologyChanged(value == '' ? null : value),
        ),
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LayoutBuilder(
          builder: (context, constraints) {
            if (constraints.maxWidth < 760) {
              return Column(
                children: [search, const SizedBox(height: 16), technology],
              );
            }
            return Row(
              children: [
                Expanded(flex: 2, child: search),
                const SizedBox(width: 16),
                Expanded(child: technology),
              ],
            );
          },
        ),
        const SizedBox(height: 12),
        const Text(
          'Technology filters include only confirmed project stacks.',
          style: TextStyle(fontSize: 12, height: 1.6, color: AppColors.grey700),
        ),
        const SizedBox(height: 18),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            for (final source in ProjectSource.values)
              ChoiceChip(
                label: Text('${source.label} (${sourceCounts[source] ?? 0})'),
                selected: query.source == source,
                selectedColor: AppColors.kPrimary,
                onSelected: (selected) {
                  if (selected) onSourceChanged(source);
                },
              ),
          ],
        ),
        const SizedBox(height: 20),
        Wrap(
          spacing: 20,
          runSpacing: 12,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Semantics(
              liveRegion: true,
              child: Text(
                '$resultCount of $totalCount projects',
                style: const TextStyle(fontSize: 13, height: 1.6),
              ),
            ),
            SegmentedButton<ProjectPresentation>(
              showSelectedIcon: false,
              style: SegmentedButton.styleFrom(
                foregroundColor: AppColors.kBlack,
                selectedForegroundColor: AppColors.kBlack,
                selectedBackgroundColor: AppColors.kPrimary,
                textStyle: const TextStyle(fontSize: 13),
              ),
              segments: const [
                ButtonSegment(
                  value: ProjectPresentation.gallery,
                  label: Text('Gallery'),
                  icon: Icon(Icons.view_carousel_outlined, size: 18),
                  tooltip: 'Browse the animated horizontal gallery',
                ),
                ButtonSegment(
                  value: ProjectPresentation.grid,
                  label: Text('Grid'),
                  icon: Icon(Icons.grid_view_outlined, size: 18),
                  tooltip: 'Browse all matching projects vertically',
                ),
              ],
              selected: {presentation},
              onSelectionChanged: (selection) =>
                  onPresentationChanged(selection.first),
            ),
            if (query.isActive)
              TextButton.icon(
                onPressed: onReset,
                style: TextButton.styleFrom(foregroundColor: AppColors.kBlack),
                icon: const Icon(Icons.restart_alt, size: 18),
                label: const Text('Reset filters'),
              ),
          ],
        ),
      ],
    );
  }
}
