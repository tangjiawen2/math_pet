import 'package:hive/hive.dart';

part 'user_profile.g.dart';

@HiveType(typeId: 10)
class UserProfile extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  String nickname;

  @HiveField(2)
  int grade;

  @HiveField(3)
  final DateTime createdAt;

  @HiveField(4)
  int totalQuestions;

  @HiveField(5)
  int correctQuestions;

  @HiveField(6)
  int currentStreak;

  @HiveField(7)
  int maxStreak;

  @HiveField(8)
  int totalPlayTime;

  @HiveField(9)
  int coins;

  @HiveField(10)
  int gems;

  @HiveField(11)
  String? currentPetId;

  UserProfile({
    required this.id,
    required this.nickname,
    this.grade = 1,
    required this.createdAt,
    this.totalQuestions = 0,
    this.correctQuestions = 0,
    this.currentStreak = 0,
    this.maxStreak = 0,
    this.totalPlayTime = 0,
    this.coins = 100,
    this.gems = 0,
    this.currentPetId,
  });

  double get accuracy =>
      totalQuestions > 0 ? correctQuestions / totalQuestions : 0;

  UserProfile copyWith({
    String? id,
    String? nickname,
    int? grade,
    DateTime? createdAt,
    int? totalQuestions,
    int? correctQuestions,
    int? currentStreak,
    int? maxStreak,
    int? totalPlayTime,
    int? coins,
    int? gems,
    String? currentPetId,
  }) {
    return UserProfile(
      id: id ?? this.id,
      nickname: nickname ?? this.nickname,
      grade: grade ?? this.grade,
      createdAt: createdAt ?? this.createdAt,
      totalQuestions: totalQuestions ?? this.totalQuestions,
      correctQuestions: correctQuestions ?? this.correctQuestions,
      currentStreak: currentStreak ?? this.currentStreak,
      maxStreak: maxStreak ?? this.maxStreak,
      totalPlayTime: totalPlayTime ?? this.totalPlayTime,
      coins: coins ?? this.coins,
      gems: gems ?? this.gems,
      currentPetId: currentPetId ?? this.currentPetId,
    );
  }
}
