// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_settings.dart';

class UserSettingsAdapter extends TypeAdapter<UserSettings> {
  @override
  final int typeId = 12;

  @override
  UserSettings read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return UserSettings(
      soundEnabled: fields[0] as bool,
      musicEnabled: fields[1] as bool,
      soundVolume: fields[2] as double,
      musicVolume: fields[3] as double,
      language: fields[4] as String,
      notificationsEnabled: fields[5] as bool,
      dailyQuestionLimit: fields[6] as int,
      dailyTimeLimit: fields[7] as int,
      parentModeEnabled: fields[8] as bool,
      parentPin: fields[9] as String?,
      difficultyMode: fields[10] as DifficultyMode,
      enabledQuestionTypes: (fields[11] as List).cast<String>(),
    );
  }

  @override
  void write(BinaryWriter writer, UserSettings obj) {
    writer
      ..writeByte(12)
      ..writeByte(0)
      ..write(obj.soundEnabled)
      ..writeByte(1)
      ..write(obj.musicEnabled)
      ..writeByte(2)
      ..write(obj.soundVolume)
      ..writeByte(3)
      ..write(obj.musicVolume)
      ..writeByte(4)
      ..write(obj.language)
      ..writeByte(5)
      ..write(obj.notificationsEnabled)
      ..writeByte(6)
      ..write(obj.dailyQuestionLimit)
      ..writeByte(7)
      ..write(obj.dailyTimeLimit)
      ..writeByte(8)
      ..write(obj.parentModeEnabled)
      ..writeByte(9)
      ..write(obj.parentPin)
      ..writeByte(10)
      ..write(obj.difficultyMode)
      ..writeByte(11)
      ..write(obj.enabledQuestionTypes);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserSettingsAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class DifficultyModeAdapter extends TypeAdapter<DifficultyMode> {
  @override
  final int typeId = 13;

  @override
  DifficultyMode read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return DifficultyMode.adaptive;
      case 1:
        return DifficultyMode.easy;
      case 2:
        return DifficultyMode.medium;
      case 3:
        return DifficultyMode.hard;
      case 4:
        return DifficultyMode.custom;
      default:
        return DifficultyMode.adaptive;
    }
  }

  @override
  void write(BinaryWriter writer, DifficultyMode obj) {
    switch (obj) {
      case DifficultyMode.adaptive:
        writer.writeByte(0);
        break;
      case DifficultyMode.easy:
        writer.writeByte(1);
        break;
      case DifficultyMode.medium:
        writer.writeByte(2);
        break;
      case DifficultyMode.hard:
        writer.writeByte(3);
        break;
      case DifficultyMode.custom:
        writer.writeByte(4);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DifficultyModeAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
