import 'package:hive/hive.dart';

part 'user_settings.g.dart';

@HiveType(typeId: 12)
class UserSettings extends HiveObject {
  @HiveField(0)
  bool soundEnabled;

  @HiveField(1)
  bool musicEnabled;

  @HiveField(2)
  double soundVolume;

  @HiveField(3)
  double musicVolume;

  @HiveField(4)
  String language;

  @HiveField(5)
  bool notificationsEnabled;

  @HiveField(6)
  int dailyQuestionLimit;

  @HiveField(7)
  int dailyTimeLimit;

  @HiveField(8)
  bool parentModeEnabled;

  @HiveField(9)
  String? parentPin;

  @HiveField(10)
  DifficultyMode difficultyMode;

  @HiveField(11)
  List<String> enabledQuestionTypes;

  UserSettings({
    this.soundEnabled = true,
    this.musicEnabled = true,
    this.soundVolume = 1.0,
    this.musicVolume = 0.7,
    this.language = 'zh',
    this.notificationsEnabled = true,
    this.dailyQuestionLimit = 0,
    this.dailyTimeLimit = 0,
    this.parentModeEnabled = false,
    this.parentPin,
    this.difficultyMode = DifficultyMode.adaptive,
    List<String>? enabledQuestionTypes,
  }) : enabledQuestionTypes =
            enabledQuestionTypes ?? ['addition', 'subtraction'];

  UserSettings copyWith({
    bool? soundEnabled,
    bool? musicEnabled,
    double? soundVolume,
    double? musicVolume,
    String? language,
    bool? notificationsEnabled,
    int? dailyQuestionLimit,
    int? dailyTimeLimit,
    bool? parentModeEnabled,
    String? parentPin,
    DifficultyMode? difficultyMode,
    List<String>? enabledQuestionTypes,
  }) {
    return UserSettings(
      soundEnabled: soundEnabled ?? this.soundEnabled,
      musicEnabled: musicEnabled ?? this.musicEnabled,
      soundVolume: soundVolume ?? this.soundVolume,
      musicVolume: musicVolume ?? this.musicVolume,
      language: language ?? this.language,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      dailyQuestionLimit: dailyQuestionLimit ?? this.dailyQuestionLimit,
      dailyTimeLimit: dailyTimeLimit ?? this.dailyTimeLimit,
      parentModeEnabled: parentModeEnabled ?? this.parentModeEnabled,
      parentPin: parentPin ?? this.parentPin,
      difficultyMode: difficultyMode ?? this.difficultyMode,
      enabledQuestionTypes: enabledQuestionTypes ?? this.enabledQuestionTypes,
    );
  }
}

@HiveType(typeId: 13)
enum DifficultyMode {
  @HiveField(0)
  adaptive,
  @HiveField(1)
  easy,
  @HiveField(2)
  medium,
  @HiveField(3)
  hard,
  @HiveField(4)
  custom,
}
