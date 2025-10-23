// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'symptom_log.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SymptomLogAdapter extends TypeAdapter<SymptomLog> {
  @override
  final int typeId = 2;

  @override
  SymptomLog read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SymptomLog(
      id: fields[0] as String,
      date: fields[1] as DateTime,
      cramps: (fields[2] as List).cast<String>(),
      discharge: fields[3] as String,
      mood: fields[4] as String,
      sleepHours: fields[5] as int,
      sleepQuality: fields[6] as int,
      acne: fields[7] as String,
      hairGrowth: fields[8] as String,
      sexualHealth: fields[9] as String,
      energy: fields[10] as String,
      appetite: fields[11] as String,
      weight: fields[12] as String,
      notes: fields[13] as String,
      createdAt: fields[14] as DateTime,
      updatedAt: fields[15] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, SymptomLog obj) {
    writer
      ..writeByte(16)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.date)
      ..writeByte(2)
      ..write(obj.cramps)
      ..writeByte(3)
      ..write(obj.discharge)
      ..writeByte(4)
      ..write(obj.mood)
      ..writeByte(5)
      ..write(obj.sleepHours)
      ..writeByte(6)
      ..write(obj.sleepQuality)
      ..writeByte(7)
      ..write(obj.acne)
      ..writeByte(8)
      ..write(obj.hairGrowth)
      ..writeByte(9)
      ..write(obj.sexualHealth)
      ..writeByte(10)
      ..write(obj.energy)
      ..writeByte(11)
      ..write(obj.appetite)
      ..writeByte(12)
      ..write(obj.weight)
      ..writeByte(13)
      ..write(obj.notes)
      ..writeByte(14)
      ..write(obj.createdAt)
      ..writeByte(15)
      ..write(obj.updatedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SymptomLogAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
