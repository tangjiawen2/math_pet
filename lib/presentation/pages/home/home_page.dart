import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:math_pet/core/theme/app_theme.dart';
import 'package:math_pet/data/models/pet/pet.dart';
import 'package:math_pet/presentation/providers/user_provider.dart';
import 'package:math_pet/presentation/providers/pet_provider.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(userProvider).value;
    final pet = ref.watch(petProvider.notifier).getCurrentPet();

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.primaryLight,
              AppColors.background,
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  _buildHeader(user),
                  const SizedBox(height: 20),
                  _buildPetDisplay(pet),
                  const SizedBox(height: 20),
                  _buildQuickActions(),
                  const SizedBox(height: 20),
                  _buildStats(user),
                ],
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildHeader(user) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '你好，${user?.nickname ?? "小朋友"}！',
                style: AppTextStyles.heading2,
              ),
              Text(
                '今天想和宠物玩吗？',
                style: AppTextStyles.body2,
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.accent,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.monetization_on, color: Colors.white, size: 20),
              const SizedBox(width: 4),
              Text(
                '${user?.coins ?? 0}',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPetDisplay(pet) {
    if (pet == null) {
      return Container(
        height: 300,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
        ),
        child: const Center(
          child: Text('还没有宠物，快去领养一只吧！'),
        ),
      );
    }

    final petEmoji = _getPetEmoji(pet.type, pet.evolutionStage);

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                pet.name,
                style: AppTextStyles.heading3,
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.primaryLight,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'Lv.${pet.level}',
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            pet.evolutionName,
            style: AppTextStyles.caption,
          ),
          const SizedBox(height: 20),
          // Pet display
          Container(
            width: 150,
            height: 150,
            decoration: BoxDecoration(
              color: AppColors.primaryLight.withOpacity(0.3),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                petEmoji,
                style: const TextStyle(fontSize: 80),
              ),
            ),
          ),
          const SizedBox(height: 20),
          // Status bars
          _buildStatusBar(
            '饥饿度',
            pet.state.hunger,
            AppColors.hungerColor,
            Icons.restaurant,
          ),
          const SizedBox(height: 8),
          _buildStatusBar(
            '清洁度',
            pet.state.cleanliness,
            AppColors.cleanlinessColor,
            Icons.cleaning_services,
          ),
          const SizedBox(height: 8),
          _buildStatusBar(
            '心情',
            pet.state.happiness,
            AppColors.happinessColor,
            Icons.favorite,
          ),
        ],
      ),
    );
  }

  Widget _buildStatusBar(String label, double value, Color color, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(label, style: AppTextStyles.caption),
                  Text('${value.toInt()}%', style: AppTextStyles.caption),
                ],
              ),
              const SizedBox(height: 4),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: value / 100,
                  backgroundColor: color.withOpacity(0.2),
                  valueColor: AlwaysStoppedAnimation<Color>(color),
                  minHeight: 8,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildQuickActions() {
    return Row(
      children: [
        Expanded(
          child: _buildActionCard(
            '开始答题',
            '🎮',
            AppColors.primary,
            () => context.push('/game'),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildActionCard(
            '商店',
            '🏪',
            AppColors.accent,
            () => context.push('/inventory'),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildActionCard(
            '宠物',
            '🐾',
            AppColors.secondary,
            () => context.push('/pet'),
          ),
        ),
      ],
    );
  }

  Widget _buildActionCard(String title, String emoji, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.3),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            Text(emoji, style: const TextStyle(fontSize: 32)),
            const SizedBox(height: 4),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStats(user) {
    if (user == null) return const SizedBox();

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('学习统计', style: AppTextStyles.heading3),
          const SizedBox(height: 16),
          Row(
            children: [
              _buildStatItem(
                '答题数',
                '${user.totalQuestions}',
                Icons.quiz,
                AppColors.primary,
              ),
              const SizedBox(width: 16),
              _buildStatItem(
                '正确率',
                '${(user.accuracy * 100).toInt()}%',
                Icons.check_circle,
                AppColors.success,
              ),
              const SizedBox(width: 16),
              _buildStatItem(
                '最大连对',
                '${user.maxStreak}',
                Icons.local_fire_department,
                AppColors.accent,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value, IconData icon, Color color) {
    return Expanded(
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(label, style: AppTextStyles.caption),
        ],
      ),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
          switch (index) {
            case 0:
              break;
            case 1:
              context.push('/game');
              break;
            case 2:
              context.push('/pet');
              break;
            case 3:
              context.push('/inventory');
              break;
            case 4:
              context.push('/parent');
              break;
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: '首页'),
          BottomNavigationBarItem(icon: Icon(Icons.games), label: '答题'),
          BottomNavigationBarItem(icon: Icon(Icons.pets), label: '宠物'),
          BottomNavigationBarItem(icon: Icon(Icons.inventory_2), label: '背包'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: '设置'),
        ],
      ),
    );
  }

  String _getPetEmoji(PetType type, int stage) {
    final emojis = {
      PetType.cat: ['🐱', '😺', '😸', '😻', '🦁'],
      PetType.dog: ['🐶', '🐕', '🦮', '🐕‍🦺', '🐺'],
      PetType.rabbit: ['🐰', '🐇', '🐰', '🐇', '🦊'],
      PetType.hamster: ['🐹', '🐹', '🐿️', '🦔', '🦫'],
      PetType.penguin: ['🐧', '🐧', '🐧', '🐧', '🦅'],
      PetType.dragon: ['🥚', '🐲', '🐉', '🐉', '🐲'],
    };
    final list = emojis[type] ?? ['🐱'];
    return list[(stage - 1).clamp(0, list.length - 1)];
  }
}
