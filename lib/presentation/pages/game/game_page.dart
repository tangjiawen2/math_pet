import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:math_pet/core/theme/app_theme.dart';
import 'package:math_pet/data/models/question/question.dart';
import 'package:math_pet/presentation/providers/game_provider.dart';

class GamePage extends ConsumerStatefulWidget {
  const GamePage({super.key});

  @override
  ConsumerState<GamePage> createState() => _GamePageState();
}

class _GamePageState extends ConsumerState<GamePage> {
  final _answerController = TextEditingController();
  Timer? _timer;
  bool _showCorrectAnimation = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(gameProvider.notifier).startGame();
      _startTimer();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _answerController.dispose();
    super.dispose();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      final gameState = ref.read(gameProvider);
      if (gameState.timeRemaining > 0) {
        ref.read(gameProvider.notifier).tickTimer();
      } else {
        _submitAnswer();
      }
    });
  }

  Future<void> _submitAnswer() async {
    final answer = int.tryParse(_answerController.text);
    if (answer == null) return;

    final isCorrect = await ref.read(gameProvider.notifier).submitAnswer(answer);

    setState(() {
      _showCorrectAnimation = true;
    });

    await Future.delayed(const Duration(milliseconds: 1500));

    setState(() {
      _showCorrectAnimation = false;
    });

    _answerController.clear();
    ref.read(gameProvider.notifier).nextQuestion();
    _startTimer();
  }

  @override
  Widget build(BuildContext context) {
    final gameState = ref.watch(gameProvider);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.primaryLight,
              AppColors.secondaryLight,
            ],
          ),
        ),
        child: SafeArea(
          child: gameState.currentQuestion == null
              ? const Center(child: CircularProgressIndicator())
              : Stack(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        children: [
                          _buildHeader(gameState),
                          const SizedBox(height: 30),
                          _buildQuestionCard(gameState),
                          const SizedBox(height: 30),
                          _buildAnswerInput(),
                          const Spacer(),
                          _buildStreak(gameState),
                        ],
                      ),
                    ),
                    if (_showCorrectAnimation) _buildResultOverlay(gameState),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _buildHeader(GameState gameState) {
    return Row(
      children: [
        IconButton(
          onPressed: () {
            ref.read(gameProvider.notifier).endGame();
            context.pop();
          },
          icon: const Icon(Icons.close, color: Colors.white),
        ),
        const Spacer(),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: [
              const Icon(Icons.monetization_on, color: AppColors.accent, size: 24),
              const SizedBox(width: 4),
              Text(
                '${gameState.score}',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: gameState.timeRemaining <= 10
                ? AppColors.error
                : Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: [
              Icon(
                Icons.timer,
                color: gameState.timeRemaining <= 10
                    ? Colors.white
                    : AppColors.primary,
                size: 24,
              ),
              const SizedBox(width: 4),
              Text(
                '${gameState.timeRemaining}s',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: gameState.timeRemaining <= 10
                      ? Colors.white
                      : AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildQuestionCard(GameState gameState) {
    final question = gameState.currentQuestion!;

    return Container(
      padding: const EdgeInsets.all(40),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 30,
            offset: const Offset(0, 15),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.primaryLight,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              _getQuestionTypeLabel(question.type),
              style: const TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 30),
          Text(
            question.expression,
            style: const TextStyle(
              fontSize: 56,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            '= ?',
            style: TextStyle(
              fontSize: 48,
              fontWeight: FontWeight.bold,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnswerInput() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
          ),
        ],
      ),
      child: TextField(
        controller: _answerController,
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontSize: 36,
          fontWeight: FontWeight.bold,
        ),
        decoration: const InputDecoration(
          hintText: '?',
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: 20),
        ),
        onSubmitted: (_) => _submitAnswer(),
      ),
    );
  }

  Widget _buildStreak(GameState gameState) {
    if (gameState.streak < 3) return const SizedBox();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.accent,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.local_fire_department, color: Colors.white),
          const SizedBox(width: 8),
          Text(
            '连对 ${gameState.streak} 题！',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResultOverlay(GameState gameState) {
    final isCorrect = gameState.lastAnswerCorrect ?? false;

    return Container(
      color: Colors.black26,
      child: Center(
        child: Container(
          padding: const EdgeInsets.all(40),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                isCorrect ? '🎉' : '😅',
                style: const TextStyle(fontSize: 80),
              ),
              const SizedBox(height: 16),
              Text(
                isCorrect ? '答对了！' : '答错了',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: isCorrect ? AppColors.success : AppColors.error,
                ),
              ),
              if (!isCorrect) ...[
                const SizedBox(height: 8),
                Text(
                  '正确答案是 ${gameState.currentQuestion?.correctAnswer}',
                  style: AppTextStyles.body1,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  String _getQuestionTypeLabel(QuestionType type) {
    switch (type) {
      case QuestionType.addition:
        return '加法';
      case QuestionType.subtraction:
        return '减法';
      case QuestionType.multiplication:
        return '乘法';
      case QuestionType.division:
        return '除法';
      case QuestionType.mixed:
        return '混合';
    }
  }
}
