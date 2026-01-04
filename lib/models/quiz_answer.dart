import 'package:hive/hive.dart';

part 'quiz_answer.g.dart';

@HiveType(typeId: 2)
class QuizAnswer extends HiveObject {
  @HiveField(0)
  String questionId;

  @HiveField(1)
  int selectedAnswerIndex;

  @HiveField(2)
  bool isCorrect;

  @HiveField(3)
  DateTime answeredAt;

  QuizAnswer({
    required this.questionId,
    required this.selectedAnswerIndex,
    required this.isCorrect,
    required this.answeredAt,
  });

  Map<String, dynamic> toJson() => {
        'questionId': questionId,
        'selectedAnswerIndex': selectedAnswerIndex,
        'isCorrect': isCorrect,
        'answeredAt': answeredAt.toIso8601String(),
      };

  factory QuizAnswer.fromJson(Map<String, dynamic> json) => QuizAnswer(
        questionId: json['questionId'] as String,
        selectedAnswerIndex: json['selectedAnswerIndex'] as int,
        isCorrect: json['isCorrect'] as bool,
        answeredAt: DateTime.parse(json['answeredAt'] as String),
      );
}
