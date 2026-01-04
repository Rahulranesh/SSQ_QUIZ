import 'package:hive/hive.dart';
import 'quiz_answer.dart';

part 'quiz_result.g.dart';

@HiveType(typeId: 3)
class QuizResult extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String quizSessionId;

  @HiveField(2)
  List<QuizAnswer> answers;

  @HiveField(3)
  int totalQuestions;

  @HiveField(4)
  int correctAnswers;

  @HiveField(5)
  DateTime completedAt;

  @HiveField(6)
  int? timeTaken; // in seconds

  @HiveField(7)
  bool canRetake;

  QuizResult({
    required this.id,
    required this.quizSessionId,
    required this.answers,
    required this.totalQuestions,
    required this.correctAnswers,
    required this.completedAt,
    this.timeTaken,
    this.canRetake = false,
  });

  double get scorePercentage => 
      totalQuestions > 0 ? (correctAnswers / totalQuestions) * 100 : 0;

  int get wrongAnswers => totalQuestions - correctAnswers;

  Map<String, dynamic> toJson() => {
        'id': id,
        'quizSessionId': quizSessionId,
        'answers': answers.map((a) => a.toJson()).toList(),
        'totalQuestions': totalQuestions,
        'correctAnswers': correctAnswers,
        'completedAt': completedAt.toIso8601String(),
        'timeTaken': timeTaken,
        'canRetake': canRetake,
      };

  factory QuizResult.fromJson(Map<String, dynamic> json) => QuizResult(
        id: json['id'] as String,
        quizSessionId: json['quizSessionId'] as String,
        answers: (json['answers'] as List)
            .map((a) => QuizAnswer.fromJson(a as Map<String, dynamic>))
            .toList(),
        totalQuestions: json['totalQuestions'] as int,
        correctAnswers: json['correctAnswers'] as int,
        completedAt: DateTime.parse(json['completedAt'] as String),
        timeTaken: json['timeTaken'] as int?,
        canRetake: json['canRetake'] as bool? ?? false,
      );
}
