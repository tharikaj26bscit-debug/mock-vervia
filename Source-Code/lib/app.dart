import 'package:material_ui/material_ui.dart';

import 'models/interview_question.dart';
import 'screens/aptitude_screen.dart';
import 'screens/auth_screen.dart';
import 'screens/coding_screen.dart';
import 'screens/daily_question_screen.dart';
import 'screens/gd_screen.dart';
import 'screens/home_screen.dart';
import 'screens/mock_screen.dart';
import 'screens/practice_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/progress_screen.dart';
import 'screens/welcome_screen.dart';
import 'services/vervia_storage.dart';
import 'theme/app_theme.dart';

enum _AppStage { welcome, login, signup, home }

class VerviaApp extends StatefulWidget {
  const VerviaApp({super.key});

  @override
  State<VerviaApp> createState() => _VerviaAppState();
}

class _VerviaAppState extends State<VerviaApp> {
  final ThemeMode _themeMode = ThemeMode.system;
  _AppStage _stage = _AppStage.welcome;
  int _selectedIndex = 0;
  QuestionCategory? _practiceCategory;
  final Set<String> _practicedIds = {'q2', 'q3'};
  final Set<String> _bookmarkedIds = {'q1'};
  int _completedMocks = 0;

  @override
  void initState() {
    super.initState();
    _hydrateState();
  }

  Future<void> _hydrateState() async {
    final practiced = await VerviaStorage.loadPracticed();
    final bookmarked = await VerviaStorage.loadBookmarked();
    final mocks = await VerviaStorage.loadCompletedMocks();
    if (!mounted) return;
    setState(() {
      _practicedIds
        ..clear()
        ..addAll(practiced);
      _bookmarkedIds
        ..clear()
        ..addAll(bookmarked);
      _completedMocks = mocks;
    });
  }

  void _togglePracticed(String id) {
    setState(() {
      if (_practicedIds.contains(id)) {
        _practicedIds.remove(id);
      } else {
        _practicedIds.add(id);
      }
    });
    VerviaStorage.savePracticed(_practicedIds);
  }

  void _toggleBookmark(String id) {
    setState(() {
      if (_bookmarkedIds.contains(id)) {
        _bookmarkedIds.remove(id);
      } else {
        _bookmarkedIds.add(id);
      }
    });
    VerviaStorage.saveBookmarked(_bookmarkedIds);
  }

  void _completeMock(List<String> questionIds) {
    setState(() {
      _completedMocks++;
      _practicedIds.addAll(questionIds);
    });
    VerviaStorage.saveCompletedMocks(_completedMocks);
    VerviaStorage.savePracticed(_practicedIds);
  }

  void _resetProgress() {
    setState(() {
      _practicedIds.clear();
      _completedMocks = 0;
    });
    VerviaStorage.savePracticed(_practicedIds);
    VerviaStorage.saveCompletedMocks(_completedMocks);
  }

  @override
  Widget build(BuildContext context) {
    final destinations = <Widget>[
      HomeScreen(
        practicedCount: _practicedIds.length,
        totalQuestions: sampleQuestions.length,
        bookmarkedCount: _bookmarkedIds.length,
        completedMocks: _completedMocks,
        onStartMock: () => setState(() => _selectedIndex = 2),
        onOpenDailyQuestion: () => Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => DailyQuestionScreen(
              questions: sampleQuestions,
              practicedIds: _practicedIds,
              onTogglePracticed: _togglePracticed,
            ),
          ),
        ),
        onOpenCategory: (category) {
          if (category == QuestionCategory.coding) {
            Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const CodingScreen()),
            );
          } else if (category == QuestionCategory.aptitude) {
            Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const AptitudeScreen()),
            );
          } else if (category == QuestionCategory.groupDiscussion) {
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const GroupDiscussionScreen(),
              ),
            );
          } else {
            setState(() {
              _practiceCategory = category;
              _selectedIndex = 1;
            });
          }
        },
      ),
      PracticeScreen(
        questions: sampleQuestions,
        selectedCategory: _practiceCategory,
        onCategoryChanged: (category) =>
            setState(() => _practiceCategory = category),
        practicedIds: _practicedIds,
        bookmarkedIds: _bookmarkedIds,
        onTogglePracticed: _togglePracticed,
        onToggleBookmark: _toggleBookmark,
      ),
      MockScreen(
        questions: sampleQuestions,
        onSessionCompleted: _completeMock,
      ),
      ProgressScreen(
        questions: sampleQuestions,
        practicedIds: _practicedIds,
        bookmarkedIds: _bookmarkedIds,
        completedMocks: _completedMocks,
        onToggleBookmark: _toggleBookmark,
        onResetProgress: _resetProgress,
      ),
      ProfileScreen(
        onLogout: () {
          VerviaStorage.clearSession();
          setState(() => _stage = _AppStage.welcome);
        },
      ),
    ];

    return MaterialApp(
      title: 'Vervia',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: switch (_stage) {
        _AppStage.welcome => WelcomeScreen(
            onGetStarted: () => setState(() => _stage = _AppStage.signup),
            onLogin: () => setState(() => _stage = _AppStage.login),
          ),
        _AppStage.login => AuthScreen(
            initialIsLogin: true,
            onAuthenticated: () => setState(() => _stage = _AppStage.home),
            onBack: () => setState(() => _stage = _AppStage.welcome),
          ),
        _AppStage.signup => AuthScreen(
            initialIsLogin: false,
            onAuthenticated: () => setState(() => _stage = _AppStage.home),
            onBack: () => setState(() => _stage = _AppStage.welcome),
          ),
        _AppStage.home => Scaffold(
              body: IndexedStack(index: _selectedIndex, children: destinations),
              bottomNavigationBar: NavigationBar(
                selectedIndex: _selectedIndex,
                onDestinationSelected: (index) =>
                    setState(() => _selectedIndex = index),
                destinations: const [
                  NavigationDestination(
                    icon: Icon(Icons.home_outlined),
                    selectedIcon: Icon(Icons.home_rounded),
                    label: 'Home',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.quiz_outlined),
                    selectedIcon: Icon(Icons.quiz_rounded),
                    label: 'Practice',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.mic_none_rounded),
                    selectedIcon: Icon(Icons.mic_rounded),
                    label: 'Mock',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.bar_chart_outlined),
                    selectedIcon: Icon(Icons.bar_chart_rounded),
                    label: 'Progress',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.person_outline_rounded),
                    selectedIcon: Icon(Icons.person_rounded),
                    label: 'Profile',
                  ),
                ],
              ),
            ),
      },
    );
  }
}
