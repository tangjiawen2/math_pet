import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:math_pet/data/models/user/user_profile.dart';
import 'package:math_pet/data/models/user/user_settings.dart';
import 'package:math_pet/data/services/storage_service.dart';
import 'package:uuid/uuid.dart';

class UserNotifier extends StateNotifier<AsyncValue<UserProfile?>> {
  UserNotifier() : super(const AsyncValue.loading()) {
    loadUser();
  }

  Future<void> loadUser() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final box = StorageService.userBox;
      if (box.isEmpty) return null;
      return box.getAt(0);
    });
  }

  Future<UserProfile> createUser({
    required String nickname,
    int grade = 1,
  }) async {
    final user = UserProfile(
      id: const Uuid().v4(),
      nickname: nickname,
      grade: grade,
      createdAt: DateTime.now(),
    );

    final box = StorageService.userBox;
    await box.put(user.id, user);
    state = AsyncValue.data(user);
    return user;
  }

  Future<void> updateUser(UserProfile user) async {
    final box = StorageService.userBox;
    await box.put(user.id, user);
    state = AsyncValue.data(user);
  }

  Future<void> addCoins(int amount) async {
    final currentUser = state.value;
    if (currentUser == null) return;

    final updatedUser = currentUser.copyWith(
      coins: currentUser.coins + amount,
    );
    await updateUser(updatedUser);
  }

  Future<void> deductCoins(int amount) async {
    final currentUser = state.value;
    if (currentUser == null) return;

    if (currentUser.coins >= amount) {
      final updatedUser = currentUser.copyWith(
        coins: currentUser.coins - amount,
      );
      await updateUser(updatedUser);
    }
  }

  Future<void> updateGrade(int grade) async {
    final currentUser = state.value;
    if (currentUser == null) return;

    final updatedUser = currentUser.copyWith(grade: grade);
    await updateUser(updatedUser);
  }

  Future<void> setCurrentPet(String petId) async {
    final currentUser = state.value;
    if (currentUser == null) return;

    final updatedUser = currentUser.copyWith(currentPetId: petId);
    await updateUser(updatedUser);
  }

  Future<void> recordAnswer(bool isCorrect, int coins, int exp) async {
    final currentUser = state.value;
    if (currentUser == null) return;

    int newStreak = isCorrect ? currentUser.currentStreak + 1 : 0;
    int newMaxStreak = newStreak > currentUser.maxStreak ? newStreak : currentUser.maxStreak;

    final updatedUser = currentUser.copyWith(
      totalQuestions: currentUser.totalQuestions + 1,
      correctQuestions: isCorrect
          ? currentUser.correctQuestions + 1
          : currentUser.correctQuestions,
      currentStreak: newStreak,
      maxStreak: newMaxStreak,
      coins: currentUser.coins + coins,
    );
    await updateUser(updatedUser);
  }
}

class SettingsNotifier extends StateNotifier<UserSettings> {
  static const String _settingsKey = 'user_settings';

  SettingsNotifier() : super(UserSettings()) {
    loadSettings();
  }

  void loadSettings() {
    final box = StorageService.settingsBox;
    if (box.isNotEmpty) {
      final settings = box.get(_settingsKey);
      if (settings != null) {
        state = settings;
      }
    }
  }

  Future<void> updateSettings(UserSettings newSettings) async {
    final box = StorageService.settingsBox;
    await box.put(_settingsKey, newSettings);
    state = newSettings;
  }

  Future<void> setDailyQuestionLimit(int limit) async {
    await updateSettings(state.copyWith(dailyQuestionLimit: limit));
  }

  Future<void> setDailyTimeLimit(int minutes) async {
    await updateSettings(state.copyWith(dailyTimeLimit: minutes));
  }

  Future<void> setDifficultyMode(DifficultyMode mode) async {
    await updateSettings(state.copyWith(difficultyMode: mode));
  }

  Future<void> setParentPin(String pin) async {
    await updateSettings(state.copyWith(parentPin: pin));
  }

  bool checkPin(String input) {
    return input == (state.parentPin ?? '1234');
  }
}

final userProvider =
    StateNotifierProvider<UserNotifier, AsyncValue<UserProfile?>>((ref) {
  return UserNotifier();
});

final settingsProvider =
    StateNotifierProvider<SettingsNotifier, UserSettings>((ref) {
  return SettingsNotifier();
});

final hasUserProvider = Provider<bool>((ref) {
  final userAsync = ref.watch(userProvider);
  return userAsync.when(
    data: (user) => user != null,
    loading: () => false,
    error: (_, __) => false,
  );
});
