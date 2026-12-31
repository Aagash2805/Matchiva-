import 'package:material_ui/material_ui.dart';

class _AchievementBadge {
  const _AchievementBadge({
    required this.title,
    required this.description,
    required this.rewardPoints,
    required this.progress,
    required this.icon,
  });

  final String title;
  final String description;
  final int rewardPoints;
  final double progress;
  final IconData icon;

  bool get unlocked => progress >= 1.0;
}

class AchievementsScreen extends StatelessWidget {
  const AchievementsScreen({super.key});

  static const List<_AchievementBadge> _badges = [
    _AchievementBadge(
      title: 'Water Explorer',
      description: 'Read all 4 rainwater & culture learning modules.',
      rewardPoints: 100,
      progress: 1.0,
      icon: Icons.explore_rounded,
    ),
    _AchievementBadge(
      title: 'Culture Scholar',
      description: 'Browse 5 or more country culture profiles.',
      rewardPoints: 150,
      progress: 1.0,
      icon: Icons.public_rounded,
    ),
    _AchievementBadge(
      title: 'Match Master',
      description: 'Complete a Culture Match game round.',
      rewardPoints: 200,
      progress: 0.75,
      icon: Icons.extension_rounded,
    ),
    _AchievementBadge(
      title: 'Festival Buff',
      description: 'Score 80%+ in the Festivals matching mode.',
      rewardPoints: 200,
      progress: 0.5,
      icon: Icons.celebration_rounded,
    ),
    _AchievementBadge(
      title: 'Quiz Champion',
      description: 'Score 5/5 on the Hard Culture Quiz.',
      rewardPoints: 300,
      progress: 0.4,
      icon: Icons.emoji_events_rounded,
    ),
    _AchievementBadge(
      title: 'Streak Hero',
      description: 'Build a 4-match winning streak without mistakes.',
      rewardPoints: 250,
      progress: 0.25,
      icon: Icons.local_fire_department_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final unlockedCount = _badges.where((b) => b.unlocked).length;
    final totalXp = _badges
        .where((b) => b.unlocked)
        .fold<int>(0, (sum, b) => sum + b.rewardPoints);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Badges & Rewards'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        children: [
          Container(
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
                    Icons.military_tech_rounded,
                    color: Colors.white,
                    size: 32,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'TOTAL REWARDS',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.8,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '$totalXp XP',
                        style: theme.textTheme.headlineSmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        '$unlockedCount of ${_badges.length} badges unlocked',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: Colors.white.withValues(alpha: 0.85),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Achievements',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          ..._badges.map(
            (badge) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _BadgeCard(badge: badge),
            ),
          ),
        ],
      ),
    );
  }
}

class _BadgeCard extends StatelessWidget {
  const _BadgeCard({required this.badge});

  final _AchievementBadge badge;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      elevation: 0,
      color: badge.unlocked
          ? colors.secondaryContainer.withValues(alpha: 0.45)
          : colors.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: badge.unlocked
              ? colors.secondary.withValues(alpha: 0.5)
              : colors.outlineVariant.withValues(alpha: 0.5),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: badge.unlocked
                    ? colors.primary
                    : colors.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(
                badge.icon,
                color: badge.unlocked
                    ? Colors.white
                    : colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          badge.title,
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      Text(
                        '+${badge.rewardPoints} XP',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: badge.unlocked
                              ? colors.primary
                              : colors.onSurfaceVariant,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    badge.description,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 8),
                  LinearProgressIndicator(
                    value: badge.progress,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
