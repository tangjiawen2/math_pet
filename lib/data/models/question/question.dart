import 'package:hive/hive.dart';

part 'question.g.dart';

enum QuestionType {
  addition,
  subtraction,
  multiplication,
  division,
  mixed,
}

class Question {
  final String id;
  final QuestionType type;
  final int difficultyLevel;
  final String expression;
  final int correctAnswer;
  final List<int>? options;
  final int timeLimit;
  final int baseScore;
  final int grade;

  Question({
    required this.id,
    required this.type,
    required this.difficultyLevel,
    required this.expression,
    required this.correctAnswer,
    this.options,
    this.timeLimit = 30,
    this.baseScore = 10,
    this.grade = 1,
  });

  int get coinReward => baseScore * difficultyLevel;
  int get expReward => 5 * difficultyLevel;
}

@HiveType(typeId: 20)
class QuestionRecord extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String questionId;

  @HiveField(2)
  final String expression;

  @HiveField(3)
  final int correctAnswer;

  @HiveField(4)
  final int userAnswer;

  @HiveField(5)
  final bool isCorrect;

  @HiveField(6)
  final int timeSpent;

  @HiveField(7)
  final int difficultyLevel;

  @HiveField(8)
  final DateTime answeredAt;

  @HiveField(9)
  final int rewardCoins;

  @HiveField(10)
  final int rewardExp;

  QuestionRecord({
    required this.id,
    required this.questionId,
    required this.expression,
    required this.correctAnswer,
    required this.userAnswer,
    required this.isCorrect,
    required this.timeSpent,
    required this.difficultyLevel,
    required this.answeredAt,
    this.rewardCoins = 0,
    this.rewardExp = 0,
  });
}

class DifficultyConfig {
  final int level;
  final int minNumber;
  final int maxNumber;
  final List<QuestionType> allowedTypes;
  final int timeLimit;
  final int coinReward;
  final int expReward;

  const DifficultyConfig({
    required this.level,
    required this.minNumber,
    required this.maxNumber,
    required this.allowedTypes,
    this.timeLimit = 30,
    this.coinReward = 10,
    this.expReward = 5,
  });

  static const Map<int, List<DifficultyConfig>> gradeConfigs = {
    1: [
      DifficultyConfig(
        level: 1,
        minNumber: 1,
        maxNumber: 10,
        allowedTypes: [QuestionType.addition],
      ),
      DifficultyConfig(
        level: 2,
        minNumber: 1,
        maxNumber: 20,
        allowedTypes: [QuestionType.addition],
      ),
      DifficultyConfig(
        level: 3,
        minNumber: 1,
        maxNumber: 10,
        allowedTypes: [QuestionType.addition, QuestionType.subtraction],
      ),
    ],
    2: [
      DifficultyConfig(
        level: 1,
        minNumber: 1,
        maxNumber: 20,
        allowedTypes: [QuestionType.addition, QuestionType.subtraction],
      ),
      DifficultyConfig(
        level: 2,
        minNumber: 1,
        maxNumber: 50,
        allowedTypes: [QuestionType.addition, QuestionType.subtraction],
      ),
      DifficultyConfig(
        level: 3,
        minNumber: 1,
        maxNumber: 100,
        allowedTypes: [QuestionType.addition, QuestionType.subtraction],
      ),
    ],
    3: [
      DifficultyConfig(
        level: 1,
        minNumber: 1,
        maxNumber: 100,
        allowedTypes: [QuestionType.addition, QuestionType.subtraction],
      ),
      DifficultyConfig(
        level: 2,
        minNumber: 1,
        maxNumber: 10,
        allowedTypes: [QuestionType.multiplication],
      ),
      DifficultyConfig(
        level: 3,
        minNumber: 1,
        maxNumber: 10,
        allowedTypes: [QuestionType.multiplication, QuestionType.division],
      ),
    ],
    4: [
      DifficultyConfig(
        level: 1,
        minNumber: 1,
        maxNumber: 10,
        allowedTypes: [QuestionType.multiplication, QuestionType.division],
      ),
      DifficultyConfig(
        level: 2,
        minNumber: 1,
        maxNumber: 12,
        allowedTypes: [QuestionType.multiplication, QuestionType.division],
      ),
      DifficultyConfig(
        level: 3,
        minNumber: 10,
        maxNumber: 100,
        allowedTypes: [QuestionType.addition, QuestionType.subtraction,
                     QuestionType.multiplication, QuestionType.division],
      ),
    ],
    5: [
      DifficultyConfig(
        level: 1,
        minNumber: 10,
        maxNumber: 100,
        allowedTypes: [QuestionType.addition, QuestionType.subtraction],
      ),
      DifficultyConfig(
        level: 2,
        minNumber: 10,
        maxNumber: 100,
        allowedTypes: [QuestionType.multiplication, QuestionType.division],
      ),
      DifficultyConfig(
        level: 3,
        minNumber: 1,
        maxNumber: 100,
        allowedTypes: [QuestionType.mixed],
      ),
    ],
    6: [
      DifficultyConfig(
        level: 1,
        minNumber: 10,
        maxNumber: 1000,
        allowedTypes: [QuestionType.addition, QuestionType.subtraction],
      ),
      DifficultyConfig(
        level: 2,
        minNumber: 10,
        maxNumber: 100,
        allowedTypes: [QuestionType.multiplication, QuestionType.division],
      ),
      DifficultyConfig(
        level: 3,
        minNumber: 1,
        maxNumber: 100,
        allowedTypes: [QuestionType.mixed],
      ),
    ],
  };
}
