import 'package:material_ui/material_ui.dart';

import 'quiz_result_screen.dart';

enum _QuizDifficulty { easy, medium, hard }

class _QuizQuestion {
  const _QuizQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}

class CultureQuizScreen extends StatefulWidget {
  const CultureQuizScreen({super.key});

  @override
  State<CultureQuizScreen> createState() => _CultureQuizScreenState();
}

class _CultureQuizScreenState extends State<CultureQuizScreen> {
  static const Map<_QuizDifficulty, List<_QuizQuestion>> _bank = {
    _QuizDifficulty.easy: [
      _QuizQuestion(
        question: 'Which festival is famously celebrated in Mexico in November?',
        options: ['Holi', 'Obon', 'Día de los Muertos', 'Rio Carnival'],
        correctIndex: 2,
        explanation:
            'Día de los Muertos honors ancestors with colorful altars, marigolds, and shared meals.',
      ),
      _QuizQuestion(
        question: 'Which traditional garment is widely worn in Japan?',
        options: ['Saree', 'Kimono', 'Djellaba', 'Fustanella'],
        correctIndex: 1,
        explanation:
            'The kimono (and lighter summer yukata) is a traditional wrapped garment worn in Japan.',
      ),
      _QuizQuestion(
        question: 'Paella and tapas are iconic traditional foods from which country?',
        options: ['Italy', 'Greece', 'Spain', 'Brazil'],
        correctIndex: 2,
        explanation:
            'Spain is famous for Valencia-born paella and small shared plates known as tapas.',
      ),
      _QuizQuestion(
        question: 'When is UN World Water Day celebrated globally?',
        options: ['January 1', 'March 22', 'June 5', 'October 16'],
        correctIndex: 1,
        explanation:
            'World Water Day is observed every year on March 22 to promote sustainable water stewardship.',
      ),
      _QuizQuestion(
        question: 'Sushi and ramen are traditional dishes from which country?',
        options: ['Japan', 'India', 'Italy', 'Kenya'],
        correctIndex: 0,
        explanation:
            'Both sushi and ramen are staple culinary traditions of Japan.',
      ),
    ],
    _QuizDifficulty.medium: [
      _QuizQuestion(
        question:
            'Which traditional structure in India stores monsoon rainwater and keeps it cool underground?',
        options: ['Aljibe', 'Stepwell (Baori)', 'Rain Chain', 'Water Butt'],
        correctIndex: 1,
        explanation:
            'Stepwells (baoris) and tankas in Rajasthan and Gujarat store monsoon runoff for dry seasons.',
      ),
      _QuizQuestion(
        question:
            'What are decorative Japanese rain chains called that guide rainwater from roofs?',
        options: ['Kusari-doi', 'Amunas', 'Pozzi', 'Matfia'],
        correctIndex: 0,
        explanation:
            'Kusari-doi are ornamental chains that channel rooftop rain gracefully into courtyard basins.',
      ),
      _QuizQuestion(
        question: 'Which roof material typically has the highest rainwater runoff efficiency?',
        options: ['Green Roof', 'Clay Tile', 'Asphalt Shingle', 'Metal / Tin'],
        correctIndex: 3,
        explanation:
            'Smooth metal/tin roofs capture roughly 90% of rainfall with minimal absorption.',
      ),
      _QuizQuestion(
        question: 'Which traditional dish is a signature meal of Brazil?',
        options: ['Moussaka', 'Feijoada', 'Dim Sum', 'Dosa'],
        correctIndex: 1,
        explanation:
            'Feijoada is a hearty black bean stew widely considered Brazil’s national dish.',
      ),
      _QuizQuestion(
        question: 'What are traditional rainwater cisterns in Andalusia, Spain called?',
        options: ['Aljibes', 'Wewas', 'Polders', 'Tankas'],
        correctIndex: 0,
        explanation:
            'Vaulted brick cisterns called aljibes store winter rain beneath tiled courtyards.',
      ),
    ],
    _QuizDifficulty.hard: [
      _QuizQuestion(
        question:
            'In Peru, what pre-Inca system channels highland rain into stone trenches to recharge springs?',
        options: ['Amunas', 'Aljibes', 'Tankas', 'Polders'],
        correctIndex: 0,
        explanation:
            'Amunas divert seasonal storm runoff into porous slopes so springs stay fed months later.',
      ),
      _QuizQuestion(
        question: 'What is the traditional interconnected village reservoir system in Sri Lanka called?',
        options: ['Matfia', 'Wewas (Tank Cascade)', 'Pozzi', 'Kusari-doi'],
        correctIndex: 1,
        explanation:
            'Sri Lanka’s village tank cascade system (wewas) links reservoirs to support paddy fields year-round.',
      ),
      _QuizQuestion(
        question:
            'Which North African country is known for plastered underground "matfia" rainwater cisterns?',
        options: ['Kenya', 'Morocco', 'Nigeria', 'South Africa'],
        correctIndex: 1,
        explanation:
            'Arid regions of Morocco construct waterproofed matfia vaults to preserve scarce storm runoff.',
      ),
      _QuizQuestion(
        question: 'How were historic Venetian squares (pozzi) designed to purify rainwater?',
        options: [
          'Boiling tanks',
          'Sub-pavement sand filtration',
          'Rooftop charcoal nets',
          'Evaporation pans',
        ],
        correctIndex: 1,
        explanation:
            'Rainwater seeped through layers of sand beneath stone plazas before reaching central wellheads.',
      ),
      _QuizQuestion(
        question:
            'Using the formula Area (m²) × Rainfall (mm) × Coefficient, how many liters does 1 mm of rain on 1 m² yield?',
        options: ['0.1 L', '1 L', '10 L', '100 L'],
        correctIndex: 1,
        explanation:
            '1 millimeter of rainfall over 1 square meter equals exactly 1 liter of water before runoff losses.',
      ),
    ],
  };

  _QuizDifficulty _difficulty = _QuizDifficulty.easy;
  int _currentIndex = 0;
  int? _selectedOption;
  int _score = 0;
  bool _finished = false;

  List<_QuizQuestion> get _questions => _bank[_difficulty]!;

  void _selectDifficulty(_QuizDifficulty difficulty) {
    if (_difficulty == difficulty) return;
    setState(() {
      _difficulty = difficulty;
      _currentIndex = 0;
      _selectedOption = null;
      _score = 0;
      _finished = false;
    });
  }

  void _selectOption(int index) {
    if (_selectedOption != null) return;
    setState(() {
      _selectedOption = index;
      if (index == _questions[_currentIndex].correctIndex) {
        _score++;
      }
    });
  }

  void _nextQuestion() {
    if (_currentIndex + 1 >= _questions.length) {
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => QuizResultScreen(
            difficulty: _difficultyLabel(_difficulty),
            score: _score,
            totalQuestions: _questions.length,
            onRetry: _restart,
          ),
        ),
      );
    } else {
      setState(() {
        _currentIndex++;
        _selectedOption = null;
      });
    }
  }

  void _restart() {
    setState(() {
      _currentIndex = 0;
      _selectedOption = null;
      _score = 0;
      _finished = false;
    });
  }

  String _difficultyLabel(_QuizDifficulty d) => switch (d) {
        _QuizDifficulty.easy => 'Easy',
        _QuizDifficulty.medium => 'Medium',
        _QuizDifficulty.hard => 'Hard',
      };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Culture Quiz'),
        actions: [
          IconButton(
            tooltip: 'Restart',
            icon: const Icon(Icons.refresh_rounded),
            onPressed: _restart,
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: _QuizDifficulty.values.map((d) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(_difficultyLabel(d)),
                      selected: _difficulty == d,
                      onSelected: (_) => _selectDifficulty(d),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 12),
              if (_finished)
                Expanded(
                  child: Center(
                    child: Card(
                      elevation: 0,
                      color: colors.primaryContainer,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(28),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.workspace_premium_rounded,
                              size: 60,
                              color: colors.onPrimaryContainer,
                            ),
                            const SizedBox(height: 12),
                            Text(
                              '${_difficultyLabel(_difficulty)} Quiz Complete!',
                              textAlign: TextAlign.center,
                              style: theme.textTheme.headlineSmall?.copyWith(
                                color: colors.onPrimaryContainer,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'You scored $_score / ${_questions.length}',
                              style: theme.textTheme.titleMedium?.copyWith(
                                color: colors.onPrimaryContainer,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Accuracy: ${((_score / _questions.length) * 100).round()}%',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: colors.onPrimaryContainer,
                              ),
                            ),
                            const SizedBox(height: 20),
                            FilledButton.icon(
                              onPressed: _restart,
                              icon: const Icon(Icons.replay_rounded),
                              label: const Text('Play again'),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                )
              else
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Question ${_currentIndex + 1} of ${_questions.length}',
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
                        ],
                      ),
                      const SizedBox(height: 8),
                      LinearProgressIndicator(
                        value: (_currentIndex + 1) / _questions.length,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        _questions[_currentIndex].question,
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                          height: 1.3,
                        ),
                      ),
                      const SizedBox(height: 20),
                      ...List.generate(
                        _questions[_currentIndex].options.length,
                        (index) {
                          final q = _questions[_currentIndex];
                          final answered = _selectedOption != null;
                          final isSelected = _selectedOption == index;
                          final isCorrect = index == q.correctIndex;

                          Color bgColor = colors.surfaceContainerLow;
                          Color borderColor = colors.outlineVariant;
                          Color textColor = colors.onSurface;
                          IconData? trailingIcon;

                          if (answered) {
                            if (isCorrect) {
                              bgColor = colors.secondaryContainer;
                              borderColor = colors.secondary;
                              textColor = colors.onSecondaryContainer;
                              trailingIcon = Icons.check_circle_rounded;
                            } else if (isSelected) {
                              bgColor = colors.errorContainer;
                              borderColor = colors.error;
                              textColor = colors.onErrorContainer;
                              trailingIcon = Icons.cancel_rounded;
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
                                  width: answered && (isCorrect || isSelected)
                                      ? 2
                                      : 1,
                                ),
                              ),
                              clipBehavior: Clip.antiAlias,
                              child: InkWell(
                                onTap:
                                    answered ? null : () => _selectOption(index),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 14,
                                  ),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          q.options[index],
                                          style: theme.textTheme.bodyLarge
                                              ?.copyWith(
                                            color: textColor,
                                            fontWeight: isSelected || isCorrect
                                                ? FontWeight.w700
                                                : FontWeight.w500,
                                          ),
                                        ),
                                      ),
                                      if (trailingIcon != null)
                                        Icon(trailingIcon, color: textColor),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                      if (_selectedOption != null) ...[
                        const SizedBox(height: 8),
                        Card(
                          elevation: 0,
                          color: colors.surfaceContainerHigh,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(14),
                            child: Text(
                              _questions[_currentIndex].explanation,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: colors.onSurfaceVariant,
                                height: 1.4,
                              ),
                            ),
                          ),
                        ),
                      ],
                      const Spacer(),
                      FilledButton.icon(
                        onPressed:
                            _selectedOption == null ? null : _nextQuestion,
                        icon: Icon(
                          _currentIndex + 1 >= _questions.length
                              ? Icons.flag_rounded
                              : Icons.arrow_forward_rounded,
                        ),
                        label: Text(
                          _currentIndex + 1 >= _questions.length
                              ? 'See results'
                              : 'Next question',
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
