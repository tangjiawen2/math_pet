import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:math_pet/core/theme/app_theme.dart';
import 'package:math_pet/data/models/pet/pet.dart';
import 'package:math_pet/presentation/providers/user_provider.dart';
import 'package:math_pet/presentation/providers/pet_provider.dart';

class WelcomePage extends ConsumerStatefulWidget {
  const WelcomePage({super.key});

  @override
  ConsumerState<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends ConsumerState<WelcomePage> {
  int _currentStep = 0;
  final _nicknameController = TextEditingController();
  int _selectedGrade = 1;
  PetType? _selectedPetType;
  final _petNameController = TextEditingController();

  final List<Map<String, dynamic>> _petOptions = [
    {'type': PetType.cat, 'emoji': '🐱', 'name': '小猫'},
    {'type': PetType.dog, 'emoji': '🐕', 'name': '小狗'},
    {'type': PetType.rabbit, 'emoji': '🐰', 'name': '小兔'},
    {'type': PetType.hamster, 'emoji': '🐹', 'name': '仓鼠'},
    {'type': PetType.penguin, 'emoji': '🐧', 'name': '企鹅'},
    {'type': PetType.dragon, 'emoji': '🐲', 'name': '小龙'},
  ];

  @override
  void dispose() {
    _nicknameController.dispose();
    _petNameController.dispose();
    super.dispose();
  }

  Future<void> _completeSetup() async {
    if (_nicknameController.text.isEmpty ||
        _selectedPetType == null ||
        _petNameController.text.isEmpty) {
      return;
    }

    // Create user
    await ref.read(userProvider.notifier).createUser(
          nickname: _nicknameController.text,
          grade: _selectedGrade,
        );

    // Create initial pet
    await ref.read(petProvider.notifier).createPet(
          name: _petNameController.text,
          type: _selectedPetType!,
        );

    if (mounted) {
      context.go('/');
    }
  }

  @override
  Widget build(BuildContext context) {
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
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                Expanded(
                  child: _buildCurrentStep(),
                ),
                _buildNavigationButtons(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCurrentStep() {
    switch (_currentStep) {
      case 0:
        return _buildWelcomeStep();
      case 1:
        return _buildNameStep();
      case 2:
        return _buildGradeStep();
      case 3:
        return _buildPetStep();
      default:
        return _buildWelcomeStep();
    }
  }

  Widget _buildWelcomeStep() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(30),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(40),
            ),
            child: const Text('🎉', style: TextStyle(fontSize: 80)),
          ),
          const SizedBox(height: 40),
          const Text(
            '欢迎来到数学宠物！',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            '在这里，你可以通过答数学题\n来照顾和养成你自己的小宠物',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, color: Colors.white70),
          ),
        ],
      ),
    );
  }

  Widget _buildNameStep() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('👋', style: TextStyle(fontSize: 60)),
          const SizedBox(height: 30),
          const Text(
            '你叫什么名字？',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 30),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: TextField(
              controller: _nicknameController,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 20),
              onChanged: (_) => setState(() {}),
              decoration: const InputDecoration(
                hintText: '输入你的名字',
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(vertical: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGradeStep() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('📚', style: TextStyle(fontSize: 60)),
          const SizedBox(height: 30),
          const Text(
            '你读几年级？',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 30),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: List.generate(6, (index) {
              final grade = index + 1;
              final isSelected = _selectedGrade == grade;
              return GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedGrade = grade;
                  });
                },
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.primary : Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text(
                      '$grade年级',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: isSelected ? Colors.white : AppColors.textPrimary,
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildPetStep() {
    return Center(
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('🎁', style: TextStyle(fontSize: 60)),
            const SizedBox(height: 20),
            const Text(
              '选择你的第一只宠物！',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 30),
            Wrap(
              spacing: 16,
              runSpacing: 16,
              children: _petOptions.map((pet) {
                final isSelected = _selectedPetType == pet['type'];
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedPetType = pet['type'];
                      _petNameController.text = pet['name'];
                    });
                  },
                  child: Container(
                    width: 90,
                    height: 100,
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.accent : Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: isSelected
                          ? Border.all(color: AppColors.primary, width: 3)
                          : null,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          pet['emoji'],
                          style: const TextStyle(fontSize: 40),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          pet['name'],
                          style: TextStyle(
                            fontSize: 14,
                            color: isSelected ? Colors.white : AppColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
            if (_selectedPetType != null) ...[
              const SizedBox(height: 30),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: TextField(
                  controller: _petNameController,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 18),
                  onChanged: (_) => setState(() {}),
                  decoration: const InputDecoration(
                    hintText: '给它起个名字',
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildNavigationButtons() {
    return Row(
      children: [
        if (_currentStep > 0)
          Expanded(
            child: ElevatedButton(
              onPressed: () {
                setState(() {
                  _currentStep--;
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: AppColors.primary,
              ),
              child: const Text('上一步'),
            ),
          ),
        if (_currentStep > 0) const SizedBox(width: 16),
        Expanded(
          flex: _currentStep > 0 ? 2 : 1,
          child: ElevatedButton(
            onPressed: _canProceed()
                ? () {
                    if (_currentStep == 3) {
                      _completeSetup();
                    } else {
                      setState(() {
                        _currentStep++;
                      });
                    }
                  }
                : null,
            child: Text(_currentStep == 3 ? '开始游戏！' : '下一步'),
          ),
        ),
      ],
    );
  }

  bool _canProceed() {
    switch (_currentStep) {
      case 0:
        return true;
      case 1:
        return _nicknameController.text.isNotEmpty;
      case 2:
        return true;
      case 3:
        return _selectedPetType != null && _petNameController.text.isNotEmpty;
      default:
        return false;
    }
  }
}
