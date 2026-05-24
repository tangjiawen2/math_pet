// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'question.dart';

class QuestionRecordAdapter extends TypeAdapter<QuestionRecord> {
  @override
  final int typeId = 20;

  @override
  QuestionRecord read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return QuestionRecord(
      id: fields[0] as String,
      questionId: fields[1] as String,
      expression: fields[2] as String,
      correctAnswer: fields[3] as int,
      userAnswer: fields[4] as int,
      isCorrect: fields[5] as bool,
      timeSpent: fields[6] as int,
      difficultyLevel: fields[7] as int,
      answeredAt: fields[8] as DateTime,
      rewardCoins: fields[9] as int,
      rewardExp: fields[10] as int,
    );
  }

  @override
  void write(BinaryWriter writer, QuestionRecord obj) {
    writer
      ..writeByte(11)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.questionId)
      ..writeByte(2)
      ..write(obj.expression)
      ..writeByte(3)
      ..write(obj.correctAnswer)
      ..writeByte(4)
      ..write(obj.userAnswer)
      ..writeByte(5)
      ..write(obj.isCorrect)
      ..writeByte(6)
      ..write(obj.timeSpent)
      ..writeByte(7)
      ..write(obj.difficultyLevel)
      ..writeByte(8)
      ..write(obj.answeredAt)
      ..writeByte(9)
      ..write(obj.rewardCoins)
      ..writeByte(10)
      ..write(obj.rewardExp);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is QuestionRecordAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
