import 'package:hive/hive.dart';

part 'quiz_session.g.dart';

@HiveType(typeId: 1)
class QuizSession extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String title;

  @HiveField(2)
  String description;

  @HiveField(3)
  List<String> questionIds;

  @HiveField(4)
  int? timeLimit; 

  @HiveField(5)
  bool isActive;

  @HiveField(6)
  DateTime createdAt;

  QuizSession({
    required this.id,
    required this.title,
    required this.description,
    required this.questionIds,
    this.timeLimit,
    this.isActive = true,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'questionIds': questionIds,
        'timeLimit': timeLimit,
        'isActive': isActive,
        'createdAt': createdAt.toIso8601String(),
      };

  factory QuizSession.fromJson(Map<String, dynamic> json) => QuizSession(
        id: json['id'] as String,
        title: json['title'] as String,
        description: json['description'] as String,
        questionIds: List<String>.from(json['questionIds'] as List),
        timeLimit: json['timeLimit'] as int?,
        isActive: json['isActive'] as bool? ?? true,
        createdAt: DateTime.parse(json['createdAt'] as String),
      );
}
