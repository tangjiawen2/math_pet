import 'package:hive_flutter/hive_flutter.dart';
import 'package:math_pet/data/models/pet/pet.dart';
import 'package:math_pet/data/models/user/user_profile.dart';
import 'package:math_pet/data/models/user/user_settings.dart';
import 'package:math_pet/data/models/question/question.dart';
import 'package:math_pet/data/models/inventory/item.dart';

class StorageService {
  static const String userBoxName = 'user_box';
  static const String petBoxName = 'pet_box';
  static const String inventoryBoxName = 'inventory_box';
  static const String recordBoxName = 'record_box';
  static const String settingsBoxName = 'settings_box';

  static Future<void> initialize() async {
    await Hive.initFlutter();

    // Register adapters
    Hive.registerAdapter(PetAdapter());
    Hive.registerAdapter(PetTypeAdapter());
    Hive.registerAdapter(PetStateAdapter());
    Hive.registerAdapter(UserProfileAdapter());
    Hive.registerAdapter(UserSettingsAdapter());
    Hive.registerAdapter(DifficultyModeAdapter());
    Hive.registerAdapter(QuestionRecordAdapter());
    Hive.registerAdapter(ItemAdapter());
    Hive.registerAdapter(ItemTypeAdapter());
    Hive.registerAdapter(InventoryItemAdapter());

    // Open boxes
    await Hive.openBox<UserProfile>(userBoxName);
    await Hive.openBox<Pet>(petBoxName);
    await Hive.openBox<InventoryItem>(inventoryBoxName);
    await Hive.openBox<QuestionRecord>(recordBoxName);
    await Hive.openBox<UserSettings>(settingsBoxName);
  }

  static Box<UserProfile> get userBox => Hive.box<UserProfile>(userBoxName);
  static Box<Pet> get petBox => Hive.box<Pet>(petBoxName);
  static Box<InventoryItem> get inventoryBox =>
      Hive.box<InventoryItem>(inventoryBoxName);
  static Box<QuestionRecord> get recordBox =>
      Hive.box<QuestionRecord>(recordBoxName);
  static Box<UserSettings> get settingsBox =>
      Hive.box<UserSettings>(settingsBoxName);
}
