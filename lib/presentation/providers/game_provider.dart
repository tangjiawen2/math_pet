import 'dart:math';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:math_pet/data/models/question/question.dart';
import 'package:math_pet/data/services/storage_service.dart';
import 'package:math_pet/presentation/providers/user_provider.dart';
import 'package:math_pet/presentation/providers/pet_provider.dart';
import 'package:uuid/uuid.dart';

class GameState {
  final Question? currentQuestion;
  final int score;
  final int streak;
  final bool showResult;
  final bool? lastAnswerCorrect;
  final int timeRemaining;

  const GameState({
    this.currentQuestion,
    this.score = 0,
    this.streak = 0,
    this.showResult = false,
    this.lastAnswerCorrect,
    this.timeRemaining = 30,
  });

  GameState copyWith({
    Question? currentQuestion,
    int? score,
    int? streak,
    bool? showResult,
    bool? lastAnswerCorrect,
    int? timeRemaining,
  }) {
    return GameState(
      currentQuestion: currentQuestion ?? this.currentQuestion,
      score: score ?? this.score,
      streak: streak ?? this.streak,
      showResult: showResult ?? this.showResult,
      lastAnswerCorrect: lastAnswerCorrect ?? this.lastAnswerCorrect,
      timeRemaining: timeRemaining ?? this.timeRemaining,
    );
  }
}

class GameNotifier extends StateNotifier<GameState> {
  final Ref ref;
  final Random _random = Random();

  GameNotifier(this.ref) : super(const GameState());

  Question generateQuestion(int grade, int difficultyLevel) {
    final configs = DifficultyConfig.gradeConfigs[grade] ??
        DifficultyConfig.gradeConfigs[1]!;
    final config = difficultyLevel <= configs.length
        ? configs[difficultyLevel - 1]
        : configs.last;

    final type = config.allowedTypes[_random.nextInt(config.allowedTypes.length)];
    var a = config.minNumber + _random.nextInt(config.maxNumber - config.minNumber);
    var b = config.minNumber + _random.nextInt(config.maxNumber - config.minNumber);

    String expression;
    int correctAnswer;

    switch (type) {
      case QuestionType.addition:
        expression = '$a + $b';
        correctAnswer = a + b;
        break;
      case QuestionType.subtraction:
        if (a < b) {
          final temp = a;
          a = b;
          b = temp;
        }
        expression = '$a - $b';
        correctAnswer = a - b;
        break;
      case QuestionType.multiplication:
        b = 1 + _random.nextInt(min(12, config.maxNumber));
        expression = '$a × $b';
        correctAnswer = a * b;
        break;
      case QuestionType.division:
        b = 1 + _random.nextInt(min(12, config.maxNumber));
        correctAnswer = a;
        final dividend = a * b;
        expression = '$dividend ÷ $b';
        break;
      case QuestionType.mixed:
        return generateQuestion(grade, difficultyLevel);
    }

    return Question(
      id: const Uuid().v4(),
      type: type,
      difficultyLevel: config.level,
      expression: expression,
      correctAnswer: correctAnswer,
      grade: grade,
      timeLimit: config.timeLimit,
      baseScore: config.coinReward,
    );
  }

  void startGame() {
    final user = ref.read(userProvider).value;
    if (user == null) return;

    final question = generateQuestion(user.grade, 1);
    state = GameState(
      currentQuestion: question,
      timeRemaining: question.timeLimit,
    );
  }

  Future<bool> submitAnswer(int answer) async {
    final question = state.currentQuestion;
    if (question == null) return false;

    final isCorrect = answer == question.correctAnswer;

    // Calculate rewards
    int coinReward = 0;
    int expReward = 0;

    if (isCorrect) {
      final streakBonus = (state.streak + 1) * 2;
      coinReward = question.coinReward + streakBonus;
      expReward = question.expReward + (state.streak + 1);
    }

    // Save record
    final record = QuestionRecord(
      id: const Uuid().v4(),
      questionId: question.id,
      expression: question.expression,
      correctAnswer: question.correctAnswer,
      userAnswer: answer,
      isCorrect: isCorrect,
      timeSpent: (question.timeLimit - state.timeRemaining) * 1000,
      difficultyLevel: question.difficultyLevel,
      answeredAt: DateTime.now(),
      rewardCoins: coinReward,
      rewardExp: expReward,
    );

    await StorageService.recordBox.add(record);

    // Update user stats
    await ref.read(userProvider.notifier).recordAnswer(isCorrect, coinReward, expReward);

    // Update pet experience
    if (isCorrect) {
      await ref.read(petProvider.notifier).addExperience(expReward);
    }

    state = state.copyWith(
      score: state.score + coinReward,
      streak: isCorrect ? state.streak + 1 : 0,
      showResult: true,
      lastAnswerCorrect: isCorrect,
    );

    return isCorrect;
  }

  void nextQuestion() {
    final user = ref.read(userProvider).value;
    if (user == null) return;

    // Adaptive difficulty based on streak
    int difficulty = 1;
    if (state.streak >= 10) {
      difficulty = 3;
    } else if (state.streak >= 5) {
      difficulty = 2;
    }

    final question = generateQuestion(user.grade, difficulty);
    state = GameState(
      currentQuestion: question,
      score: state.score,
      streak: state.streak,
      timeRemaining: question.timeLimit,
    );
  }

  void tickTimer() {
    if (state.timeRemaining > 0) {
      state = state.copyWith(timeRemaining: state.timeRemaining - 1);
    }
  }

  void endGame() {
    state = const GameState();
  }
}

final gameProvider =
    StateNotifierProvider<GameNotifier, GameState>((ref) {
  return GameNotifier(ref);
});
