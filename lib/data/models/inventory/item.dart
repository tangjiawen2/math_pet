import 'package:hive/hive.dart';

part 'item.g.dart';

@HiveType(typeId: 30)
class Item extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String description;

  @HiveField(3)
  final ItemType type;

  @HiveField(4)
  final String iconPath;

  @HiveField(5)
  final int rarity;

  @HiveField(6)
  final Map<String, dynamic> effects;

  @HiveField(7)
  final int buyPrice;

  @HiveField(8)
  final int sellPrice;

  Item({
    required this.id,
    required this.name,
    required this.description,
    required this.type,
    required this.iconPath,
    this.rarity = 1,
    this.effects = const {},
    this.buyPrice = 10,
    this.sellPrice = 5,
  });
}

@HiveType(typeId: 31)
enum ItemType {
  @HiveField(0)
  food,
  @HiveField(1)
  toy,
  @HiveField(2)
  cleaning,
  @HiveField(3)
  medicine,
  @HiveField(4)
  accessory,
  @HiveField(5)
  evolution,
  @HiveField(6)
  special,
}

@HiveType(typeId: 32)
class InventoryItem extends HiveObject {
  @HiveField(0)
  final String itemId;

  @HiveField(1)
  int quantity;

  @HiveField(2)
  final DateTime obtainedAt;

  InventoryItem({
    required this.itemId,
    this.quantity = 1,
    DateTime? obtainedAt,
  }) : obtainedAt = obtainedAt ?? DateTime.now();
}

class ItemData {
  static final List<Item> allItems = [
    Item(
      id: 'food_apple',
      name: '苹果',
      description: '美味的水果，恢复20点饥饿度',
      type: ItemType.food,
      iconPath: '🍎',
      rarity: 1,
      effects: {'hunger': 20},
      buyPrice: 10,
      sellPrice: 5,
    ),
    Item(
      id: 'food_fish',
      name: '小鱼干',
      description: '宠物最爱的小鱼干，恢复40点饥饿度',
      type: ItemType.food,
      iconPath: '🐟',
      rarity: 2,
      effects: {'hunger': 40, 'happiness': 5},
      buyPrice: 25,
      sellPrice: 12,
    ),
    Item(
      id: 'food_cake',
      name: '蛋糕',
      description: '甜甜的蛋糕，恢复50点饥饿度和10点心情',
      type: ItemType.food,
      iconPath: '🍰',
      rarity: 3,
      effects: {'hunger': 50, 'happiness': 10},
      buyPrice: 50,
      sellPrice: 25,
    ),
    Item(
      id: 'toy_ball',
      name: '小球',
      description: '可爱的小球，增加15点心情值',
      type: ItemType.toy,
      iconPath: '⚽',
      rarity: 1,
      effects: {'happiness': 15},
      buyPrice: 15,
      sellPrice: 7,
    ),
    Item(
      id: 'toy_feather',
      name: '羽毛',
      description: '有趣的羽毛玩具，增加30点心情值',
      type: ItemType.toy,
      iconPath: '🪶',
      rarity: 2,
      effects: {'happiness': 30},
      buyPrice: 30,
      sellPrice: 15,
    ),
    Item(
      id: 'cleaning_soap',
      name: '肥皂',
      description: '清洁用品，恢复30点清洁度',
      type: ItemType.cleaning,
      iconPath: '🧼',
      rarity: 1,
      effects: {'cleanliness': 30},
      buyPrice: 12,
      sellPrice: 6,
    ),
    Item(
      id: 'cleaning_shampoo',
      name: '宠物洗发水',
      description: '高级清洁用品，恢复50点清洁度',
      type: ItemType.cleaning,
      iconPath: '🧴',
      rarity: 2,
      effects: {'cleanliness': 50, 'happiness': 5},
      buyPrice: 35,
      sellPrice: 17,
    ),
    Item(
      id: 'medicine_pill',
      name: '营养药丸',
      description: '恢复宠物30点健康值',
      type: ItemType.medicine,
      iconPath: '💊',
      rarity: 2,
      effects: {'health': 30},
      buyPrice: 40,
      sellPrice: 20,
    ),
  ];

  static Item? getById(String id) {
    try {
      return allItems.firstWhere((item) => item.id == id);
    } catch (e) {
      return null;
    }
  }
}
