import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/question.dart';
import '../models/quiz_session.dart';
import '../models/quiz_answer.dart';
import '../models/quiz_result.dart';
import '../services/storage_service.dart';
import '../services/network_service.dart';
import 'result_screen.dart';

class QuizScreen extends StatefulWidget {
  final QuizSession quizSession;

  const QuizScreen({super.key, required this.quizSession});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> with WidgetsBindingObserver {
  int _currentQuestionIndex = 0;
  List<Question> _questions = [];
  Map<int, int> _userAnswers = {}; // Store answers by question index
  Timer? _quizTimer;
  int _timeElapsed = 0;
  bool _isQuizLocked = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _loadQuestions();
    _startTimer();
    _checkNetworkStatus();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _quizTimer?.cancel();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      // Check network status when app resumes
      _checkNetworkStatus();
    }
  }

  void _loadQuestions() {
    _questions = widget.quizSession.questionIds
        .map((id) => StorageService.getQuestion(id))
        .whereType<Question>()
        .toList();
    setState(() {});
  }

  void _startTimer() {
    _quizTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _timeElapsed++;
      });
    });
  }

  Future<void> _checkNetworkStatus() async {
    final networkService = Provider.of<NetworkService>(context, listen: false);
    final isOnline = await networkService.checkConnectivity();

    if (isOnline && !_isQuizLocked) {
      _lockQuiz();
    }
  }

  void _lockQuiz() {
    setState(() {
      _isQuizLocked = true;
    });

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('⚠️ Quiz Locked'),
        content: const Text(
          'Internet connection detected!\n\n'
          'The quiz has been automatically locked because you turned on '
          'mobile data, Wi-Fi, or internet access during the quiz.\n\n'
          'Please turn off all network connections to continue.',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); // Close dialog
              Navigator.pop(context); // Exit quiz
            },
            child: const Text('Exit Quiz'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_questions.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Quiz')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    final currentQuestion = _questions[_currentQuestionIndex];

    return WillPopScope(
      onWillPop: () async {
        // Disable back button
        final shouldExit = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Exit Quiz?'),
            content: const Text(
              'Your progress will be lost. Are you sure you want to exit?',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('No'),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context, true),
                child: const Text('Yes'),
              ),
            ],
          ),
        );
        return shouldExit ?? false;
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.quizSession.title),
          actions: [
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  _formatTime(_timeElapsed),
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
        body: Consumer<NetworkService>(
          builder: (context, networkService, child) {
            // Real-time network monitoring
            if (networkService.isOnline && !_isQuizLocked) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                _lockQuiz();
              });
            }

            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Progress indicator
                  LinearProgressIndicator(
                    value: (_currentQuestionIndex + 1) / _questions.length,
                    backgroundColor: const Color(0xFF374151),
                    valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF6366F1)),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Question ${_currentQuestionIndex + 1} of ${_questions.length}',
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 24),
                  
                  // Question
                  Card(
                    elevation: 4,
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Text(
                        currentQuestion.questionText,
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  
                  // Options
                  Expanded(
                    child: ListView.builder(
                      itemCount: currentQuestion.options.length,
                      itemBuilder: (context, index) {
                        final isSelected = _userAnswers[_currentQuestionIndex] == index;
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: InkWell(
                            onTap: () {
                              setState(() {
                                _userAnswers[_currentQuestionIndex] = index;
                              });
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color: isSelected 
                                    ? const Color(0xFF6366F1) 
                                    : const Color(0xFF262626),
                                border: Border.all(
                                  color: isSelected 
                                      ? const Color(0xFF6366F1) 
                                      : const Color(0xFF404040),
                                  width: 2,
                                ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              padding: const EdgeInsets.all(16),
                              child: Row(
                                children: [
                                  Container(
                                    width: 30,
                                    height: 30,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: isSelected 
                                          ? Colors.white 
                                          : const Color(0xFF404040),
                                    ),
                                    child: Center(
                                      child: Text(
                                        String.fromCharCode(65 + index), // A, B, C, D
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: isSelected 
                                              ? const Color(0xFF6366F1) 
                                              : const Color(0xFFE5E5E5),
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: Text(
                                      currentQuestion.options[index],
                                      style: TextStyle(
                                        fontSize: 16,
                                        color: isSelected 
                                            ? Colors.white 
                                            : const Color(0xFFE5E5E5),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  
                  // Navigation buttons
                  Row(
                    children: [
                      // Previous button
                      if (_currentQuestionIndex > 0)
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: _handlePrevious,
                            icon: const Icon(Icons.arrow_back),
                            label: const Text('Previous'),
                            style: ElevatedButton.styleFrom(
                              minimumSize: const Size(double.infinity, 50),
                              backgroundColor: const Color(0xFF404040),
                            ),
                          ),
                        ),
                      if (_currentQuestionIndex > 0)
                        const SizedBox(width: 12),
                      // Next/Submit button
                      Expanded(
                        flex: _currentQuestionIndex > 0 ? 1 : 2,
                        child: ElevatedButton(
                          onPressed: _userAnswers.containsKey(_currentQuestionIndex) 
                              ? _handleNext 
                              : null,
                          style: ElevatedButton.styleFrom(
                            minimumSize: const Size(double.infinity, 50),
                            disabledBackgroundColor: const Color(0xFF404040),
                          ),
                          child: Text(
                            _currentQuestionIndex < _questions.length - 1
                                ? 'Next Question'
                                : 'Submit Quiz',
                            style: const TextStyle(fontSize: 18),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  void _handlePrevious() {
    setState(() {
      _currentQuestionIndex--;
    });
  }

  void _handleNext() async {
    // Check network before proceeding
    await _checkNetworkStatus();
    if (_isQuizLocked) return;

    if (_currentQuestionIndex < _questions.length - 1) {
      // Move to next question
      setState(() {
        _currentQuestionIndex++;
      });
    } else {
      // Quiz completed - evaluate all answers
      _submitQuiz();
    }
  }

  void _submitQuiz() async {
    _quizTimer?.cancel();

    // Build answers list from user selections
    List<QuizAnswer> answers = [];
    int correctAnswers = 0;

    for (int i = 0; i < _questions.length; i++) {
      final question = _questions[i];
      final selectedIndex = _userAnswers[i] ?? -1; // -1 if not answered
      final isCorrect = selectedIndex == question.correctAnswerIndex;
      
      if (isCorrect) correctAnswers++;

      answers.add(QuizAnswer(
        questionId: question.id,
        selectedAnswerIndex: selectedIndex,
        isCorrect: isCorrect,
        answeredAt: DateTime.now(),
      ));
    }

    final result = QuizResult(
      id: 'result${DateTime.now().millisecondsSinceEpoch}',
      quizSessionId: widget.quizSession.id,
      answers: answers,
      totalQuestions: _questions.length,
      correctAnswers: correctAnswers,
      completedAt: DateTime.now(),
      timeTaken: _timeElapsed,
      canRetake: false,
    );

    await StorageService.saveQuizResult(result);
    await StorageService.setHasCompletedQuiz(widget.quizSession.id, true);

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => ResultScreen(
          result: result,
          questions: _questions,
        ),
      ),
    );
  }

  String _formatTime(int seconds) {
    final minutes = seconds ~/ 60;
    final secs = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }
}
