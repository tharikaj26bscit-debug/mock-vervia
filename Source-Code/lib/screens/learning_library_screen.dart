import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

enum _ResourceType {
  tips('Tips'),
  notes('Notes'),
  tutorials('Tutorials'),
  examples('Examples'),
  guides('Guides');

  const _ResourceType(this.label);
  final String label;
}

class _LibraryItem {
  const _LibraryItem({
    required this.id,
    required this.title,
    required this.type,
    required this.readTime,
    required this.summary,
    required this.content,
  });

  final String id;
  final String title;
  final _ResourceType type;
  final String readTime;
  final String summary;
  final String content;
}

const List<_LibraryItem> _libraryItems = [
  _LibraryItem(
    id: 'l1',
    title: 'First 60 Seconds: How to Make a Strong Impression',
    type: _ResourceType.tips,
    readTime: '3 min read',
    summary: 'Body language, tone, and crisp opening strategies.',
    content:
        '• Smile naturally and maintain comfortable eye contact.\n'
        '• Greet the interviewer clearly and thank them for their time.\n'
        '• Keep your introduction under 60 seconds using Present → Past → Future.\n'
        '• Pause briefly before answering tough questions to stay composed.',
  ),
  _LibraryItem(
    id: 'l2',
    title: 'SQL & DBMS Quick Revision Notes',
    type: _ResourceType.notes,
    readTime: '5 min read',
    summary: 'Joins, keys, normalization, and ACID properties at a glance.',
    content:
        '• Primary Key: Unique identifier, cannot be NULL.\n'
        '• Foreign Key: Links two tables and enforces referential integrity.\n'
        '• INNER JOIN: Matched rows only. LEFT JOIN: All left rows + matches.\n'
        '• Normalization: 1NF (atomic), 2NF (no partial dep), 3NF (no transitive dep).\n'
        '• ACID: Atomicity, Consistency, Isolation, Durability.',
  ),
  _LibraryItem(
    id: 'l3',
    title: 'Mastering the STAR Method Tutorial',
    type: _ResourceType.tutorials,
    readTime: '4 min read',
    summary: 'Step-by-step framework for behavioral & HR answers.',
    content:
        '1. Situation: Briefly set the context (1–2 sentences).\n'
        '2. Task: Explain your specific responsibility.\n'
        '3. Action: Describe the exact steps you took.\n'
        '4. Result: Share the measurable outcome or lesson learned.',
  ),
  _LibraryItem(
    id: 'l4',
    title: 'Sample "Tell Me About Yourself" Answers',
    type: _ResourceType.examples,
    readTime: '3 min read',
    summary: 'Ready-to-customize examples for IT & CS students.',
    content:
        'Example (Fresher Developer):\n'
        '"I am a final-year IT student passionate about mobile and web development. '
        'I built Vervia, an interview prep app featuring mock rounds and coding practice. '
        'I am excited to bring my problem-solving skills to an entry-level software role."',
  ),
  _LibraryItem(
    id: 'l5',
    title: '7-Day Campus Placement Preparation Guide',
    type: _ResourceType.guides,
    readTime: '6 min read',
    summary: 'A focused daily plan covering HR, coding, and aptitude.',
    content:
        'Day 1–2: Revise C, C++, Java, Python basics & OOP.\n'
        'Day 3: Practice SQL queries and DBMS concepts.\n'
        'Day 4: Solve 5 core coding problems (arrays, strings, hash maps).\n'
        'Day 5: Complete numerical, logical, and verbal aptitude MCQs.\n'
        'Day 6: Practice HR answers & Group Discussion topics.\n'
        'Day 7: Take a full AI mock interview and polish your resume.',
  ),
];

class LearningLibraryScreen extends StatefulWidget {
  const LearningLibraryScreen({super.key});

  @override
  State<LearningLibraryScreen> createState() => _LearningLibraryScreenState();
}

class _LearningLibraryScreenState extends State<LearningLibraryScreen> {
  _ResourceType? _selectedType;
  bool _favoritesOnly = false;
  final Set<String> _expandedIds = {};
  final Set<String> _favoriteIds = {};
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<_LibraryItem> get _filtered {
    final trimmed = _query.trim().toLowerCase();
    return _libraryItems.where((item) {
      final matchesFav = !_favoritesOnly || _favoriteIds.contains(item.id);
      final matchesType = _selectedType == null || item.type == _selectedType;
      final matchesQuery = trimmed.isEmpty ||
          item.title.toLowerCase().contains(trimmed) ||
          item.summary.toLowerCase().contains(trimmed);
      return matchesFav && matchesType && matchesQuery;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final items = _filtered;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Learning Library'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
            child: TextField(
              controller: _searchController,
              onChanged: (v) => setState(() => _query = v),
              decoration: InputDecoration(
                hintText: 'Search tips, notes, guides...',
                prefixIcon: const Icon(Icons.search_rounded),
                filled: true,
                fillColor: theme.cardTheme.color,
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(
                    color: theme.colorScheme.outlineVariant.withValues(alpha: 0.6),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(
            height: 44,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    avatar: Icon(
                      _favoritesOnly
                          ? Icons.favorite_rounded
                          : Icons.favorite_border_rounded,
                      size: 16,
                      color: AppTheme.primaryPurple,
                    ),
                    label: Text('Favorites (${_favoriteIds.length})'),
                    selected: _favoritesOnly,
                    onSelected: (v) => setState(() => _favoritesOnly = v),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: const Text('All'),
                    selected: _selectedType == null,
                    onSelected: (_) => setState(() => _selectedType = null),
                  ),
                ),
                ..._ResourceType.values.map(
                  (type) => Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(type.label),
                      selected: _selectedType == type,
                      onSelected: (_) => setState(() => _selectedType = type),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
              itemCount: items.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final item = items[index];
                final expanded = _expandedIds.contains(item.id);
                return Card(
                  margin: EdgeInsets.zero,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(20),
                    onTap: () => setState(() {
                      if (expanded) {
                        _expandedIds.remove(item.id);
                      } else {
                        _expandedIds.add(item.id);
                      }
                    }),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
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
                                  item.type.label,
                                  style: const TextStyle(
                                    color: AppTheme.primaryPurple,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                item.readTime,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                              const Spacer(),
                              IconButton(
                                visualDensity: VisualDensity.compact,
                                tooltip: _favoriteIds.contains(item.id)
                                    ? 'Remove from favorites'
                                    : 'Save to favorites',
                                onPressed: () => setState(() {
                                  if (_favoriteIds.contains(item.id)) {
                                    _favoriteIds.remove(item.id);
                                  } else {
                                    _favoriteIds.add(item.id);
                                  }
                                }),
                                icon: Icon(
                                  _favoriteIds.contains(item.id)
                                      ? Icons.favorite_rounded
                                      : Icons.favorite_border_rounded,
                                  size: 20,
                                  color: _favoriteIds.contains(item.id)
                                      ? AppTheme.primaryPurple
                                      : theme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                              Icon(
                                expanded
                                    ? Icons.expand_less_rounded
                                    : Icons.expand_more_rounded,
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            item.title,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            item.summary,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                          if (expanded) ...[
                            const SizedBox(height: 12),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color: isDark
                                    ? const Color(0xFF1F2440)
                                    : AppTheme.softBlue,
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Text(
                                item.content,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  height: 1.5,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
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
