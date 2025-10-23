// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_profile.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class UserProfileAdapter extends TypeAdapter<UserProfile> {
  @override
  final int typeId = 0;

  @override
  UserProfile read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return UserProfile(
      id: fields[0] as String,
      name: fields[1] as String,
      age: fields[2] as int,
      lastPeriodDate: fields[3] as DateTime?,
      averageCycleLength: fields[4] as int,
      averagePeriodLength: fields[5] as int,
      symptoms: (fields[6] as List).cast<String>(),
      medications: (fields[7] as List).cast<String>(),
      conditions: (fields[8] as List).cast<String>(),
      reproductiveGoal: fields[9] as String,
      hasPCOS: fields[10] as bool,
      hasEndometriosis: fields[11] as bool,
      hasOvarianCysts: fields[12] as bool,
      createdAt: fields[13] as DateTime,
      updatedAt: fields[14] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, UserProfile obj) {
    writer
      ..writeByte(15)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.age)
      ..writeByte(3)
      ..write(obj.lastPeriodDate)
      ..writeByte(4)
      ..write(obj.averageCycleLength)
      ..writeByte(5)
      ..write(obj.averagePeriodLength)
      ..writeByte(6)
      ..write(obj.symptoms)
      ..writeByte(7)
      ..write(obj.medications)
      ..writeByte(8)
      ..write(obj.conditions)
      ..writeByte(9)
      ..write(obj.reproductiveGoal)
      ..writeByte(10)
      ..write(obj.hasPCOS)
      ..writeByte(11)
      ..write(obj.hasEndometriosis)
      ..writeByte(12)
      ..write(obj.hasOvarianCysts)
      ..writeByte(13)
      ..write(obj.createdAt)
      ..writeByte(14)
      ..write(obj.updatedAt);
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
