import 'package:flutter/material.dart';
import '../models/question.dart';
import '../models/quiz_result.dart';

class ResultScreen extends StatelessWidget {
  final QuizResult result;
  final List<Question> questions;

  const ResultScreen({
    super.key,
    required this.result,
    required this.questions,
  });

  String _getFeedbackMessage() {
    final ratio = result.correctAnswers / result.totalQuestions;
    
    if (ratio == 1.0) {
      return 'Perfect Score! Excellent! 🎉';
    } else if (ratio >= 0.8) {
      return 'Excellent effort! 🎉';
    } else if (ratio >= 0.6) {
      return 'Good job! Keep going 👍';
    } else if (ratio >= 0.4) {
      return 'Nice attempt 💪';
    } else {
      return 'Keep practicing! 💪';
    }
  }

  Color _getScoreColor() {
    final ratio = result.correctAnswers / result.totalQuestions;
    if (ratio >= 0.8) return const Color(0xFF6366F1); // Indigo
    if (ratio >= 0.6) return const Color(0xFF14B8A6); // Teal
    if (ratio >= 0.4) return const Color(0xFF8B5CF6); // Violet
    return const Color(0xFF6B7280); // Grey
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false, // Prevent back navigation
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Quiz Results'),
          automaticallyImplyLeading: false,
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Score Card
              Card(
                elevation: 8,
                color: _getScoreColor(),
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    children: [
                      const Icon(
                        Icons.emoji_events,
                        size: 64,
                        color: Colors.white,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        _getFeedbackMessage(),
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        'Your Score',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${result.correctAnswers} / ${result.totalQuestions}',
                        style: const TextStyle(
                          fontSize: 56,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Statistics
              Row(
                children: [
                  Expanded(
                    child: _buildStatCard(
                      'Correct',
                      result.correctAnswers.toString(),
                      const Color(0xFF10B981),
                      Icons.check_circle,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildStatCard(
                      'Wrong',
                      result.wrongAnswers.toString(),
                      const Color(0xFFEF4444),
                      Icons.cancel,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _buildStatCard(
                'Time Taken',
                _formatTime(result.timeTaken ?? 0),
                const Color(0xFF6366F1),
                Icons.timer,
              ),
              const SizedBox(height: 24),

              // Review Answers Section
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Review Your Answers',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      ...List.generate(questions.length, (index) {
                        return _buildAnswerReview(index);
                      }),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Action Buttons
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.popUntil(context, (route) => route.isFirst);
                },
                icon: const Icon(Icons.home),
                label: const Text('Back to Home'),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                ),
              ),
              const SizedBox(height: 16),

              // Re-attempt note
              if (!result.canRetake)
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF8B5CF6).withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: const Color(0xFF8B5CF6)),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.info_outline, color: Color(0xFF8B5CF6)),
                      SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'You have completed this quiz. Re-attempts are disabled by the admin.',
                          style: TextStyle(color: Color(0xFFE5E5E5)),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard(String label, String value, Color color, IconData icon) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon, size: 32, color: color),
            const SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(fontSize: 14, color: Color(0xFF9CA3AF)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAnswerReview(int index) {
    final question = questions[index];
    final answer = result.answers[index];
    final isCorrect = answer.isCorrect;

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      color: isCorrect 
          ? const Color(0xFF163D27).withOpacity(0.5) 
          : const Color(0xFF3D1616).withOpacity(0.5),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: isCorrect 
                        ? const Color(0xFF10B981) 
                        : const Color(0xFFEF4444),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    isCorrect ? Icons.check : Icons.close,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Question ${index + 1}',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              question.questionText,
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 12),
            
            // Your answer
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isCorrect 
                    ? const Color(0xFF10B981).withOpacity(0.2) 
                    : const Color(0xFFEF4444).withOpacity(0.2),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: isCorrect 
                      ? const Color(0xFF10B981) 
                      : const Color(0xFFEF4444),
                ),
              ),
              child: Row(
                children: [
                  Text(
                    'Your Answer: ',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: isCorrect 
                          ? const Color(0xFF10B981) 
                          : const Color(0xFFEF4444),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      question.options[answer.selectedAnswerIndex],
                      style: TextStyle(
                        color: isCorrect 
                            ? const Color(0xFF6EE7B7) 
                            : const Color(0xFFFCA5A5),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            // Correct answer (if wrong)
            if (!isCorrect) ...[
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF10B981).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: const Color(0xFF10B981)),
                ),
                child: Row(
                  children: [
                    const Text(
                      'Correct Answer: ',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF10B981),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        question.options[question.correctAnswerIndex],
                        style: const TextStyle(color: Color(0xFF6EE7B7)),
                      ),
                    ),
                  ],
                ),
              ),
            ],
            
            // Explanation
            if (question.explanation != null) ...[
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF14B8A6).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.lightbulb_outline, 
                        color: Color(0xFF14B8A6), size: 20),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        question.explanation!,
                        style: const TextStyle(
                          fontSize: 14,
                          fontStyle: FontStyle.italic,
                          color: Color(0xFF99F6E4),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  String _formatTime(int seconds) {
    final minutes = seconds ~/ 60;
    final secs = seconds % 60;
    return '${minutes}m ${secs}s';
  }
}
