import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:math_pet/core/theme/app_theme.dart';
import 'package:math_pet/data/services/storage_service.dart';
import 'package:math_pet/data/models/question/question.dart';
import 'package:math_pet/data/models/user/user_settings.dart';
import 'package:math_pet/presentation/providers/user_provider.dart';
import 'package:math_pet/presentation/providers/pet_provider.dart';
import 'package:intl/intl.dart';

class ParentPage extends ConsumerStatefulWidget {
  const ParentPage({super.key});

  @override
  ConsumerState<ParentPage> createState() => _ParentPageState();
}

class _ParentPageState extends ConsumerState<ParentPage> {
  bool _isAuthenticated = false;
  final _pinController = TextEditingController();
  int _selectedDays = 7;

  @override
  void dispose() {
    _pinController.dispose();
    super.dispose();
  }

  void _checkPin() {
    if (ref.read(settingsProvider.notifier).checkPin(_pinController.text)) {
      setState(() {
        _isAuthenticated = true;
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('PIN码错误')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(userProvider).value;

    if (!_isAuthenticated) {
      return _buildPinScreen();
    }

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
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
                          onPressed: () => context.go('/'),
                        ),
                        const Text('家长中心', style: AppTextStyles.heading2),
                      ],
                    ),
                    TextButton(
                      onPressed: () {
                        setState(() {
                          _isAuthenticated = false;
                          _pinController.clear();
                        });
                      },
                      child: const Text('退出'),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                _buildQuickStats(user),
                const SizedBox(height: 20),
                _buildDaySelector(),
                const SizedBox(height: 20),
                _buildStudyReport(),
                const SizedBox(height: 20),
                _buildSettings(),
                const SizedBox(height: 20),
                _buildUserSettings(user),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPinScreen() {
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
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
                      onPressed: () => context.go('/'),
                    ),
                  ],
                ),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.lock, size: 40, color: AppColors.primary),
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        '家长中心',
                        style: AppTextStyles.heading2,
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        '请输入PIN码进入',
                        style: AppTextStyles.body2,
                      ),
                      const SizedBox(height: 24),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: TextField(
                          controller: _pinController,
                          keyboardType: TextInputType.number,
                          textAlign: TextAlign.center,
                          obscureText: true,
                          style: const TextStyle(fontSize: 24, letterSpacing: 8),
                          decoration: const InputDecoration(
                            hintText: '••••',
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(vertical: 16),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton(
                        onPressed: _checkPin,
                        child: const Text('确认'),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        '默认PIN码: ${ref.watch(settingsProvider).parentPin ?? "1234"}',
                        style: const TextStyle(color: Colors.white70, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildQuickStats(user) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('${user?.nickname ?? "小朋友"} 的学习概况', style: AppTextStyles.heading3),
          const SizedBox(height: 16),
          Row(
            children: [
              _buildStatCard('总答题', '${user?.totalQuestions ?? 0}', AppColors.primary),
              const SizedBox(width: 12),
              _buildStatCard('正确率', '${((user?.accuracy ?? 0) * 100).toInt()}%', AppColors.success),
              const SizedBox(width: 12),
              _buildStatCard('金币', '${user?.coins ?? 0}', AppColors.accent),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String label, String value, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 4),
            Text(label, style: AppTextStyles.caption),
          ],
        ),
      ),
    );
  }

  Widget _buildDaySelector() {
    return Row(
      children: [7, 14, 30].map((days) {
        final isSelected = _selectedDays == days;
        return GestureDetector(
          onTap: () {
            setState(() {
              _selectedDays = days;
            });
          },
          child: Container(
            margin: const EdgeInsets.only(right: 12),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.primary : Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '最近$days天',
              style: TextStyle(
                color: isSelected ? Colors.white : AppColors.textPrimary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildStudyReport() {
    final records = StorageService.recordBox.values.toList();
    final now = DateTime.now();
    final filteredRecords = records.where((r) {
      final diff = now.difference(r.answeredAt).inDays;
      return diff <= _selectedDays;
    }).toList();

    final totalQuestions = filteredRecords.length;
    final correctQuestions = filteredRecords.where((r) => r.isCorrect).length;
    final accuracy = totalQuestions > 0 ? correctQuestions / totalQuestions : 0.0;
    final totalCoins = filteredRecords.fold<int>(0, (sum, r) => sum + r.rewardCoins);
    final avgTime = filteredRecords.isEmpty
        ? 0
        : filteredRecords.fold<int>(0, (sum, r) => sum + r.timeSpent) ~/ filteredRecords.length;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('学习报告', style: AppTextStyles.heading3),
          const SizedBox(height: 16),
          _buildReportRow('答题总数', '$totalQuestions 题'),
          _buildReportRow('正确题数', '$correctQuestions 题'),
          _buildReportRow('正确率', '${(accuracy * 100).toInt()}%'),
          _buildReportRow('获得金币', '$totalCoins'),
          _buildReportRow('平均用时', '${(avgTime / 1000).toStringAsFixed(1)}秒'),
          const SizedBox(height: 16),
          const Text('最近答题记录', style: AppTextStyles.body1),
          const SizedBox(height: 8),
          ...filteredRecords.take(5).map((record) => _buildRecordItem(record)),
        ],
      ),
    );
  }

  Widget _buildReportRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: AppTextStyles.body2),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildRecordItem(QuestionRecord record) {
    final dateFormat = DateFormat('MM-dd HH:mm');
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: record.isCorrect
            ? AppColors.success.withOpacity(0.1)
            : AppColors.error.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(
            record.isCorrect ? Icons.check_circle : Icons.cancel,
            color: record.isCorrect ? AppColors.success : AppColors.error,
            size: 20,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              '${record.expression} = ${record.correctAnswer}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Text(
            dateFormat.format(record.answeredAt),
            style: AppTextStyles.caption,
          ),
        ],
      ),
    );
  }

  Widget _buildSettings() {
    final settings = ref.watch(settingsProvider);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('设置', style: AppTextStyles.heading3),
          const SizedBox(height: 16),
          _buildSettingItem(
            '每日答题上限',
            settings.dailyQuestionLimit == 0 ? '无限制' : '${settings.dailyQuestionLimit} 题',
            Icons.quiz,
            () => _showQuestionLimitDialog(),
          ),
          _buildSettingItem(
            '每日时间限制',
            settings.dailyTimeLimit == 0 ? '无限制' : '${settings.dailyTimeLimit} 分钟',
            Icons.timer,
            () => _showTimeLimitDialog(),
          ),
          _buildSettingItem(
            '题目难度',
            _getDifficultyLabel(settings.difficultyMode),
            Icons.tune,
            () => _showDifficultyDialog(),
          ),
          _buildSettingItem(
            '修改PIN码',
            '更改家长PIN码',
            Icons.lock,
            () => _showChangePinDialog(),
          ),
        ],
      ),
    );
  }

  String _getDifficultyLabel(DifficultyMode mode) {
    switch (mode) {
      case DifficultyMode.adaptive:
        return '自适应';
      case DifficultyMode.easy:
        return '简单';
      case DifficultyMode.medium:
        return '中等';
      case DifficultyMode.hard:
        return '困难';
      case DifficultyMode.custom:
        return '自定义';
    }
  }

  Widget _buildUserSettings(user) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('用户设置', style: AppTextStyles.heading3),
          const SizedBox(height: 16),
          _buildSettingItem(
            '修改年级',
            '当前: ${user?.grade ?? 1}年级',
            Icons.school,
            () => _showGradeDialog(user),
          ),
          _buildSettingItem(
            '修改宠物',
            '选择当前宠物',
            Icons.pets,
            () => _showPetDialog(),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingItem(String title, String subtitle, IconData icon, VoidCallback onTap) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.primaryLight,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: AppColors.primary),
      ),
      title: Text(title),
      subtitle: Text(subtitle, style: AppTextStyles.caption),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }

  void _showQuestionLimitDialog() {
    final settings = ref.read(settingsProvider);
    int selectedLimit = settings.dailyQuestionLimit;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('每日答题上限'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('设置每天最多可以答多少题'),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                children: [0, 10, 20, 30, 50, 100].map((limit) {
                  final isSelected = selectedLimit == limit;
                  return ChoiceChip(
                    label: Text(limit == 0 ? '无限制' : '$limit题'),
                    selected: isSelected,
                    onSelected: (selected) {
                      setState(() {
                        selectedLimit = limit;
                      });
                    },
                  );
                }).toList(),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('取消'),
            ),
            ElevatedButton(
              onPressed: () {
                ref.read(settingsProvider.notifier).setDailyQuestionLimit(selectedLimit);
                Navigator.pop(context);
              },
              child: const Text('确定'),
            ),
          ],
        ),
      ),
    );
  }

  void _showTimeLimitDialog() {
    final settings = ref.read(settingsProvider);
    int selectedMinutes = settings.dailyTimeLimit;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('每日时间限制'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('设置每天最多可以使用多长时间'),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                children: [0, 15, 30, 45, 60, 120].map((minutes) {
                  final isSelected = selectedMinutes == minutes;
                  return ChoiceChip(
                    label: Text(minutes == 0 ? '无限制' : '$minutes分钟'),
                    selected: isSelected,
                    onSelected: (selected) {
                      setState(() {
                        selectedMinutes = minutes;
                      });
                    },
                  );
                }).toList(),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('取消'),
            ),
            ElevatedButton(
              onPressed: () {
                ref.read(settingsProvider.notifier).setDailyTimeLimit(selectedMinutes);
                Navigator.pop(context);
              },
              child: const Text('确定'),
            ),
          ],
        ),
      ),
    );
  }

  void _showDifficultyDialog() {
    final settings = ref.read(settingsProvider);
    DifficultyMode selectedMode = settings.difficultyMode;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('题目难度'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: DifficultyMode.values.map((mode) {
              return RadioListTile<DifficultyMode>(
                title: Text(_getDifficultyLabel(mode)),
                value: mode,
                groupValue: selectedMode,
                onChanged: (value) {
                  setState(() {
                    selectedMode = value!;
                  });
                },
              );
            }).toList(),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('取消'),
            ),
            ElevatedButton(
              onPressed: () {
                ref.read(settingsProvider.notifier).setDifficultyMode(selectedMode);
                Navigator.pop(context);
              },
              child: const Text('确定'),
            ),
          ],
        ),
      ),
    );
  }

  void _showChangePinDialog() {
    final currentPinController = TextEditingController();
    final newPinController = TextEditingController();
    final confirmPinController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('修改PIN码'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: currentPinController,
              keyboardType: TextInputType.number,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: '当前PIN码',
                hintText: '请输入当前PIN码',
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: newPinController,
              keyboardType: TextInputType.number,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: '新PIN码',
                hintText: '请输入4位数字PIN码',
              ),
              maxLength: 4,
            ),
            const SizedBox(height: 8),
            TextField(
              controller: confirmPinController,
              keyboardType: TextInputType.number,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: '确认新PIN码',
                hintText: '请再次输入新PIN码',
              ),
              maxLength: 4,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              currentPinController.dispose();
              newPinController.dispose();
              confirmPinController.dispose();
            },
            child: const Text('取消'),
          ),
          ElevatedButton(
            onPressed: () async {
              if (!ref.read(settingsProvider.notifier).checkPin(currentPinController.text)) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('当前PIN码错误')),
                );
                return;
              }

              if (newPinController.text.length != 4) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('新PIN码必须是4位数字')),
                );
                return;
              }

              if (newPinController.text != confirmPinController.text) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('两次输入的PIN码不一致')),
                );
                return;
              }

              await ref.read(settingsProvider.notifier).setParentPin(newPinController.text);

              if (context.mounted) {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('PIN码修改成功')),
                );
              }

              currentPinController.dispose();
              newPinController.dispose();
              confirmPinController.dispose();
            },
            child: const Text('确定'),
          ),
        ],
      ),
    );
  }

  void _showGradeDialog(user) {
    if (user == null) return;

    int selectedGrade = user.grade;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('修改年级'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('选择孩子的年级'),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: List.generate(6, (index) {
                  final grade = index + 1;
                  final isSelected = selectedGrade == grade;
                  return ChoiceChip(
                    label: Text('$grade年级'),
                    selected: isSelected,
                    onSelected: (selected) {
                      setState(() {
                        selectedGrade = grade;
                      });
                    },
                  );
                }),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('取消'),
            ),
            ElevatedButton(
              onPressed: () async {
                await ref.read(userProvider.notifier).updateGrade(selectedGrade);
                if (context.mounted) {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('年级修改成功')),
                  );
                }
              },
              child: const Text('确定'),
            ),
          ],
        ),
      ),
    );
  }

  void _showPetDialog() {
    final pets = ref.read(petProvider).value ?? [];
    final user = ref.read(userProvider).value;

    if (pets.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('还没有宠物，请先领养一只')),
      );
      return;
    }

    String? selectedPetId = user?.currentPetId ?? pets.first.id;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('选择当前宠物'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: pets.map((pet) {
              final isSelected = selectedPetId == pet.id;
              return RadioListTile<String>(
                title: Text(pet.name),
                subtitle: Text('Lv.${pet.level} - ${pet.evolutionName}'),
                secondary: Text(_getPetEmoji(pet.type, pet.evolutionStage)),
                value: pet.id,
                groupValue: selectedPetId,
                onChanged: (value) {
                  setState(() {
                    selectedPetId = value;
                  });
                },
              );
            }).toList(),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('取消'),
            ),
            ElevatedButton(
              onPressed: () async {
                if (selectedPetId != null) {
                  await ref.read(userProvider.notifier).setCurrentPet(selectedPetId!);
                  ref.read(petProvider.notifier).loadPets();
                  if (context.mounted) {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('当前宠物已更改')),
                    );
                  }
                }
              },
              child: const Text('确定'),
            ),
          ],
        ),
      ),
    );
  }

  String _getPetEmoji(type, int stage) {
    final emojis = {
      'cat': ['🐱', '😺', '😸', '😻', '🦁'],
      'dog': ['🐶', '🐕', '🦮', '🐕‍🦺', '🐺'],
      'rabbit': ['🐰', '🐇', '🐰', '🐇', '🦊'],
      'hamster': ['🐹', '🐹', '🐿️', '🦔', '🦫'],
      'penguin': ['🐧', '🐧', '🐧', '🐧', '🦅'],
      'dragon': ['🥚', '🐲', '🐉', '🐉', '🐲'],
    };
    final list = emojis[type.toString().split('.').last] ?? ['🐱'];
    return list[(stage - 1).clamp(0, list.length - 1)];
  }
}
