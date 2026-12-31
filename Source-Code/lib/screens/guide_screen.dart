import 'package:material_ui/material_ui.dart';

import 'achievements_screen.dart';
import 'country_profiles_screen.dart';
import 'culture_match_game_screen.dart';
import 'culture_quiz_screen.dart';

class _LearningModule {
  const _LearningModule({
    required this.title,
    required this.subtitle,
    required this.duration,
    required this.icon,
    required this.summary,
    required this.keyPoints,
  });

  final String title;
  final String subtitle;
  final String duration;
  final IconData icon;
  final String summary;
  final List<String> keyPoints;
}

class GuideScreen extends StatelessWidget {
  const GuideScreen({super.key});

  static const List<_LearningModule> _modules = [
    _LearningModule(
      title: 'Water Heritage & Culture',
      subtitle: 'Traditional rainwater systems across regions',
      duration: '3 min read',
      icon: Icons.public_rounded,
      summary:
          'Communities around the world have harvested rainwater for centuries '
          'using stepwells, rooftop cisterns, and courtyard tanks to build '
          'climate resilience.',
      keyPoints: [
        'Traditional stepwells and tanks slow runoff and recharge groundwater.',
        'Shared water culture encourages conservation during dry seasons.',
        'Modern rooftop harvesting combines heritage wisdom with clean filtration.',
      ],
    ),
    _LearningModule(
      title: 'Roof Runoff Basics',
      subtitle: 'How surface material affects yield',
      duration: '4 min read',
      icon: Icons.roofing_rounded,
      summary:
          'Smooth, non-porous roofs collect more rainwater than rough or '
          'planted surfaces. Choosing the right coefficient gives accurate estimates.',
      keyPoints: [
        'Metal / Tin roofs capture up to 90% of incident rainfall.',
        'Concrete / RCC roofs typically average 85% efficiency.',
        'Clay tiles and green roofs absorb more water before runoff begins.',
      ],
    ),
    _LearningModule(
      title: 'First-Flush & Filtration',
      subtitle: 'Keeping stored rainwater clean and safe',
      duration: '3 min read',
      icon: Icons.filter_alt_rounded,
      summary:
          'The first few millimeters of rain wash dust, leaves, and debris from '
          'the roof. Diverting this initial flow dramatically improves water quality.',
      keyPoints: [
        'Install a leaf mesh screen at the gutter inlet.',
        'Use a first-flush diverter to discard the initial dirty runoff.',
        'Clean storage tanks and gutters before the monsoon season.',
      ],
    ),
    _LearningModule(
      title: 'Storage & Tank Sizing',
      subtitle: 'Planning capacity for year-round use',
      duration: '2 min read',
      icon: Icons.water_rounded,
      summary:
          'Balancing tank size with roof yield and household demand avoids '
          'overflow waste while keeping installation costs practical.',
      keyPoints: [
        'A common starting rule is ~20% of annual harvestable volume.',
        'Round up to standard tank sizes (multiples of 500 L).',
        'Pair elevated tanks with overflow recharge pits when space allows.',
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 18, 20, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Learning Guide',
                      style: theme.textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Water culture, conservation & harvesting essentials',
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [colors.primary, colors.tertiary],
                        ),
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: const Icon(
                              Icons.auto_stories_rounded,
                              color: Colors.white,
                              size: 30,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  '4 CURATED MODULES',
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 0.8,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                const Text(
                                  'Build a sustainable water habit',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Wrap(
                                  spacing: 8,
                                  runSpacing: 6,
                                  children: [
                                    FilledButton.tonalIcon(
                                      onPressed: () =>
                                          Navigator.of(context).push(
                                        MaterialPageRoute<void>(
                                          builder: (_) =>
                                              const CountryProfilesScreen(),
                                        ),
                                      ),
                                      style: FilledButton.styleFrom(
                                        backgroundColor: Colors.white,
                                        foregroundColor: colors.primary,
                                        visualDensity: VisualDensity.compact,
                                      ),
                                      icon: const Icon(Icons.public_rounded,
                                          size: 18),
                                      label: const Text('Explore countries'),
                                    ),
                                    FilledButton.tonalIcon(
                                      onPressed: () =>
                                          Navigator.of(context).push(
                                        MaterialPageRoute<void>(
                                          builder: (_) =>
                                              const CultureMatchGameScreen(),
                                        ),
                                      ),
                                      style: FilledButton.styleFrom(
                                        backgroundColor: Colors.white
                                            .withValues(alpha: 0.2),
                                        foregroundColor: Colors.white,
                                        visualDensity: VisualDensity.compact,
                                      ),
                                      icon: const Icon(
                                          Icons.extension_rounded,
                                          size: 18),
                                      label: const Text('Play game'),
                                    ),
                                    FilledButton.tonalIcon(
                                      onPressed: () =>
                                          Navigator.of(context).push(
                                        MaterialPageRoute<void>(
                                          builder: (_) =>
                                              const CultureQuizScreen(),
                                        ),
                                      ),
                                      style: FilledButton.styleFrom(
                                        backgroundColor: Colors.white
                                            .withValues(alpha: 0.2),
                                        foregroundColor: Colors.white,
                                        visualDensity: VisualDensity.compact,
                                      ),
                                      icon: const Icon(Icons.quiz_rounded,
                                          size: 18),
                                      label: const Text('Take quiz'),
                                    ),
                                    FilledButton.tonalIcon(
                                      onPressed: () =>
                                          Navigator.of(context).push(
                                        MaterialPageRoute<void>(
                                          builder: (_) =>
                                              const AchievementsScreen(),
                                        ),
                                      ),
                                      style: FilledButton.styleFrom(
                                        backgroundColor: Colors.white
                                            .withValues(alpha: 0.2),
                                        foregroundColor: Colors.white,
                                        visualDensity: VisualDensity.compact,
                                      ),
                                      icon: const Icon(
                                          Icons.military_tech_rounded,
                                          size: 18),
                                      label: const Text('Badges'),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
              sliver: SliverList.separated(
                itemCount: _modules.length,
                separatorBuilder: (_, _) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final module = _modules[index];
                  return _ModuleCard(module: module);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ModuleCard extends StatelessWidget {
  const _ModuleCard({required this.module});

  final _LearningModule module;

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
      child: ExpansionTile(
        tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        shape: const Border(),
        collapsedShape: const Border(),
        leading: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: colors.primaryContainer,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(module.icon, color: colors.onPrimaryContainer),
        ),
        title: Text(
          module.title,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 2),
          child: Text(
            '${module.subtitle} • ${module.duration}',
            style: theme.textTheme.bodySmall?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
        ),
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              module.summary,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurface,
                height: 1.45,
              ),
            ),
          ),
          const SizedBox(height: 12),
          ...module.keyPoints.map(
            (point) => Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 3),
                    child: Icon(
                      Icons.check_circle_rounded,
                      size: 16,
                      color: colors.primary,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      point,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
