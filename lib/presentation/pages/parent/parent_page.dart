import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:math_pet/core/theme/app_theme.dart';
import 'package:math_pet/data/services/storage_service.dart';
import 'package:math_pet/data/models/question/question.dart';
import 'package:math_pet/presentation/providers/user_provider.dart';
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
    // Simple PIN check (in production, use proper encryption)
    if (_pinController.text == '1234') {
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
                    const Text('家长中心', style: AppTextStyles.heading2),
                    TextButton(
                      onPressed: () {
                        setState(() {
                          _isAuthenticated = false;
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
                const Text(
                  '默认PIN码: 1234',
                  style: TextStyle(color: Colors.white70, fontSize: 12),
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
    // Get records from Hive
    final records = StorageService.recordBox.values.toList();
    final now = DateTime.now();
    final filteredRecords = records.where((r) {
      final diff = now.difference(r.answeredAt).inDays;
      return diff <= _selectedDays;
    }).toList();

    // Calculate statistics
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
            '限制每天答题数量',
            Icons.quiz,
          ),
          _buildSettingItem(
            '每日时间限制',
            '限制每天使用时间',
            Icons.timer,
          ),
          _buildSettingItem(
            '题目难度',
            '调整题目难度级别',
            Icons.tune,
          ),
          _buildSettingItem(
            '修改PIN码',
            '更改家长PIN码',
            Icons.lock,
          ),
        ],
      ),
    );
  }

  Widget _buildSettingItem(String title, String subtitle, IconData icon) {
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
      onTap: () {
        // TODO: Implement settings dialogs
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('$title 功能开发中')),
        );
      },
    );
  }
}
