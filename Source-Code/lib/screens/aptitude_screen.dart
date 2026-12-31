import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

enum _AptitudeTopic {
  numerical('Numerical Ability'),
  logical('Logical Reasoning'),
  verbal('Verbal Ability');

  const _AptitudeTopic(this.label);
  final String label;
}

class _AptitudeMcq {
  const _AptitudeMcq({
    required this.id,
    required this.topic,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String id;
  final _AptitudeTopic topic;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}

const List<_AptitudeMcq> _questions = [
  // Numerical Ability
  _AptitudeMcq(
    id: 'a1',
    topic: _AptitudeTopic.numerical,
    question:
        'A train 120m long passes a pole in 6 seconds. What is its speed in km/h?',
    options: ['54 km/h', '60 km/h', '72 km/h', '80 km/h'],
    correctIndex: 2,
    explanation: 'Speed = 120 / 6 = 20 m/s. Converting to km/h: 20 × 18/5 = 72 km/h.',
  ),
  _AptitudeMcq(
    id: 'a2',
    topic: _AptitudeTopic.numerical,
    question:
        'If 4 workers complete a task in 12 days, how many days will 6 workers take?',
    options: ['6 days', '8 days', '9 days', '10 days'],
    correctIndex: 1,
    explanation: 'Total work = 4 × 12 = 48 worker-days. With 6 workers: 48 / 6 = 8 days.',
  ),
  // Logical Reasoning
  _AptitudeMcq(
    id: 'a3',
    topic: _AptitudeTopic.logical,
    question: 'Find the next number in the series: 2, 6, 12, 20, 30, ?',
    options: ['38', '40', '42', '44'],
    correctIndex: 2,
    explanation: 'The differences increase by 2 each step: +4, +6, +8, +10, +12 → 30 + 12 = 42.',
  ),
  _AptitudeMcq(
    id: 'a4',
    topic: _AptitudeTopic.logical,
    question:
        'If all roses are flowers and some flowers fade quickly, which statement must be true?',
    options: [
      'All roses fade quickly',
      'Some roses may fade quickly',
      'No flowers are roses',
      'All flowers are roses',
    ],
    correctIndex: 1,
    explanation:
        'Only some flowers fade quickly, so it is possible (not guaranteed) that some roses fade quickly.',
  ),
  // Verbal Ability
  _AptitudeMcq(
    id: 'a5',
    topic: _AptitudeTopic.verbal,
    question: 'Choose the word closest in meaning to "Concise":',
    options: ['Lengthy', 'Brief', 'Confusing', 'Loud'],
    correctIndex: 1,
    explanation: '"Concise" means giving a lot of information clearly in a few words — i.e., brief.',
  ),
  _AptitudeMcq(
    id: 'a6',
    topic: _AptitudeTopic.verbal,
    question: 'Select the grammatically correct sentence:',
    options: [
      'She don\'t like coffee.',
      'He go to college daily.',
      'They have finished the project.',
      'Each of the students are ready.',
    ],
    correctIndex: 2,
    explanation:
        '"They have finished the project." uses the correct subject-verb agreement and tense.',
  ),
];

class AptitudeScreen extends StatefulWidget {
  const AptitudeScreen({super.key});

  @override
  State<AptitudeScreen> createState() => _AptitudeScreenState();
}

class _AptitudeScreenState extends State<AptitudeScreen> {
  _AptitudeTopic? _selectedTopic;
  final Map<String, int> _selectedAnswers = {};

  List<_AptitudeMcq> get _filtered {
    if (_selectedTopic == null) return _questions;
    return _questions.where((q) => q.topic == _selectedTopic).toList();
  }

  int get _correctCount {
    int count = 0;
    for (final q in _questions) {
      if (_selectedAnswers[q.id] == q.correctIndex) {
        count++;
      }
    }
    return count;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final items = _filtered;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Aptitude Practice'),
        actions: [
          if (_selectedAnswers.isNotEmpty)
            TextButton(
              onPressed: () => setState(() => _selectedAnswers.clear()),
              child: const Text('Reset'),
            ),
        ],
      ),
      body: Column(
        children: [
          // Score summary banner
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
              decoration: BoxDecoration(
                gradient: AppTheme.brandGradient,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                children: [
                  const Icon(Icons.calculate_rounded,
                      color: Colors.white, size: 28),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Aptitude MCQ Practice',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                            fontSize: 15,
                          ),
                        ),
                        Text(
                          '${_selectedAnswers.length} of ${_questions.length} answered',
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'Score: $_correctCount/${_questions.length}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        fontSize: 12.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Topic filter chips
          SizedBox(
            height: 44,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: const Text('All'),
                    selected: _selectedTopic == null,
                    onSelected: (_) => setState(() => _selectedTopic = null),
                  ),
                ),
                ..._AptitudeTopic.values.map(
                  (topic) => Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(topic.label),
                      selected: _selectedTopic == topic,
                      onSelected: (_) => setState(() => _selectedTopic = topic),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),

          // MCQ list
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
              itemCount: items.length,
              separatorBuilder: (_, _) => const SizedBox(height: 14),
              itemBuilder: (context, index) {
                final q = items[index];
                final chosen = _selectedAnswers[q.id];
                final answered = chosen != null;

                return Card(
                  margin: EdgeInsets.zero,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: AppTheme.softPurple,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            q.topic.label,
                            style: const TextStyle(
                              color: AppTheme.primaryPurple,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          q.question,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                            height: 1.35,
                          ),
                        ),
                        const SizedBox(height: 12),
                        ...List.generate(q.options.length, (optIndex) {
                          final isSelected = chosen == optIndex;
                          final isCorrect = optIndex == q.correctIndex;
                          Color borderColor = theme.colorScheme.outlineVariant
                              .withValues(alpha: 0.6);
                          Color bgColor = Colors.transparent;

                          if (answered) {
                            if (isCorrect) {
                              borderColor = const Color(0xFF10B981);
                              bgColor = const Color(0xFF10B981)
                                  .withValues(alpha: 0.12);
                            } else if (isSelected && !isCorrect) {
                              borderColor = const Color(0xFFEF4444);
                              bgColor = const Color(0xFFEF4444)
                                  .withValues(alpha: 0.12);
                            }
                          }

                          return Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: InkWell(
                              borderRadius: BorderRadius.circular(12),
                              onTap: () => setState(() {
                                _selectedAnswers[q.id] = optIndex;
                              }),
                              child: Container(
                                width: double.infinity,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 12,
                                ),
                                decoration: BoxDecoration(
                                  color: bgColor,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: borderColor,
                                    width: (answered && (isCorrect || isSelected))
                                        ? 1.5
                                        : 1,
                                  ),
                                ),
                                child: Text(
                                  '${String.fromCharCode(65 + optIndex)}.  ${q.options[optIndex]}',
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    fontWeight: isSelected || (answered && isCorrect)
                                        ? FontWeight.w700
                                        : FontWeight.w500,
                                  ),
                                ),
                              ),
                            ),
                          );
                        }),
                        if (answered) ...[
                          const SizedBox(height: 6),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: isDark
                                  ? const Color(0xFF1F2440)
                                  : AppTheme.softBlue,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              'Explanation: ${q.explanation}',
                              style: theme.textTheme.bodySmall?.copyWith(
                                height: 1.4,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
