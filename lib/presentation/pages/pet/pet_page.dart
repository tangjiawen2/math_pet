import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:math_pet/core/theme/app_theme.dart';
import 'package:math_pet/data/models/pet/pet.dart';
import 'package:math_pet/presentation/providers/pet_provider.dart';
import 'package:math_pet/presentation/providers/inventory_provider.dart';
import 'package:math_pet/data/models/inventory/item.dart';

class PetPage extends ConsumerStatefulWidget {
  const PetPage({super.key});

  @override
  ConsumerState<PetPage> createState() => _PetPageState();
}

class _PetPageState extends ConsumerState<PetPage> {
  bool _isPlaying = false;

  @override
  Widget build(BuildContext context) {
    final pet = ref.watch(petProvider.notifier).getCurrentPet();
    final inventory = ref.watch(inventoryProvider);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.secondaryLight,
              AppColors.background,
            ],
          ),
        ),
        child: SafeArea(
          child: pet == null
              ? const Center(child: Text('还没有宠物'))
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      _buildPetHeader(pet),
                      const SizedBox(height: 20),
                      _buildPetDisplay(pet),
                      const SizedBox(height: 20),
                      _buildStatusBars(pet),
                      const SizedBox(height: 20),
                      _buildExperienceBar(pet),
                      const SizedBox(height: 30),
                      _buildActionButtons(inventory),
                    ],
                  ),
                ),
        ),
      ),
    );
  }

  Widget _buildPetHeader(Pet pet) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          pet.name,
          style: AppTextStyles.heading2,
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Text(
            'Lv.${pet.level} · ${pet.evolutionName}',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPetDisplay(Pet pet) {
    final petEmoji = _getPetEmoji(pet.type, pet.evolutionStage);

    return GestureDetector(
      onTap: _isPlaying ? null : () => _playWithPet(pet),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        height: 200,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withOpacity(0.2),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Center(
          child: AnimatedScale(
            scale: _isPlaying ? 1.2 : 1.0,
            duration: const Duration(milliseconds: 200),
            child: Text(
              petEmoji,
              style: const TextStyle(fontSize: 100),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatusBars(Pet pet) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          _buildStatusBarRow(
            '饥饿度',
            pet.state.hunger,
            AppColors.hungerColor,
            Icons.restaurant,
            '喂食',
            () => _showFoodDialog(),
          ),
          const SizedBox(height: 16),
          _buildStatusBarRow(
            '清洁度',
            pet.state.cleanliness,
            AppColors.cleanlinessColor,
            Icons.cleaning_services,
            '清洁',
            () => _showCleanDialog(),
          ),
          const SizedBox(height: 16),
          _buildStatusBarRow(
            '心情值',
            pet.state.happiness,
            AppColors.happinessColor,
            Icons.favorite,
            '玩耍',
            () => _playWithPet(pet),
          ),
          const SizedBox(height: 16),
          _buildStatusBarRow(
            '健康值',
            pet.state.health,
            AppColors.healthColor,
            Icons.health_and_safety,
            '治疗',
            () => _showMedicineDialog(),
            showButton: pet.state.health < 100,
          ),
        ],
      ),
    );
  }

  Widget _buildStatusBarRow(
    String label,
    double value,
    Color color,
    IconData icon,
    String actionText,
    VoidCallback action, {
    bool showButton = true,
  }) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: color),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: AppTextStyles.caption),
              const SizedBox(height: 4),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: value / 100,
                  backgroundColor: color.withOpacity(0.2),
                  valueColor: AlwaysStoppedAnimation<Color>(color),
                  minHeight: 10,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Text(
          '${value.toInt()}%',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        if (showButton) ...[
          const SizedBox(width: 8),
          GestureDetector(
            onTap: action,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                actionText,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildExperienceBar(Pet pet) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('经验值', style: AppTextStyles.body2),
              Text(
                '${pet.experience}/${pet.experienceToNextLevel}',
                style: AppTextStyles.body2,
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: pet.experienceProgress,
              backgroundColor: AppColors.accent.withOpacity(0.2),
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.accent),
              minHeight: 12,
            ),
          ),
          if (pet.canEvolve) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.accent,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.auto_awesome, color: Colors.white),
                  const SizedBox(width: 8),
                  const Text(
                    '宠物可以进化了！',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildActionButtons(List inventory) {
    return Row(
      children: [
        Expanded(
          child: _buildActionButton(
            '喂食',
            Icons.restaurant,
            AppColors.hungerColor,
            () => _showFoodDialog(),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildActionButton(
            '清洁',
            Icons.cleaning_services,
            AppColors.cleanlinessColor,
            () => _showCleanDialog(),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildActionButton(
            '玩耍',
            Icons.sports_esports,
            AppColors.happinessColor,
            () => _playWithPet(ref.read(petProvider.notifier).getCurrentPet()!),
          ),
        ),
      ],
    );
  }

  Widget _buildActionButton(
    String label,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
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
            Icon(icon, color: Colors.white, size: 28),
            const SizedBox(height: 4),
            Text(
              label,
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

  void _showFoodDialog() {
    final inventory = ref.read(inventoryProvider);
    final foodItems = inventory
        .where((item) => item.quantity > 0)
        .map((inv) => MapEntry(inv, ItemData.getById(inv.itemId)))
        .where((entry) => entry.value?.type == ItemType.food)
        .toList();

    if (foodItems.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('没有食物了，快去商店购买！')),
      );
      return;
    }

    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('选择食物', style: AppTextStyles.heading3),
            const SizedBox(height: 16),
            ...foodItems.map((entry) {
              final inv = entry.key;
              final item = entry.value!;
              return ListTile(
                leading: Text(item.iconPath, style: const TextStyle(fontSize: 32)),
                title: Text(item.name),
                subtitle: Text('恢复 ${item.effects['hunger']} 饥饿度'),
                trailing: Text('x${inv.quantity}'),
                onTap: () {
                  ref.read(inventoryProvider.notifier).useItem(item.id);
                  Navigator.pop(context);
                },
              );
            }),
          ],
        ),
      ),
    );
  }

  void _showCleanDialog() {
    final inventory = ref.read(inventoryProvider);
    final cleanItems = inventory
        .where((item) => item.quantity > 0)
        .map((inv) => MapEntry(inv, ItemData.getById(inv.itemId)))
        .where((entry) => entry.value?.type == ItemType.cleaning)
        .toList();

    if (cleanItems.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('没有清洁用品了，快去商店购买！')),
      );
      return;
    }

    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('选择清洁用品', style: AppTextStyles.heading3),
            const SizedBox(height: 16),
            ...cleanItems.map((entry) {
              final inv = entry.key;
              final item = entry.value!;
              return ListTile(
                leading: Text(item.iconPath, style: const TextStyle(fontSize: 32)),
                title: Text(item.name),
                subtitle: Text('恢复 ${item.effects['cleanliness']} 清洁度'),
                trailing: Text('x${inv.quantity}'),
                onTap: () {
                  ref.read(inventoryProvider.notifier).useItem(item.id);
                  Navigator.pop(context);
                },
              );
            }),
          ],
        ),
      ),
    );
  }

  void _showMedicineDialog() {
    final inventory = ref.read(inventoryProvider);
    final medicineItems = inventory
        .where((item) => item.quantity > 0)
        .map((inv) => MapEntry(inv, ItemData.getById(inv.itemId)))
        .where((entry) => entry.value?.type == ItemType.medicine)
        .toList();

    if (medicineItems.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('没有药品了，快去商店购买！')),
      );
      return;
    }

    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('选择药品', style: AppTextStyles.heading3),
            const SizedBox(height: 16),
            ...medicineItems.map((entry) {
              final inv = entry.key;
              final item = entry.value!;
              return ListTile(
                leading: Text(item.iconPath, style: const TextStyle(fontSize: 32)),
                title: Text(item.name),
                subtitle: Text('恢复 ${item.effects['health']} 健康值'),
                trailing: Text('x${inv.quantity}'),
                onTap: () {
                  ref.read(inventoryProvider.notifier).useItem(item.id);
                  Navigator.pop(context);
                },
              );
            }),
          ],
        ),
      ),
    );
  }

  Future<void> _playWithPet(Pet pet) async {
    setState(() => _isPlaying = true);

    // Free play: increase happiness slightly
    await ref.read(petProvider.notifier).playWithPet(pet.id, 5);

    await Future.delayed(const Duration(milliseconds: 500));

    setState(() => _isPlaying = false);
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
