import 'package:material_ui/material_ui.dart';

import '../services/progress_service.dart';

class _DailyChallenge {
  const _DailyChallenge({
    required this.topic,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String topic;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}

class DailyChallengeScreen extends StatefulWidget {
  const DailyChallengeScreen({super.key});

  @override
  State<DailyChallengeScreen> createState() => _DailyChallengeScreenState();
}

class _DailyChallengeScreenState extends State<DailyChallengeScreen> {
  static const List<_DailyChallenge> _challenges = [
    _DailyChallenge(
      topic: 'Water Heritage',
      question:
          'Which city used sand-filtered plazas called "pozzi" to collect rainwater?',
      options: ['Venice', 'Tokyo', 'Cairo', 'Lima'],
      correctIndex: 0,
      explanation:
          'Historic Venetian squares filtered rain through layers of sand into central stone wellheads.',
    ),
    _DailyChallenge(
      topic: 'Festivals',
      question: 'Which festival is celebrated in India with colors and spring greetings?',
      options: ['Obon', 'Holi', 'Hanami', 'Apokries'],
      correctIndex: 1,
      explanation:
          'Holi marks the arrival of spring in India with vibrant colored powders and community gatherings.',
    ),
    _DailyChallenge(
      topic: 'Traditional Food',
      question: 'Pão de queijo and feijoada are beloved dishes from which country?',
      options: ['Spain', 'Morocco', 'Brazil', 'Greece'],
      correctIndex: 2,
      explanation:
          'Both cheese bread (pão de queijo) and black bean stew (feijoada) are staples of Brazil.',
    ),
    _DailyChallenge(
      topic: 'Traditional Clothing',
      question: 'The "djellaba" is a traditional hooded robe worn in which country?',
      options: ['Morocco', 'Japan', 'Peru', 'Australia'],
      correctIndex: 0,
      explanation:
          'The loose-fitting djellaba provides shade and airflow in North African climates like Morocco.',
    ),
    _DailyChallenge(
      topic: 'Conservation',
      question: 'What is the purpose of a first-flush diverter in rooftop harvesting?',
      options: [
        'Heat the water',
        'Discard initial dusty runoff',
        'Pump water uphill',
        'Add minerals',
      ],
      correctIndex: 1,
      explanation:
          'Diverting the first few millimeters of rain removes dust and debris before water enters the tank.',
    ),
  ];

  final ProgressService _progressService = ProgressService();
  int? _selectedOption;
  bool _rewardClaimed = false;

  _DailyChallenge get _todayChallenge {
    final now = DateTime.now();
    final daySeed = now.year * 366 + now.month * 31 + now.day;
    return _challenges[daySeed % _challenges.length];
  }

  Future<void> _selectOption(int index) async {
    if (_selectedOption != null) return;
    final isCorrect = index == _todayChallenge.correctIndex;
    setState(() {
      _selectedOption = index;
    });

    if (isCorrect && !_rewardClaimed) {
      await _progressService.addXp(50);
      if (mounted) {
        setState(() => _rewardClaimed = true);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final challenge = _todayChallenge;
    final answered = _selectedOption != null;
    final isCorrect = _selectedOption == challenge.correctIndex;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Daily Challenge'),
      ),
      body: SafeArea(
        child: ListView(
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
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(
                      Icons.bolt_rounded,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          challenge.topic.toUpperCase(),
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.8,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Earn +50 XP today',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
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
              challenge.question,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
                height: 1.35,
              ),
            ),
            const SizedBox(height: 18),
            ...List.generate(challenge.options.length, (index) {
              final selected = _selectedOption == index;
              final correct = index == challenge.correctIndex;

              Color bgColor = colors.surfaceContainerLow;
              Color borderColor = colors.outlineVariant;
              Color textColor = colors.onSurface;
              IconData? trailing;

              if (answered) {
                if (correct) {
                  bgColor = colors.secondaryContainer;
                  borderColor = colors.secondary;
                  textColor = colors.onSecondaryContainer;
                  trailing = Icons.check_circle_rounded;
                } else if (selected) {
                  bgColor = colors.errorContainer;
                  borderColor = colors.error;
                  textColor = colors.onErrorContainer;
                  trailing = Icons.cancel_rounded;
                }
              }

              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Material(
                  color: bgColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: BorderSide(
                      color: borderColor,
                      width: answered && (correct || selected) ? 2 : 1,
                    ),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: answered ? null : () => _selectOption(index),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              challenge.options[index],
                              style: theme.textTheme.bodyLarge?.copyWith(
                                color: textColor,
                                fontWeight: selected || correct
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                              ),
                            ),
                          ),
                          if (trailing != null) Icon(trailing, color: textColor),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }),
            if (answered) ...[
              const SizedBox(height: 10),
              Card(
                elevation: 0,
                color: isCorrect
                    ? colors.secondaryContainer.withValues(alpha: 0.6)
                    : colors.surfaceContainerHigh,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isCorrect
                            ? 'Correct! +50 XP added to your profile.'
                            : 'Good try! Here is why:',
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        challenge.explanation,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colors.onSurfaceVariant,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
