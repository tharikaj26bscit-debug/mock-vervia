import 'package:material_ui/material_ui.dart';

import '../models/interview_question.dart';
import '../theme/app_theme.dart';

class FeedbackScreen extends StatelessWidget {
  const FeedbackScreen({
    super.key,
    required this.questions,
    required this.practicedIds,
    required this.completedMocks,
  });

  final List<InterviewQuestion> questions;
  final Set<String> practicedIds;
  final int completedMocks;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final ratio =
        questions.isEmpty ? 0.0 : practicedIds.length / questions.length;
    final score = (45 + (ratio * 45) + (completedMocks > 0 ? 8 : 0))
        .round()
        .clamp(0, 98);

    // Determine strongest and weakest categories
    final categoryStats = QuestionCategory.values.map((cat) {
      final total = questions.where((q) => q.category == cat).length;
      final done = questions
          .where((q) => q.category == cat && practicedIds.contains(q.id))
          .length;
      final pct = total == 0 ? 0.0 : done / total;
      return (category: cat, done: done, total: total, pct: pct);
    }).toList();

    final strengths = <String>[
      if (practicedIds.isNotEmpty)
        'Consistent effort: ${practicedIds.length} core questions practiced so far.',
      ...categoryStats
          .where((s) => s.pct >= 0.5)
          .take(2)
          .map((s) => 'Strong progress in ${s.category.label} (${s.done}/${s.total}).'),
      if (completedMocks > 0)
        'Completed $completedMocks AI mock interview session${completedMocks > 1 ? 's' : ''}.',
      if (practicedIds.isEmpty)
        'You have set up your Vervia workspace and are ready to begin.',
    ];

    final areasToImprove = <String>[
      ...categoryStats
          .where((s) => s.pct < 0.5)
          .take(3)
          .map((s) => 'Spend more time on ${s.category.label} (${s.done}/${s.total} done).'),
      if (completedMocks == 0)
        'Take your first AI mock interview to practice under real question flow.',
    ];

    const futureSuggestions = [
      'Practice the Question of the Day every morning to build a steady streak.',
      'Use the voice microphone mode in Mock Interviews to refine pacing and clarity.',
      'Review sample answers in HR and Technical tracks, then re-answer in your own words.',
      'Run at least 2 Coding Practice problems and 1 Aptitude quiz before campus drives.',
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Interview Feedback'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          // Overall score hero card
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: AppTheme.brandGradient,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.primaryPurple.withValues(alpha: 0.22),
                  blurRadius: 18,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 72,
                  height: 72,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.6),
                      width: 2,
                    ),
                  ),
                  child: Text(
                    '$score',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Readiness Score',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Based on ${practicedIds.length}/${questions.length} practiced questions and $completedMocks mock session${completedMocks == 1 ? '' : 's'}.',
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.88),
                          fontSize: 13,
                          height: 1.35,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Strengths
          _FeedbackSection(
            title: 'Strengths',
            icon: Icons.check_circle_rounded,
            accentColor: AppTheme.accentBlue,
            bgColor: isDark ? const Color(0xFF1A2542) : AppTheme.softBlue,
            items: strengths,
          ),
          const SizedBox(height: 16),

          // Areas to Improve
          _FeedbackSection(
            title: 'Areas to Improve',
            icon: Icons.trending_up_rounded,
            accentColor: AppTheme.primaryPurple,
            bgColor: isDark ? const Color(0xFF231E45) : AppTheme.softPurple,
            items: areasToImprove.isEmpty
                ? const ['Great balance across all categories! Keep sharpening advanced problems.']
                : areasToImprove,
          ),
          const SizedBox(height: 16),

          // Suggestions for Future Practice
          _FeedbackSection(
            title: 'Suggestions for Future Practice',
            icon: Icons.lightbulb_rounded,
            accentColor: AppTheme.deepPurple,
            bgColor: isDark ? const Color(0xFF1F223D) : const Color(0xFFEEF0FB),
            items: futureSuggestions,
          ),
          const SizedBox(height: 20),

          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: () => Navigator.of(context).pop(),
              icon: const Icon(Icons.arrow_back_rounded, size: 18),
              label: const Text('Continue Practicing'),
            ),
          ),
        ],
      ),
    );
  }
}

class _FeedbackSection extends StatelessWidget {
  const _FeedbackSection({
    required this.title,
    required this.icon,
    required this.accentColor,
    required this.bgColor,
    required this.items,
  });

  final String title;
  final IconData icon;
  final Color accentColor;
  final Color bgColor;
  final List<String> items;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: bgColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, size: 18, color: accentColor),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ...items.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 5),
                      child: Container(
                        width: 6,
                        height: 6,
                        decoration: BoxDecoration(
                          color: accentColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        item,
                        style: theme.textTheme.bodyMedium?.copyWith(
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
      ),
    );
  }
}
