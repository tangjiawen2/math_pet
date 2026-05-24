import 'package:hive/hive.dart';

part 'pet.g.dart';

@HiveType(typeId: 0)
class Pet extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  String name;

  @HiveField(2)
  final PetType type;

  @HiveField(3)
  int evolutionStage;

  @HiveField(4)
  int level;

  @HiveField(5)
  int experience;

  @HiveField(6)
  final DateTime createdAt;

  @HiveField(7)
  DateTime? lastFedAt;

  @HiveField(8)
  DateTime? lastCleanedAt;

  @HiveField(9)
  DateTime? lastPlayedAt;

  @HiveField(10)
  PetState state;

  @HiveField(11)
  bool isFavorite;

  @HiveField(12)
  List<String> unlockedSkins;

  @HiveField(13)
  String? currentSkin;

  Pet({
    required this.id,
    required this.name,
    required this.type,
    this.evolutionStage = 1,
    this.level = 1,
    this.experience = 0,
    required this.createdAt,
    this.lastFedAt,
    this.lastCleanedAt,
    this.lastPlayedAt,
    required this.state,
    this.isFavorite = false,
    List<String>? unlockedSkins,
    this.currentSkin,
  }) : unlockedSkins = unlockedSkins ?? [];

  int get experienceToNextLevel => level * 100;

  double get experienceProgress => experience / experienceToNextLevel;

  bool get canEvolve => evolutionStage < 5 && level >= evolutionStage * 10;

  String get evolutionName {
    final names = {
      PetType.cat: ['小猫咪', '可爱猫', '优雅猫', '贵族猫', '神秘猫'],
      PetType.dog: ['小奶狗', '活泼狗', '忠诚狗', '帅气狗', '守护犬'],
      PetType.rabbit: ['小兔兔', '蹦跳兔', '可爱兔', '幸运兔', '玉兔'],
      PetType.hamster: ['小仓鼠', '胖仓鼠', '活力鼠', '精灵鼠', '金仓鼠'],
      PetType.penguin: ['小企鹅', '滑稽企鹅', '绅士企鹅', '帝王企鹅', '冰雪王'],
      PetType.dragon: ['小龙蛋', '小火龙', '飞天龙', '神龙', '龙王'],
    };
    return names[type]?[evolutionStage - 1] ?? '宠物';
  }

  Pet copyWith({
    String? id,
    String? name,
    PetType? type,
    int? evolutionStage,
    int? level,
    int? experience,
    DateTime? createdAt,
    DateTime? lastFedAt,
    DateTime? lastCleanedAt,
    DateTime? lastPlayedAt,
    PetState? state,
    bool? isFavorite,
    List<String>? unlockedSkins,
    String? currentSkin,
  }) {
    return Pet(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      evolutionStage: evolutionStage ?? this.evolutionStage,
      level: level ?? this.level,
      experience: experience ?? this.experience,
      createdAt: createdAt ?? this.createdAt,
      lastFedAt: lastFedAt ?? this.lastFedAt,
      lastCleanedAt: lastCleanedAt ?? this.lastCleanedAt,
      lastPlayedAt: lastPlayedAt ?? this.lastPlayedAt,
      state: state ?? this.state,
      isFavorite: isFavorite ?? this.isFavorite,
      unlockedSkins: unlockedSkins ?? this.unlockedSkins,
      currentSkin: currentSkin ?? this.currentSkin,
    );
  }
}

@HiveType(typeId: 1)
enum PetType {
  @HiveField(0)
  cat,
  @HiveField(1)
  dog,
  @HiveField(2)
  rabbit,
  @HiveField(3)
  hamster,
  @HiveField(4)
  penguin,
  @HiveField(5)
  dragon,
}

@HiveType(typeId: 2)
class PetState extends HiveObject {
  @HiveField(0)
  double hunger;

  @HiveField(1)
  double cleanliness;

  @HiveField(2)
  double happiness;

  @HiveField(3)
  double health;

  PetState({
    this.hunger = 80,
    this.cleanliness = 80,
    this.happiness = 80,
    this.health = 100,
  });

  double get overallStatus => (hunger + cleanliness + happiness + health) / 4;

  PetState copyWith({
    double? hunger,
    double? cleanliness,
    double? happiness,
    double? health,
  }) {
    return PetState(
      hunger: hunger ?? this.hunger,
      cleanliness: cleanliness ?? this.cleanliness,
      happiness: happiness ?? this.happiness,
      health: health ?? this.health,
    );
  }
}
