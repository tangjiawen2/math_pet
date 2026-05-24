// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pet.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class PetAdapter extends TypeAdapter<Pet> {
  @override
  final int typeId = 0;

  @override
  Pet read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Pet(
      id: fields[0] as String,
      name: fields[1] as String,
      type: fields[2] as PetType,
      evolutionStage: fields[3] as int,
      level: fields[4] as int,
      experience: fields[5] as int,
      createdAt: fields[6] as DateTime,
      lastFedAt: fields[7] as DateTime?,
      lastCleanedAt: fields[8] as DateTime?,
      lastPlayedAt: fields[9] as DateTime?,
      state: fields[10] as PetState,
      isFavorite: fields[11] as bool,
      unlockedSkins: (fields[12] as List).cast<String>(),
      currentSkin: fields[13] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, Pet obj) {
    writer
      ..writeByte(14)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.type)
      ..writeByte(3)
      ..write(obj.evolutionStage)
      ..writeByte(4)
      ..write(obj.level)
      ..writeByte(5)
      ..write(obj.experience)
      ..writeByte(6)
      ..write(obj.createdAt)
      ..writeByte(7)
      ..write(obj.lastFedAt)
      ..writeByte(8)
      ..write(obj.lastCleanedAt)
      ..writeByte(9)
      ..write(obj.lastPlayedAt)
      ..writeByte(10)
      ..write(obj.state)
      ..writeByte(11)
      ..write(obj.isFavorite)
      ..writeByte(12)
      ..write(obj.unlockedSkins)
      ..writeByte(13)
      ..write(obj.currentSkin);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PetAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class PetTypeAdapter extends TypeAdapter<PetType> {
  @override
  final int typeId = 1;

  @override
  PetType read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return PetType.cat;
      case 1:
        return PetType.dog;
      case 2:
        return PetType.rabbit;
      case 3:
        return PetType.hamster;
      case 4:
        return PetType.penguin;
      case 5:
        return PetType.dragon;
      default:
        return PetType.cat;
    }
  }

  @override
  void write(BinaryWriter writer, PetType obj) {
    switch (obj) {
      case PetType.cat:
        writer.writeByte(0);
        break;
      case PetType.dog:
        writer.writeByte(1);
        break;
      case PetType.rabbit:
        writer.writeByte(2);
        break;
      case PetType.hamster:
        writer.writeByte(3);
        break;
      case PetType.penguin:
        writer.writeByte(4);
        break;
      case PetType.dragon:
        writer.writeByte(5);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PetTypeAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class PetStateAdapter extends TypeAdapter<PetState> {
  @override
  final int typeId = 2;

  @override
  PetState read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return PetState(
      hunger: fields[0] as double,
      cleanliness: fields[1] as double,
      happiness: fields[2] as double,
      health: fields[3] as double,
    );
  }

  @override
  void write(BinaryWriter writer, PetState obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.hunger)
      ..writeByte(1)
      ..write(obj.cleanliness)
      ..writeByte(2)
      ..write(obj.happiness)
      ..writeByte(3)
      ..write(obj.health);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PetStateAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
