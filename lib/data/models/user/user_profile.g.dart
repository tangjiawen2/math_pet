// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_profile.dart';

class UserProfileAdapter extends TypeAdapter<UserProfile> {
  @override
  final int typeId = 10;

  @override
  UserProfile read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return UserProfile(
      id: fields[0] as String,
      nickname: fields[1] as String,
      grade: fields[2] as int,
      createdAt: fields[3] as DateTime,
      totalQuestions: fields[4] as int,
      correctQuestions: fields[5] as int,
      currentStreak: fields[6] as int,
      maxStreak: fields[7] as int,
      totalPlayTime: fields[8] as int,
      coins: fields[9] as int,
      gems: fields[10] as int,
      currentPetId: fields[11] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, UserProfile obj) {
    writer
      ..writeByte(12)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.nickname)
      ..writeByte(2)
      ..write(obj.grade)
      ..writeByte(3)
      ..write(obj.createdAt)
      ..writeByte(4)
      ..write(obj.totalQuestions)
      ..writeByte(5)
      ..write(obj.correctQuestions)
      ..writeByte(6)
      ..write(obj.currentStreak)
      ..writeByte(7)
      ..write(obj.maxStreak)
      ..writeByte(8)
      ..write(obj.totalPlayTime)
      ..writeByte(9)
      ..write(obj.coins)
      ..writeByte(10)
      ..write(obj.gems)
      ..writeByte(11)
      ..write(obj.currentPetId);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserProfileAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
