// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item.dart';

class ItemAdapter extends TypeAdapter<Item> {
  @override
  final int typeId = 30;

  @override
  Item read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Item(
      id: fields[0] as String,
      name: fields[1] as String,
      description: fields[2] as String,
      type: fields[3] as ItemType,
      iconPath: fields[4] as String,
      rarity: fields[5] as int,
      effects: Map<String, dynamic>.from(fields[6] as Map),
      buyPrice: fields[7] as int,
      sellPrice: fields[8] as int,
    );
  }

  @override
  void write(BinaryWriter writer, Item obj) {
    writer
      ..writeByte(9)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.description)
      ..writeByte(3)
      ..write(obj.type)
      ..writeByte(4)
      ..write(obj.iconPath)
      ..writeByte(5)
      ..write(obj.rarity)
      ..writeByte(6)
      ..write(obj.effects)
      ..writeByte(7)
      ..write(obj.buyPrice)
      ..writeByte(8)
      ..write(obj.sellPrice);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ItemAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class ItemTypeAdapter extends TypeAdapter<ItemType> {
  @override
  final int typeId = 31;

  @override
  ItemType read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return ItemType.food;
      case 1:
        return ItemType.toy;
      case 2:
        return ItemType.cleaning;
      case 3:
        return ItemType.medicine;
      case 4:
        return ItemType.accessory;
      case 5:
        return ItemType.evolution;
      case 6:
        return ItemType.special;
      default:
        return ItemType.food;
    }
  }

  @override
  void write(BinaryWriter writer, ItemType obj) {
    switch (obj) {
      case ItemType.food:
        writer.writeByte(0);
        break;
      case ItemType.toy:
        writer.writeByte(1);
        break;
      case ItemType.cleaning:
        writer.writeByte(2);
        break;
      case ItemType.medicine:
        writer.writeByte(3);
        break;
      case ItemType.accessory:
        writer.writeByte(4);
        break;
      case ItemType.evolution:
        writer.writeByte(5);
        break;
      case ItemType.special:
        writer.writeByte(6);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ItemTypeAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class InventoryItemAdapter extends TypeAdapter<InventoryItem> {
  @override
  final int typeId = 32;

  @override
  InventoryItem read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return InventoryItem(
      itemId: fields[0] as String,
      quantity: fields[1] as int,
      obtainedAt: fields[2] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, InventoryItem obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.itemId)
      ..writeByte(1)
      ..write(obj.quantity)
      ..writeByte(2)
      ..write(obj.obtainedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is InventoryItemAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
