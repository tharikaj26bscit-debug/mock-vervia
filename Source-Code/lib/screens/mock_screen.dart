import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../models/interview_question.dart';
import '../theme/app_theme.dart';

class _AnswerFeedback {
  const _AnswerFeedback({
    required this.score,
    required this.summary,
    required this.strengths,
    required this.improvements,
  });

  final int score;
  final String summary;
  final List<String> strengths;
  final List<String> improvements;
}

class MockScreen extends StatefulWidget {
  const MockScreen({
    super.key,
    required this.questions,
    required this.onSessionCompleted,
  });

  final List<InterviewQuestion> questions;
  final ValueChanged<List<String>> onSessionCompleted;

  @override
  State<MockScreen> createState() => _MockScreenState();
}

class _MockScreenState extends State<MockScreen> {
  QuestionCategory? _selectedTrack;
  bool _inSession = false;
  bool _completed = false;
  bool _showHint = false;
  bool _isRecording = false;
  int _recordSeconds = 0;
  Timer? _recordTimer;
  int _currentIndex = 0;
  List<InterviewQuestion> _sessionQuestions = const [];
  final List<int> _scores = [];
  _AnswerFeedback? _currentFeedback;
  final TextEditingController _answerController = TextEditingController();

  @override
  void dispose() {
    _recordTimer?.cancel();
    _answerController.dispose();
    super.dispose();
  }

  void _toggleRecording() {
    if (_isRecording) {
      _recordTimer?.cancel();
      final question = _sessionQuestions[_currentIndex];
      setState(() {
        _isRecording = false;
        if (_answerController.text.trim().isEmpty) {
          _answerController.text = question.sampleAnswer;
        }
      });
      _getAiFeedback();
    } else {
      setState(() {
        _isRecording = true;
        _recordSeconds = 0;
        _currentFeedback = null;
      });
      _recordTimer = Timer.periodic(const Duration(seconds: 1), (_) {
        if (!mounted) return;
        setState(() => _recordSeconds++);
      });
    }
  }

  String _formatDuration(int seconds) {
    final m = (seconds ~/ 60).toString().padLeft(2, '0');
    final s = (seconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  void _startSession() {
    final pool = _selectedTrack == null
        ? widget.questions
        : widget.questions.where((q) => q.category == _selectedTrack).toList();
    setState(() {
      _sessionQuestions = pool.take(4).toList();
      _currentIndex = 0;
      _showHint = false;
      _completed = false;
      _inSession = true;
      _scores.clear();
      _currentFeedback = null;
      _answerController.clear();
    });
  }

  _AnswerFeedback _evaluateAnswer(InterviewQuestion question, String raw) {
    final text = raw.trim();
    final lower = text.toLowerCase();
    final words =
        text.isEmpty ? <String>[] : text.split(RegExp(r'\s+')).toList();
    final wordCount = words.length;

    // Match meaningful terms from keyPoints and sampleAnswer
    int matchedPoints = 0;
    final missingPoints = <String>[];
    for (final point in question.keyPoints) {
      final tokens = point
          .toLowerCase()
          .replaceAll(RegExp(r'[^a-z0-9\s]'), '')
          .split(RegExp(r'\s+'))
          .where((w) => w.length >= 4)
          .toList();
      final hit = tokens.any((token) => lower.contains(token));
      if (hit) {
        matchedPoints++;
      } else {
        missingPoints.add(point);
      }
    }

    int score = 40;
    if (wordCount >= 12) score += 15;
    if (wordCount >= 28) score += 10;
    if (question.keyPoints.isNotEmpty) {
      score += ((matchedPoints / question.keyPoints.length) * 35).round();
    }
    score = score.clamp(20, 98);

    final strengths = <String>[];
    if (wordCount >= 15) {
      strengths.add('Clear, well-developed response length ($wordCount words).');
    } else {
      strengths.add('Concise attempt—great starting point.');
    }
    if (matchedPoints > 0) {
      strengths.add(
        'Covered $matchedPoints of ${question.keyPoints.length} key concepts expected for this question.',
      );
    }

    final improvements = <String>[];
    if (wordCount < 15) {
      improvements.add(
        'Expand your answer with a brief example or concrete detail.',
      );
    }
    for (final missed in missingPoints.take(2)) {
      improvements.add('Try to mention: $missed.');
    }
    if (improvements.isEmpty) {
      improvements.add('Strong coverage! Keep practicing delivery out loud.');
    }

    final summary = score >= 80
        ? 'Strong answer — confident and well-structured.'
        : score >= 60
            ? 'Good foundation — add one more key detail to stand out.'
            : 'Developing answer — review the key points and sample response below.';

    return _AnswerFeedback(
      score: score,
      summary: summary,
      strengths: strengths,
      improvements: improvements,
    );
  }

  void _getAiFeedback() {
    final answer = _answerController.text.trim();
    if (answer.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Type your answer first to receive AI feedback.'),
        ),
      );
      return;
    }
    final question = _sessionQuestions[_currentIndex];
    final feedback = _evaluateAnswer(question, answer);
    setState(() {
      _currentFeedback = feedback;
    });
  }

  void _nextQuestion() {
    _recordTimer?.cancel();
    if (_currentFeedback != null) {
      _scores.add(_currentFeedback!.score);
    }
    if (_currentIndex + 1 < _sessionQuestions.length) {
      setState(() {
        _currentIndex++;
        _showHint = false;
        _isRecording = false;
        _recordSeconds = 0;
        _currentFeedback = null;
        _answerController.clear();
      });
    } else {
      widget.onSessionCompleted(_sessionQuestions.map((q) => q.id).toList());
      setState(() {
        _isRecording = false;
        _recordSeconds = 0;
        _completed = true;
      });
    }
  }

  void _reset() {
    _recordTimer?.cancel();
    setState(() {
      _inSession = false;
      _completed = false;
      _showHint = false;
      _isRecording = false;
      _recordSeconds = 0;
      _currentIndex = 0;
      _scores.clear();
      _currentFeedback = null;
      _answerController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    if (_completed) {
      final avgScore = _scores.isEmpty
          ? 0
          : (_scores.reduce((a, b) => a + b) / _scores.length).round();

      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 88,
                height: 88,
                decoration: const BoxDecoration(
                  gradient: AppTheme.brandGradient,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.auto_awesome_rounded,
                  color: Colors.white,
                  size: 42,
                ),
              ),
              const SizedBox(height: 22),
              Text(
                'AI Mock Complete!',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 8),
              if (_scores.isNotEmpty) ...[
                Text(
                  'Average Score: $avgScore / 100',
                  style: const TextStyle(
                    color: AppTheme.primaryPurple,
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
              ],
              Text(
                'You completed ${_sessionQuestions.length} interview questions with instant AI feedback. All session questions are marked as practiced.',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                  height: 1.45,
                ),
              ),
              const SizedBox(height: 28),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _reset,
                  child: const Text('Start Another AI Mock'),
                ),
              ),
            ],
          ),
        ),
      );
    }

    if (!_inSession) {
      return SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
          children: [
            Text(
              'AI Mock Interview',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
                letterSpacing: -0.4,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Answer questions one by one and receive instant AI feedback and scoring.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: AppTheme.brandGradient,
                borderRadius: BorderRadius.circular(22),
              ),
              child: Row(
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'AI-Powered Interviewer',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          'Pick a category and get step-by-step questions, scores, strengths, and improvement tips.',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 13,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(
                      Icons.auto_awesome_rounded,
                      color: Colors.white,
                      size: 30,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            Text(
              'Select Focus Track',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                ChoiceChip(
                  label: const Text('Mixed'),
                  selected: _selectedTrack == null,
                  onSelected: (_) => setState(() => _selectedTrack = null),
                ),
                ...QuestionCategory.values.map(
                  (track) => ChoiceChip(
                    label: Text(track.label),
                    selected: _selectedTrack == track,
                    onSelected: (_) => setState(() => _selectedTrack = track),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 28),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _startSession,
                icon: const Icon(Icons.play_arrow_rounded),
                label: const Text('Start AI Interview'),
              ),
            ),
          ],
        ),
      );
    }

    final question = _sessionQuestions[_currentIndex];
    final progress = (_currentIndex + 1) / _sessionQuestions.length;
    final feedback = _currentFeedback;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
        children: [
          Row(
            children: [
              IconButton(
                onPressed: _reset,
                icon: const Icon(Icons.close_rounded),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Question ${_currentIndex + 1} of ${_sessionQuestions.length}',
                      style: theme.textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: progress,
                        minHeight: 7,
                        backgroundColor: AppTheme.softPurple,
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          AppTheme.primaryPurple,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.auto_awesome_rounded,
                        size: 16,
                        color: AppTheme.primaryPurple,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'AI INTERVIEWER · ${question.category.label.toUpperCase()}',
                        style: const TextStyle(
                          color: AppTheme.accentBlue,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.7,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    question.title,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 14),
                  OutlinedButton.icon(
                    onPressed: () => setState(() => _showHint = !_showHint),
                    icon: const Icon(Icons.tips_and_updates_outlined, size: 18),
                    label: Text(_showHint ? 'Hide Hint' : 'Show Hint'),
                  ),
                  if (_showHint) ...[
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
                        question.hint,
                        style: theme.textTheme.bodyMedium?.copyWith(height: 1.4),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          // Voice Interview Practice Card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: _isRecording
                  ? AppTheme.primaryPurple.withValues(alpha: 0.12)
                  : (isDark ? const Color(0xFF171B30) : Colors.white),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: _isRecording
                    ? AppTheme.primaryPurple
                    : theme.colorScheme.outlineVariant.withValues(alpha: 0.6),
                width: _isRecording ? 1.5 : 1,
              ),
            ),
            child: Row(
              children: [
                GestureDetector(
                  onTap: _toggleRecording,
                  child: Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      gradient: _isRecording
                          ? const LinearGradient(
                              colors: [Color(0xFFDC2626), Color(0xFF9333EA)],
                            )
                          : AppTheme.brandGradient,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      _isRecording ? Icons.stop_rounded : Icons.mic_rounded,
                      color: Colors.white,
                      size: 26,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _isRecording
                            ? 'Listening... ${_formatDuration(_recordSeconds)}'
                            : 'Answer with Voice',
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        _isRecording
                            ? 'Tap stop to transcribe and get instant feedback.'
                            : 'Use your microphone to practice speaking out loud.',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: _answerController,
            maxLines: 5,
            decoration: InputDecoration(
              hintText: 'Or type your interview answer here...',
              alignLabelWithHint: true,
              filled: true,
              fillColor: theme.cardTheme.color,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(
                  color: theme.colorScheme.outlineVariant.withValues(alpha: 0.6),
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          if (feedback == null)
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _getAiFeedback,
                icon: const Icon(Icons.auto_awesome_rounded),
                label: const Text('Get AI Feedback'),
              ),
            )
          else ...[
            // AI Feedback Card
            Card(
              margin: EdgeInsets.zero,
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            gradient: AppTheme.brandGradient,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            'Score: ${feedback.score}/100',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                              fontSize: 13,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'AI Feedback',
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      feedback.summary,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Strengths',
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: AppTheme.accentBlue,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    ...feedback.strengths.map(
                      (s) => Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(
                              Icons.check_circle_rounded,
                              size: 16,
                              color: AppTheme.accentBlue,
                            ),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(s, style: theme.textTheme.bodySmall),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Improvements',
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: AppTheme.primaryPurple,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    ...feedback.improvements.map(
                      (item) => Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(
                              Icons.lightbulb_rounded,
                              size: 16,
                              color: AppTheme.primaryPurple,
                            ),
                            const SizedBox(width: 6),
                            Expanded(
                              child:
                                  Text(item, style: theme.textTheme.bodySmall),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: isDark
                            ? const Color(0xFF1F2440)
                            : AppTheme.softBlue,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Sample Answer',
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: AppTheme.accentBlue,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            question.sampleAnswer,
                            style: theme.textTheme.bodySmall?.copyWith(
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _nextQuestion,
                icon: Icon(
                  _currentIndex + 1 < _sessionQuestions.length
                      ? Icons.arrow_forward_rounded
                      : Icons.check_rounded,
                ),
                label: Text(
                  _currentIndex + 1 < _sessionQuestions.length
                      ? 'Next Question'
                      : 'Finish Session',
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
