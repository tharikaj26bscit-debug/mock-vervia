import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

enum _BoardFilter {
  overall('Overall'),
  practice('Practice'),
  quiz('Quiz'),
  achievements('Achievements');

  const _BoardFilter(this.label);
  final String label;
}

class _StudentRank {
  const _StudentRank({
    required this.name,
    required this.practicePts,
    required this.quizPts,
    required this.achievementPts,
    required this.badges,
    this.isMe = false,
  });

  final String name;
  final int practicePts;
  final int quizPts;
  final int achievementPts;
  final int badges;
  final bool isMe;

  int scoreFor(_BoardFilter filter) => switch (filter) {
        _BoardFilter.overall => practicePts + quizPts + achievementPts,
        _BoardFilter.practice => practicePts,
        _BoardFilter.quiz => quizPts,
        _BoardFilter.achievements => achievementPts,
      };
}

const List<_StudentRank> _students = [
  _StudentRank(
    name: 'Priya Nair',
    practicePts: 420,
    quizPts: 360,
    achievementPts: 240,
    badges: 8,
  ),
  _StudentRank(
    name: 'Aarav Sharma (You)',
    practicePts: 390,
    quizPts: 330,
    achievementPts: 220,
    badges: 7,
    isMe: true,
  ),
  _StudentRank(
    name: 'Rahul Verma',
    practicePts: 360,
    quizPts: 345,
    achievementPts: 190,
    badges: 6,
  ),
  _StudentRank(
    name: 'Ananya Iyer',
    practicePts: 310,
    quizPts: 300,
    achievementPts: 200,
    badges: 6,
  ),
  _StudentRank(
    name: 'Karthik Raj',
    practicePts: 280,
    quizPts: 270,
    achievementPts: 160,
    badges: 5,
  ),
  _StudentRank(
    name: 'Divya Menon',
    practicePts: 250,
    quizPts: 260,
    achievementPts: 140,
    badges: 4,
  ),
];

class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({super.key});

  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen> {
  _BoardFilter _filter = _BoardFilter.overall;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final ranked = [..._students]
      ..sort((a, b) => b.scoreFor(_filter).compareTo(a.scoreFor(_filter)));

    final top3 = ranked.take(3).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Leaderboard'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          // Top 3 Podium Hero Card
          Container(
            padding: const EdgeInsets.all(20),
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
            child: Column(
              children: [
                const Text(
                  'TOP PERFORMERS',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.9,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: _PodiumSpot(
                        rank: 2,
                        student: top3[1],
                        score: top3[1].scoreFor(_filter),
                        height: 62,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _PodiumSpot(
                        rank: 1,
                        student: top3[0],
                        score: top3[0].scoreFor(_filter),
                        height: 82,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _PodiumSpot(
                        rank: 3,
                        student: top3[2],
                        score: top3[2].scoreFor(_filter),
                        height: 48,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Filter Chips
          SizedBox(
            height: 44,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: _BoardFilter.values
                  .map(
                    (f) => Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(f.label),
                        selected: _filter == f,
                        onSelected: (_) => setState(() => _filter = f),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: 14),

          // Ranked List
          ...List.generate(ranked.length, (index) {
            final s = ranked[index];
            final rank = index + 1;
            final score = s.scoreFor(_filter);

            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                margin: EdgeInsets.zero,
                color: s.isMe
                    ? (isDark ? const Color(0xFF231E45) : AppTheme.softPurple)
                    : null,
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 6,
                  ),
                  leading: Container(
                    width: 36,
                    height: 36,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: rank <= 3
                          ? AppTheme.primaryPurple.withValues(alpha: 0.14)
                          : (isDark
                              ? const Color(0xFF1F2440)
                              : AppTheme.softBlue),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      '#$rank',
                      style: TextStyle(
                        color: rank <= 3
                            ? AppTheme.primaryPurple
                            : AppTheme.accentBlue,
                        fontWeight: FontWeight.w800,
                        fontSize: 13,
                      ),
                    ),
                  ),
                  title: Text(
                    s.name,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  subtitle: Text(
                    'Practice ${s.practicePts} · Quiz ${s.quizPts} · ${s.badges} badges',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                      fontSize: 11.5,
                    ),
                  ),
                  trailing: Text(
                    '$score pts',
                    style: const TextStyle(
                      color: AppTheme.primaryPurple,
                      fontWeight: FontWeight.w800,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _PodiumSpot extends StatelessWidget {
  const _PodiumSpot({
    required this.rank,
    required this.student,
    required this.score,
    required this.height,
  });

  final int rank;
  final _StudentRank student;
  final int score;
  final double height;

  @override
  Widget build(BuildContext context) {
    final firstName = student.name.split(' ').first;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircleAvatar(
          radius: rank == 1 ? 24 : 20,
          backgroundColor: Colors.white.withValues(alpha: 0.22),
          child: Text(
            firstName[0],
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              fontSize: 16,
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          firstName,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            fontSize: 12.5,
          ),
        ),
        Text(
          '$score pts',
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 11,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          height: height,
          width: double.infinity,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: rank == 1 ? 0.28 : 0.16),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Text(
            '#$rank',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              fontSize: 18,
            ),
          ),
        ),
      ],
    );
  }
}
