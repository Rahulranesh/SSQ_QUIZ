import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/question.dart';
import '../models/quiz_session.dart';
import '../models/quiz_answer.dart';
import '../models/quiz_result.dart';

class StorageService {
  static const String _questionsBox = 'questions';
  static const String _quizSessionsBox = 'quiz_sessions';
  static const String _quizResultsBox = 'quiz_results';
  static const String _currentQuizKey = 'current_quiz_session';
  static const String _hasCompletedQuizKey = 'has_completed_quiz';

  static Future<void> init() async {
    await Hive.initFlutter();
    
    // Register adapters
    Hive.registerAdapter(QuestionAdapter());
    Hive.registerAdapter(QuizSessionAdapter());
    Hive.registerAdapter(QuizAnswerAdapter());
    Hive.registerAdapter(QuizResultAdapter());

    // Open boxes
    await Hive.openBox<Question>(_questionsBox);
    await Hive.openBox<QuizSession>(_quizSessionsBox);
    await Hive.openBox<QuizResult>(_quizResultsBox);
  }

  // Question operations
  static Box<Question> get _questionBox => Hive.box<Question>(_questionsBox);

  static Question? getQuestion(String id) {
    return _questionBox.get(id);
  }

  static List<Question> getAllQuestions() {
    return _questionBox.values.toList();
  }

  // Quiz Session operations
  static Box<QuizSession> get _quizSessionBox => 
      Hive.box<QuizSession>(_quizSessionsBox);

  static QuizSession? getQuizSession(String id) {
    return _quizSessionBox.get(id);
  }

  static List<QuizSession> getAllQuizSessions() {
    return _quizSessionBox.values.toList();
  }

  static List<QuizSession> getActiveQuizSessions() {
    return _quizSessionBox.values.where((s) => s.isActive).toList();
  }

  // Quiz Result operations
  static Box<QuizResult> get _quizResultBox => 
      Hive.box<QuizResult>(_quizResultsBox);

  static Future<void> saveQuizResult(QuizResult result) async {
    await _quizResultBox.put(result.id, result);
  }

  static QuizResult? getQuizResult(String id) {
    return _quizResultBox.get(id);
  }

  static List<QuizResult> getAllQuizResults() {
    return _quizResultBox.values.toList();
  }

  static List<QuizResult> getResultsForSession(String sessionId) {
    return _quizResultBox.values
        .where((r) => r.quizSessionId == sessionId)
        .toList();
  }

  // SharedPreferences operations
  static Future<void> setCurrentQuizSession(String? sessionId) async {
    final prefs = await SharedPreferences.getInstance();
    if (sessionId == null) {
      await prefs.remove(_currentQuizKey);
    } else {
      await prefs.setString(_currentQuizKey, sessionId);
    }
  }

  static Future<String?> getCurrentQuizSession() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_currentQuizKey);
  }

  static Future<void> setHasCompletedQuiz(String sessionId, bool completed) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('$_hasCompletedQuizKey\_$sessionId', completed);
  }

  static Future<bool> hasCompletedQuiz(String sessionId) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('$_hasCompletedQuizKey\_$sessionId') ?? false;
  }

  // Initialize with sample data
  static Future<void> initializeSampleData() async {
    // Check if data already exists
    if (_questionBox.isNotEmpty) {
      return;
    }

    // Sample questions
    final sampleQuestions = [
      Question(
        id: 'q1',
        questionText: 'What is the capital of France?',
        options: ['London', 'Berlin', 'Paris', 'Madrid'],
        correctAnswerIndex: 2,
        explanation: 'Paris is the capital and largest city of France.',
      ),
      Question(
        id: 'q2',
        questionText: 'Which planet is known as the Red Planet?',
        options: ['Venus', 'Mars', 'Jupiter', 'Saturn'],
        correctAnswerIndex: 1,
        explanation: 'Mars is called the Red Planet due to its reddish appearance.',
      ),
      Question(
        id: 'q3',
        questionText: 'What is 2 + 2?',
        options: ['3', '4', '5', '6'],
        correctAnswerIndex: 1,
        explanation: 'Basic arithmetic: 2 + 2 equals 4.',
      ),
      Question(
        id: 'q4',
        questionText: 'Who wrote "Romeo and Juliet"?',
        options: ['Charles Dickens', 'William Shakespeare', 'Jane Austen', 'Mark Twain'],
        correctAnswerIndex: 1,
        explanation: 'William Shakespeare wrote the famous play "Romeo and Juliet".',
      ),
      Question(
        id: 'q5',
        questionText: 'What is the largest ocean on Earth?',
        options: ['Atlantic Ocean', 'Indian Ocean', 'Arctic Ocean', 'Pacific Ocean'],
        correctAnswerIndex: 3,
        explanation: 'The Pacific Ocean is the largest and deepest ocean on Earth.',
      ),
      Question(
        id: 'q6',
        questionText: 'Which programming language is known for its use in web development?',
        options: ['Python', 'JavaScript', 'C++', 'Swift'],
        correctAnswerIndex: 1,
        explanation: 'JavaScript is primarily used for web development and runs in browsers.',
      ),
      Question(
        id: 'q7',
        questionText: 'What is the chemical symbol for gold?',
        options: ['Go', 'Gd', 'Au', 'Ag'],
        correctAnswerIndex: 2,
        explanation: 'Au is the chemical symbol for gold, from the Latin word "aurum".',
      ),
      Question(
        id: 'q8',
        questionText: 'In which year did World War II end?',
        options: ['1943', '1944', '1945', '1946'],
        correctAnswerIndex: 2,
        explanation: 'World War II ended in 1945 with the surrender of Japan.',
      ),
      Question(
        id: 'q9',
        questionText: 'What is the smallest prime number?',
        options: ['0', '1', '2', '3'],
        correctAnswerIndex: 2,
        explanation: '2 is the smallest prime number and the only even prime.',
      ),
      Question(
        id: 'q10',
        questionText: 'Which continent is the Sahara Desert located in?',
        options: ['Asia', 'Africa', 'Australia', 'South America'],
        correctAnswerIndex: 1,
        explanation: 'The Sahara Desert is located in Africa and is the largest hot desert.',
      ),
    ];

    // Add questions directly to Hive box
    for (var question in sampleQuestions) {
      await _questionBox.put(question.id, question);
    }

    // Create default quiz session
    final defaultSession = QuizSession(
      id: 'session1',
      title: 'General Knowledge Quiz',
      description: 'Test your general knowledge with these questions',
      questionIds: sampleQuestions.map((q) => q.id).toList(),
      timeLimit: null, // No time limit
      isActive: true,
      createdAt: DateTime.now(),
    );

    // Add quiz session directly to Hive box
    await _quizSessionBox.put(defaultSession.id, defaultSession);
  }
}
