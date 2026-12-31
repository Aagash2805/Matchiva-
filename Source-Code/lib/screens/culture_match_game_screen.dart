import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../core/country_culture_data.dart';

class _MatchPair {
  const _MatchPair({required this.country, required this.tradition});

  final String country;
  final String tradition;
}

class CultureMatchGameScreen extends StatefulWidget {
  const CultureMatchGameScreen({super.key});

  @override
  State<CultureMatchGameScreen> createState() => _CultureMatchGameScreenState();
}

enum _GameMode { traditions, festivals, foods, clothing }

class _CultureMatchGameScreenState extends State<CultureMatchGameScreen> {
  static const List<_MatchPair> _traditionPairs = [
    _MatchPair(country: 'India', tradition: 'Stepwells & Tankas'),
    _MatchPair(country: 'Japan', tradition: 'Rain Chains (Kusari-doi)'),
    _MatchPair(country: 'Greece', tradition: 'Island Lime Cisterns'),
    _MatchPair(country: 'Italy', tradition: 'Venetian Wells (Pozzi)'),
    _MatchPair(country: 'Spain', tradition: 'Courtyard Aljibes'),
    _MatchPair(country: 'Peru', tradition: 'Amunas (Water Sowing)'),
    _MatchPair(country: 'Australia', tradition: 'Outback Rain Tanks'),
    _MatchPair(country: 'Kenya', tradition: 'Sand Dams & Roof Tanks'),
  ];

  static const List<_MatchPair> _festivalPairs = [
    _MatchPair(country: 'India', tradition: 'Diwali & Holi'),
    _MatchPair(country: 'Japan', tradition: 'Hanami & Obon'),
    _MatchPair(country: 'China', tradition: 'Lunar New Year'),
    _MatchPair(country: 'Mexico', tradition: 'Día de los Muertos'),
    _MatchPair(country: 'Italy', tradition: 'Carnevale di Venezia'),
    _MatchPair(country: 'Greece', tradition: 'Apokries Carnival'),
    _MatchPair(country: 'Spain', tradition: 'La Tomatina'),
    _MatchPair(country: 'Brazil', tradition: 'Rio Carnival'),
  ];

  static const List<_MatchPair> _foodPairs = [
    _MatchPair(country: 'India', tradition: 'Dosa & Biryani'),
    _MatchPair(country: 'Japan', tradition: 'Sushi & Ramen'),
    _MatchPair(country: 'China', tradition: 'Dim Sum & Dumplings'),
    _MatchPair(country: 'Mexico', tradition: 'Tacos & Mole'),
    _MatchPair(country: 'Italy', tradition: 'Pasta & Pizza'),
    _MatchPair(country: 'Greece', tradition: 'Moussaka & Feta'),
    _MatchPair(country: 'Spain', tradition: 'Paella & Tapas'),
    _MatchPair(country: 'Brazil', tradition: 'Feijoada & Pão de Queijo'),
  ];

  static const List<_MatchPair> _clothingPairs = [
    _MatchPair(country: 'India', tradition: 'Saree & Kurta'),
    _MatchPair(country: 'Japan', tradition: 'Kimono & Yukata'),
    _MatchPair(country: 'China', tradition: 'Hanfu & Qipao'),
    _MatchPair(country: 'Mexico', tradition: 'Huipil & Charro Suit'),
    _MatchPair(country: 'Greece', tradition: 'Fustanella & Linen'),
    _MatchPair(country: 'Spain', tradition: 'Flamenco Dress'),
    _MatchPair(country: 'Morocco', tradition: 'Djellaba & Kaftan'),
    _MatchPair(country: 'Peru', tradition: 'Pollera & Poncho'),
  ];

  _GameMode _mode = _GameMode.traditions;
  late List<_MatchPair> _roundPairs;
  late List<String> _shuffledTraditions;
  final Set<String> _matchedCountries = {};
  String? _selectedCountry;
  String? _selectedTradition;
  int _moves = 0;
  int _score = 0;
  int _streak = 0;
  int _bestStreak = 0;
  String? _feedbackText;
  bool _feedbackSuccess = true;

  @override
  void initState() {
    super.initState();
    _startNewRound();
  }

  void _startNewRound() {
    final random = Random();
    final source = switch (_mode) {
      _GameMode.traditions => _traditionPairs,
      _GameMode.festivals => _festivalPairs,
      _GameMode.foods => _foodPairs,
      _GameMode.clothing => _clothingPairs,
    };
    final copy = List<_MatchPair>.from(source)..shuffle(random);
    _roundPairs = copy.take(6).toList();
    _shuffledTraditions = _roundPairs.map((p) => p.tradition).toList()
      ..shuffle(random);
    _matchedCountries.clear();
    _selectedCountry = null;
    _selectedTradition = null;
    _moves = 0;
    _score = 0;
    _streak = 0;
    _bestStreak = 0;
    _feedbackText = null;
  }

  void _checkMatch() {
    if (_selectedCountry == null || _selectedTradition == null) return;
    _moves++;

    final match = _roundPairs.any(
      (p) =>
          p.country == _selectedCountry && p.tradition == _selectedTradition,
    );

    if (match) {
      final matched = _selectedCountry!;
      final bonus = _streak > 0 ? 25 : 0;
      final points = 100 + bonus;
      setState(() {
        _matchedCountries.add(matched);
        _streak++;
        if (_streak > _bestStreak) _bestStreak = _streak;
        _score += points;
        _feedbackSuccess = true;
        _feedbackText = bonus > 0
            ? 'Match! +$points (streak x$_streak bonus)'
            : 'Great match! +$points';
        _selectedCountry = null;
        _selectedTradition = null;
      });
    } else {
      setState(() {
        _streak = 0;
        _score = max(0, _score - 10);
        _feedbackSuccess = false;
        _feedbackText = 'Not a match — try again! (-10)';
        _selectedCountry = null;
        _selectedTradition = null;
      });
    }
  }

  bool _isTraditionMatched(String tradition) {
    return _roundPairs.any(
      (p) => p.tradition == tradition && _matchedCountries.contains(p.country),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isComplete = _matchedCountries.length == _roundPairs.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Culture Match Game'),
        actions: [
          IconButton(
            tooltip: 'Restart',
            icon: const Icon(Icons.refresh_rounded),
            onPressed: () => setState(_startNewRound),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  ChoiceChip(
                    label: const Text('Traditions'),
                    selected: _mode == _GameMode.traditions,
                    onSelected: (_) {
                      if (_mode != _GameMode.traditions) {
                        setState(() {
                          _mode = _GameMode.traditions;
                          _startNewRound();
                        });
                      }
                    },
                  ),
                  ChoiceChip(
                    label: const Text('Festivals'),
                    selected: _mode == _GameMode.festivals,
                    onSelected: (_) {
                      if (_mode != _GameMode.festivals) {
                        setState(() {
                          _mode = _GameMode.festivals;
                          _startNewRound();
                        });
                      }
                    },
                  ),
                  ChoiceChip(
                    label: const Text('Food'),
                    selected: _mode == _GameMode.foods,
                    onSelected: (_) {
                      if (_mode != _GameMode.foods) {
                        setState(() {
                          _mode = _GameMode.foods;
                          _startNewRound();
                        });
                      }
                    },
                  ),
                  ChoiceChip(
                    label: const Text('Clothing'),
                    selected: _mode == _GameMode.clothing,
                    onSelected: (_) {
                      if (_mode != _GameMode.clothing) {
                        setState(() {
                          _mode = _GameMode.clothing;
                          _startNewRound();
                        });
                      }
                    },
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Matched: ${_matchedCountries.length}/${_roundPairs.length}',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    'Score: $_score',
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: colors.primary,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    'Moves: $_moves',
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              if (_feedbackText != null) ...[
                const SizedBox(height: 8),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: _feedbackSuccess
                        ? colors.secondaryContainer
                        : colors.errorContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        _feedbackSuccess
                            ? Icons.check_circle_rounded
                            : Icons.info_outline_rounded,
                        size: 18,
                        color: _feedbackSuccess
                            ? colors.onSecondaryContainer
                            : colors.onErrorContainer,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          _feedbackText!,
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: _feedbackSuccess
                                ? colors.onSecondaryContainer
                                : colors.onErrorContainer,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 8),
              LinearProgressIndicator(
                value: _roundPairs.isEmpty
                    ? 0
                    : _matchedCountries.length / _roundPairs.length,
                borderRadius: BorderRadius.circular(8),
              ),
              const SizedBox(height: 16),
              if (isComplete) ...[
                const Spacer(),
                Card(
                  elevation: 0,
                  color: colors.primaryContainer,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      children: [
                        Icon(
                          Icons.emoji_events_rounded,
                          size: 56,
                          color: colors.onPrimaryContainer,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'All Matched!',
                          style: theme.textTheme.headlineSmall?.copyWith(
                            color: colors.onPrimaryContainer,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Score: $_score • Moves: $_moves • Best streak: $_bestStreak',
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colors.onPrimaryContainer,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Accuracy: ${_moves == 0 ? 100 : ((_roundPairs.length / _moves) * 100).round()}%',
                          style: theme.textTheme.labelLarge?.copyWith(
                            color: colors.onPrimaryContainer,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 18),
                        FilledButton.icon(
                          onPressed: () => setState(_startNewRound),
                          icon: const Icon(Icons.replay_rounded),
                          label: const Text('Play again'),
                        ),
                      ],
                    ),
                  ),
                ),
                const Spacer(),
              ] else ...[
                Text(
                  switch (_mode) {
                    _GameMode.traditions =>
                      'Tap a country and its matching water tradition.',
                    _GameMode.festivals =>
                      'Tap a country and its matching festival.',
                    _GameMode.foods =>
                      'Tap a country and its matching traditional food.',
                    _GameMode.clothing =>
                      'Tap a country and its matching traditional clothing.',
                  },
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 12),
                Expanded(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: ListView.separated(
                          itemCount: _roundPairs.length,
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: 10),
                          itemBuilder: (context, index) {
                            final country = _roundPairs[index].country;
                            final matched =
                                _matchedCountries.contains(country);
                            final selected = _selectedCountry == country;
                            return _MatchTile(
                              label:
                                  '${CountryCultureData.flagFor(country)} $country',
                              matched: matched,
                              selected: selected,
                              onTap: matched
                                  ? null
                                  : () {
                                      setState(() => _selectedCountry = country);
                                      _checkMatch();
                                    },
                            );
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ListView.separated(
                          itemCount: _shuffledTraditions.length,
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: 10),
                          itemBuilder: (context, index) {
                            final tradition = _shuffledTraditions[index];
                            final matched = _isTraditionMatched(tradition);
                            final selected = _selectedTradition == tradition;
                            return _MatchTile(
                              label: tradition,
                              matched: matched,
                              selected: selected,
                              onTap: matched
                                  ? null
                                  : () {
                                      setState(
                                        () => _selectedTradition = tradition,
                                      );
                                      _checkMatch();
                                    },
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _MatchTile extends StatelessWidget {
  const _MatchTile({
    required this.label,
    required this.matched,
    required this.selected,
    this.onTap,
  });

  final String label;
  final bool matched;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final Color bgColor;
    final Color borderColor;
    final Color textColor;

    if (matched) {
      bgColor = colors.secondaryContainer.withValues(alpha: 0.6);
      borderColor = colors.secondary;
      textColor = colors.onSecondaryContainer;
    } else if (selected) {
      bgColor = colors.primaryContainer;
      borderColor = colors.primary;
      textColor = colors.onPrimaryContainer;
    } else {
      bgColor = colors.surfaceContainerLow;
      borderColor = colors.outlineVariant;
      textColor = colors.onSurface;
    }

    return Material(
      color: bgColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: borderColor, width: selected ? 2 : 1),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: textColor,
                    fontWeight:
                        selected || matched ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
              ),
              if (matched)
                Icon(Icons.check_circle_rounded, size: 18, color: textColor),
            ],
          ),
        ),
      ),
    );
  }
}
