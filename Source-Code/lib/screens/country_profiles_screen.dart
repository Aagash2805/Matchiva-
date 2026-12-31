import 'package:material_ui/material_ui.dart';

import '../core/country_culture_data.dart';
import '../models/country_culture_profile.dart';
import 'country_detail_screen.dart';

class CountryProfilesScreen extends StatefulWidget {
  const CountryProfilesScreen({super.key});

  @override
  State<CountryProfilesScreen> createState() => _CountryProfilesScreenState();
}

class _CountryProfilesScreenState extends State<CountryProfilesScreen> {
  static const List<String> _categories = [
    'All Topics',
    'Rooftop',
    'Cistern',
    'Garden / Pit',
    'Community',
  ];

  final TextEditingController _searchController = TextEditingController();
  String _selectedRegion = 'All';
  String _selectedCategory = 'All Topics';
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  bool _matchesCategory(CountryCultureProfile profile) {
    if (_selectedCategory == 'All Topics') return true;
    final combined =
        '${profile.tradition} ${profile.summary} ${profile.keyPractice}'
            .toLowerCase();
    switch (_selectedCategory) {
      case 'Rooftop':
        return combined.contains('roof') || combined.contains('gutter');
      case 'Cistern':
        return combined.contains('cistern') ||
            combined.contains('tank') ||
            combined.contains('vault') ||
            combined.contains('cellar');
      case 'Garden / Pit':
        return combined.contains('garden') ||
            combined.contains('pit') ||
            combined.contains('bioswale') ||
            combined.contains('butt');
      case 'Community':
        return combined.contains('community') ||
            combined.contains('shared') ||
            combined.contains('village') ||
            combined.contains('global');
      default:
        return true;
    }
  }

  List<CountryCultureProfile> get _filteredProfiles {
    final q = _query.trim().toLowerCase();
    return CountryCultureData.profiles.where((profile) {
      final matchesRegion =
          _selectedRegion == 'All' || profile.region == _selectedRegion;
      final matchesCategory = _matchesCategory(profile);
      final matchesQuery = q.isEmpty ||
          profile.country.toLowerCase().contains(q) ||
          profile.region.toLowerCase().contains(q) ||
          profile.tradition.toLowerCase().contains(q) ||
          profile.summary.toLowerCase().contains(q) ||
          profile.keyPractice.toLowerCase().contains(q);
      return matchesRegion && matchesCategory && matchesQuery;
    }).toList();
  }

  void _resetFilters() {
    setState(() {
      _searchController.clear();
      _query = '';
      _selectedRegion = 'All';
      _selectedCategory = 'All Topics';
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final profiles = _filteredProfiles;
    final hasActiveFilters = _query.isNotEmpty ||
        _selectedRegion != 'All' ||
        _selectedCategory != 'All Topics';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Country Culture Profiles'),
        actions: [
          if (hasActiveFilters)
            TextButton(
              onPressed: _resetFilters,
              child: const Text('Reset'),
            ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: SearchBar(
              controller: _searchController,
              hintText: 'Search country, region, or tradition...',
              leading: const Icon(Icons.search_rounded),
              trailing: _query.isEmpty
                  ? null
                  : [
                      IconButton(
                        icon: const Icon(Icons.close_rounded),
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _query = '');
                        },
                      ),
                    ],
              elevation: const WidgetStatePropertyAll(0),
              backgroundColor:
                  WidgetStatePropertyAll(colors.surfaceContainerHigh),
              onChanged: (value) => setState(() => _query = value),
            ),
          ),
          SizedBox(
            height: 42,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              itemCount: CountryCultureData.regions.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final region = CountryCultureData.regions[index];
                return FilterChip(
                  label: Text(region),
                  selected: region == _selectedRegion,
                  onSelected: (_) => setState(() => _selectedRegion = region),
                );
              },
            ),
          ),
          const SizedBox(height: 6),
          SizedBox(
            height: 38,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              itemCount: _categories.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final category = _categories[index];
                return ChoiceChip(
                  label: Text(category),
                  selected: category == _selectedCategory,
                  visualDensity: VisualDensity.compact,
                  onSelected: (_) =>
                      setState(() => _selectedCategory = category),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 8, 18, 4),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                '${profiles.length} ${profiles.length == 1 ? 'profile' : 'profiles'} found',
                style: theme.textTheme.labelMedium?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ),
          ),
          Expanded(
            child: profiles.isEmpty
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.search_off_rounded,
                          size: 40,
                          color: colors.onSurfaceVariant,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'No matching country profiles',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 12),
                        FilledButton.tonal(
                          onPressed: _resetFilters,
                          child: const Text('Reset filters'),
                        ),
                      ],
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                    itemCount: profiles.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      return _CountryProfileCard(profile: profiles[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _CountryProfileCard extends StatelessWidget {
  const _CountryProfileCard({required this.profile});

  final CountryCultureProfile profile;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      elevation: 0,
      color: colors.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: colors.outlineVariant.withValues(alpha: 0.5)),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => CountryDetailScreen(profile: profile),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    CountryCultureData.flagFor(profile.country),
                    style: const TextStyle(fontSize: 22),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      profile.country,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: colors.primaryContainer,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      profile.region,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: colors.onPrimaryContainer,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                profile.tradition,
                style: theme.textTheme.titleSmall?.copyWith(
                  color: colors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                profile.summary,
                style: theme.textTheme.bodyMedium?.copyWith(
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.water_drop_outlined,
                    size: 16,
                    color: colors.onSurfaceVariant,
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      profile.keyPractice,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                profile.highlightStat,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: colors.secondary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
