import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class _GdTurn {
  const _GdTurn({
    required this.speaker,
    required this.role,
    required this.message,
  });

  final String speaker;
  final String role;
  final String message;
}

class _GdTopic {
  const _GdTopic({
    required this.title,
    required this.category,
    required this.summary,
    required this.scenario,
  });

  final String title;
  final String category;
  final String summary;
  final List<_GdTurn> scenario;
}

const List<String> _speakingTips = [
  'Open with a crisp definition or real-world fact to set direction.',
  'Listen actively and acknowledge the previous speaker before adding your point.',
  'Stay balanced — respect opposing views and support claims with examples.',
  'Avoid interrupting; step in smoothly during natural pauses.',
  'Summarize key takeaways neutrally when closing the discussion.',
];

const List<_GdTopic> _topics = [
  _GdTopic(
    title: 'Will AI replace entry-level jobs?',
    category: 'Technology',
    summary:
        'Discuss how automation reshapes junior roles versus creating new opportunities.',
    scenario: [
      _GdTurn(
        speaker: 'Aarav',
        role: 'Opening',
        message:
            'AI definitely automates repetitive tasks, but I believe it transforms entry-level roles rather than eliminating them. Graduates now spend more time verifying outputs and solving real problems.',
      ),
      _GdTurn(
        speaker: 'Priya',
        role: 'Counterpoint',
        message:
            'That is fair, Aarav. However, companies may hire fewer juniors initially if one developer with AI tools can handle the workload of two.',
      ),
      _GdTurn(
        speaker: 'Rahul',
        role: 'Supporting View',
        message:
            'To bridge that gap, students need strong fundamentals plus AI literacy. Teams still need people who understand system trade-offs and user needs.',
      ),
      _GdTurn(
        speaker: 'Ananya',
        role: 'Conclusion',
        message:
            'So we largely agree: AI reduces manual work, raises expectations for fundamentals, and rewards candidates who adapt quickly.',
      ),
    ],
  ),
  _GdTopic(
    title: 'Remote vs. Office for fresh graduates',
    category: 'Workplace',
    summary:
        'Compare flexibility and focus against mentorship and team culture for beginners.',
    scenario: [
      _GdTurn(
        speaker: 'Priya',
        role: 'Opening',
        message:
            'For fresh graduates, working from an office builds mentorship, communication habits, and stronger peer support much faster than fully remote setups.',
      ),
      _GdTurn(
        speaker: 'Rahul',
        role: 'Counterpoint',
        message:
            'Remote work saves commute time and lets graduates contribute to global teams regardless of location, which improves work-life balance.',
      ),
      _GdTurn(
        speaker: 'Aarav',
        role: 'Balanced View',
        message:
            'A hybrid model gives the best of both worlds—two or three office days for collaboration and remote days for deep focus.',
      ),
    ],
  ),
  _GdTopic(
    title: 'Does social media help or hurt students?',
    category: 'Society',
    summary:
        'Weigh educational communities and networking against distraction and misinformation.',
    scenario: [
      _GdTurn(
        speaker: 'Ananya',
        role: 'Opening',
        message:
            'Used intentionally, social media gives students free access to tutorials, career communities, and mentorship opportunities worldwide.',
      ),
      _GdTurn(
        speaker: 'Aarav',
        role: 'Counterpoint',
        message:
            'True, yet algorithmic feeds are built to hold attention, which often hurts focus and increases comparison stress during exam seasons.',
      ),
      _GdTurn(
        speaker: 'Priya',
        role: 'Conclusion',
        message:
            'Ultimately it depends on digital discipline—curating learning feeds and setting time limits turns it into an advantage.',
      ),
    ],
  ),
];

class GroupDiscussionScreen extends StatefulWidget {
  const GroupDiscussionScreen({super.key});

  @override
  State<GroupDiscussionScreen> createState() => _GroupDiscussionScreenState();
}

class _GroupDiscussionScreenState extends State<GroupDiscussionScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final topic = _topics[_selectedIndex];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Group Discussion'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          // Speaking Tips Card
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: AppTheme.brandGradient,
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.record_voice_over_rounded,
                        color: Colors.white, size: 22),
                    SizedBox(width: 8),
                    Text(
                      'Speaking Tips',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                ..._speakingTips.map(
                  (tip) => Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.check_circle_rounded,
                          color: Colors.white,
                          size: 16,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            tip,
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.92),
                              fontSize: 13,
                              height: 1.35,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // GD Topics selector
          Text(
            'Practice Topics',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 44,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _topics.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                return ChoiceChip(
                  label: Text(_topics[index].category),
                  selected: _selectedIndex == index,
                  onSelected: (_) => setState(() => _selectedIndex = index),
                );
              },
            ),
          ),
          const SizedBox(height: 14),

          // Selected topic card
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(18),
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
                      topic.category,
                      style: const TextStyle(
                        color: AppTheme.primaryPurple,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    topic.title,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    topic.summary,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Sample Discussion Scenario
          Text(
            'Sample Discussion Scenario',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          ...topic.scenario.map(
            (turn) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                margin: EdgeInsets.zero,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 14,
                            backgroundColor: isDark
                                ? const Color(0xFF282356)
                                : AppTheme.softPurple,
                            child: Text(
                              turn.speaker[0],
                              style: const TextStyle(
                                color: AppTheme.primaryPurple,
                                fontSize: 12,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            turn.speaker,
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const Spacer(),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 9,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: isDark
                                  ? const Color(0xFF1F2440)
                                  : AppTheme.softBlue,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              turn.role,
                              style: const TextStyle(
                                color: AppTheme.accentBlue,
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        turn.message,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          height: 1.45,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
