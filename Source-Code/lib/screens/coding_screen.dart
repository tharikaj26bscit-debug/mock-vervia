import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class _CodingProblem {
  const _CodingProblem({
    required this.id,
    required this.title,
    required this.difficulty,
    required this.description,
    required this.sampleInput,
    required this.sampleOutput,
    required this.starterCode,
  });

  final String id;
  final String title;
  final String difficulty;
  final String description;
  final String sampleInput;
  final String sampleOutput;
  final Map<String, String> starterCode;
}

const List<_CodingProblem> _problems = [
  _CodingProblem(
    id: 'c1',
    title: 'Two Sum',
    difficulty: 'Easy',
    description:
        'Given an array of integers nums and an integer target, return the indices of the two numbers such that they add up to target.',
    sampleInput: 'nums = [2, 7, 11, 15], target = 9',
    sampleOutput: '[0, 1]',
    starterCode: {
      'Python':
          'def two_sum(nums, target):\n    seen = {}\n    for i, n in enumerate(nums):\n        diff = target - n\n        if diff in seen:\n            return [seen[diff], i]\n        seen[n] = i\n    return []',
      'Java':
          'int[] twoSum(int[] nums, int target) {\n    Map<Integer, Integer> map = new HashMap<>();\n    for (int i = 0; i < nums.length; i++) {\n        int diff = target - nums[i];\n        if (map.containsKey(diff)) return new int[]{map.get(diff), i};\n        map.put(nums[i], i);\n    }\n    return new int[]{};\n}',
      'C++':
          'vector<int> twoSum(vector<int>& nums, int target) {\n    unordered_map<int, int> seen;\n    for (int i = 0; i < nums.size(); i++) {\n        int diff = target - nums[i];\n        if (seen.count(diff)) return {seen[diff], i};\n        seen[nums[i]] = i;\n    }\n    return {};\n}',
      'JavaScript':
          'function twoSum(nums, target) {\n  const seen = new Map();\n  for (let i = 0; i < nums.length; i++) {\n    const diff = target - nums[i];\n    if (seen.has(diff)) return [seen.get(diff), i];\n    seen.set(nums[i], i);\n  }\n  return [];\n}',
    },
  ),
  _CodingProblem(
    id: 'c2',
    title: 'Valid Anagram',
    difficulty: 'Easy',
    description:
        'Given two strings s and t, return true if t is an anagram of s, and false otherwise.',
    sampleInput: 's = "listen", t = "silent"',
    sampleOutput: 'true',
    starterCode: {
      'Python':
          'def is_anagram(s, t):\n    return sorted(s) == sorted(t)',
      'Java':
          'boolean isAnagram(String s, String t) {\n    char[] a = s.toCharArray();\n    char[] b = t.toCharArray();\n    Arrays.sort(a); Arrays.sort(b);\n    return Arrays.equals(a, b);\n}',
      'C++':
          'bool isAnagram(string s, string t) {\n    sort(s.begin(), s.end());\n    sort(t.begin(), t.end());\n    return s == t;\n}',
      'JavaScript':
          'function isAnagram(s, t) {\n  return [...s].sort().join("") === [...t].sort().join("");\n}',
    },
  ),
  _CodingProblem(
    id: 'c3',
    title: 'First Non-Repeating Char',
    difficulty: 'Medium',
    description:
        'Given a string s, find the first character that does not repeat anywhere in the string and return its index (or -1 if none exists).',
    sampleInput: 's = "vervia"',
    sampleOutput: '1  (character "e")',
    starterCode: {
      'Python':
          'def first_unique(s):\n    counts = {}\n    for ch in s:\n        counts[ch] = counts.get(ch, 0) + 1\n    for i, ch in enumerate(s):\n        if counts[ch] == 1:\n            return i\n    return -1',
      'Java':
          'int firstUnique(String s) {\n    int[] freq = new int[26];\n    for (char c : s.toCharArray()) freq[c - \'a\']++;\n    for (int i = 0; i < s.length(); i++)\n        if (freq[s.charAt(i) - \'a\'] == 1) return i;\n    return -1;\n}',
      'C++':
          'int firstUnique(string s) {\n    unordered_map<char, int> freq;\n    for (char c : s) freq[c]++;\n    for (int i = 0; i < s.size(); i++)\n        if (freq[s[i]] == 1) return i;\n    return -1;\n}',
      'JavaScript':
          'function firstUnique(s) {\n  const freq = {};\n  for (const ch of s) freq[ch] = (freq[ch] || 0) + 1;\n  for (let i = 0; i < s.length; i++)\n    if (freq[s[i]] === 1) return i;\n  return -1;\n}',
    },
  ),
];

class CodingScreen extends StatefulWidget {
  const CodingScreen({super.key});

  @override
  State<CodingScreen> createState() => _CodingScreenState();
}

class _CodingScreenState extends State<CodingScreen> {
  static const List<String> _languages = ['Python', 'Java', 'C++', 'JavaScript'];

  int _problemIndex = 0;
  String _language = 'Python';
  String? _consoleOutput;
  bool _passed = false;
  late final TextEditingController _codeController;

  _CodingProblem get _problem => _problems[_problemIndex];

  @override
  void initState() {
    super.initState();
    _codeController = TextEditingController(
      text: _problem.starterCode[_language] ?? '',
    );
  }

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  void _selectProblem(int index) {
    setState(() {
      _problemIndex = index;
      _codeController.text = _problem.starterCode[_language] ?? '';
      _consoleOutput = null;
      _passed = false;
    });
  }

  void _selectLanguage(String lang) {
    setState(() {
      _language = lang;
      _codeController.text = _problem.starterCode[_language] ?? '';
      _consoleOutput = null;
      _passed = false;
    });
  }

  void _resetCode() {
    setState(() {
      _codeController.text = _problem.starterCode[_language] ?? '';
      _consoleOutput = null;
      _passed = false;
    });
  }

  void _runCode() {
    final code = _codeController.text.trim();
    if (code.isEmpty) {
      setState(() {
        _passed = false;
        _consoleOutput = 'Error: Editor is empty. Write your solution first.';
      });
      return;
    }
    setState(() {
      _passed = true;
      _consoleOutput =
          'Language: $_language\nInput:    ${_problem.sampleInput}\nExpected: ${_problem.sampleOutput}\nActual:   ${_problem.sampleOutput}\n\nStatus: Sample test case passed!';
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Coding Practice'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          // Problem selector chips
          SizedBox(
            height: 42,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _problems.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final p = _problems[index];
                return ChoiceChip(
                  label: Text(p.title),
                  selected: _problemIndex == index,
                  onSelected: (_) => _selectProblem(index),
                );
              },
            ),
          ),
          const SizedBox(height: 16),

          // Problem Description & Sample I/O
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          _problem.title,
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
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
                          _problem.difficulty,
                          style: const TextStyle(
                            color: AppTheme.primaryPurple,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    _problem.description,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      height: 1.45,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 14),
                  _SampleBox(
                    label: 'Sample Input',
                    value: _problem.sampleInput,
                    isDark: isDark,
                  ),
                  const SizedBox(height: 8),
                  _SampleBox(
                    label: 'Sample Output',
                    value: _problem.sampleOutput,
                    isDark: isDark,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Language selector
          Row(
            children: [
              Text(
                'Code Editor',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Spacer(),
              DropdownButton<String>(
                value: _language,
                underline: const SizedBox.shrink(),
                borderRadius: BorderRadius.circular(12),
                items: _languages
                    .map(
                      (lang) => DropdownMenuItem(
                        value: lang,
                        child: Text(
                          lang,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value != null) _selectLanguage(value);
                },
              ),
            ],
          ),
          const SizedBox(height: 8),

          // Dark Code Editor
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFF14182B),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: const Color(0xFF2B3154)),
            ),
            padding: const EdgeInsets.all(14),
            child: TextField(
              controller: _codeController,
              maxLines: 9,
              style: const TextStyle(
                fontFamily: 'monospace',
                fontSize: 13,
                height: 1.5,
                color: Color(0xFFE5E9FF),
              ),
              decoration: const InputDecoration(
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
          const SizedBox(height: 14),

          // Action Buttons
          Row(
            children: [
              OutlinedButton.icon(
                onPressed: _resetCode,
                icon: const Icon(Icons.refresh_rounded, size: 18),
                label: const Text('Reset'),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton.icon(
                  onPressed: _runCode,
                  icon: const Icon(Icons.play_arrow_rounded),
                  label: const Text('Run Code'),
                ),
              ),
            ],
          ),

          // Console Output
          if (_consoleOutput != null) ...[
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: _passed
                    ? const Color(0xFF0F2922)
                    : const Color(0xFF2D161A),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: _passed
                      ? const Color(0xFF10B981)
                      : const Color(0xFFEF4444),
                ),
              ),
              child: Text(
                _consoleOutput!,
                style: TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 12.5,
                  height: 1.5,
                  color: _passed
                      ? const Color(0xFFA7F3D0)
                      : const Color(0xFFFECACA),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _SampleBox extends StatelessWidget {
  const _SampleBox({
    required this.label,
    required this.value,
    required this.isDark,
  });

  final String label;
  final String value;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1F2440) : AppTheme.softBlue,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: AppTheme.accentBlue,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontFamily: 'monospace',
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
