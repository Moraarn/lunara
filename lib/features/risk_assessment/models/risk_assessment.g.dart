// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'risk_assessment.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class RiskAssessmentAdapter extends TypeAdapter<RiskAssessment> {
  @override
  final int typeId = 3;

  @override
  RiskAssessment read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return RiskAssessment(
      id: fields[0] as String,
      date: fields[1] as DateTime,
      pcosRisk: fields[2] as double,
      endometriosisRisk: fields[3] as double,
      ovarianCystRisk: fields[4] as double,
      riskFactors: (fields[5] as List).cast<String>(),
      recommendations: (fields[6] as List).cast<String>(),
      overallRisk: fields[7] as String,
      summary: fields[8] as String,
      createdAt: fields[9] as DateTime,
      updatedAt: fields[10] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, RiskAssessment obj) {
    writer
      ..writeByte(11)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.date)
      ..writeByte(2)
      ..write(obj.pcosRisk)
      ..writeByte(3)
      ..write(obj.endometriosisRisk)
      ..writeByte(4)
      ..write(obj.ovarianCystRisk)
      ..writeByte(5)
      ..write(obj.riskFactors)
      ..writeByte(6)
      ..write(obj.recommendations)
      ..writeByte(7)
      ..write(obj.overallRisk)
      ..writeByte(8)
      ..write(obj.summary)
      ..writeByte(9)
      ..write(obj.createdAt)
      ..writeByte(10)
      ..write(obj.updatedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RiskAssessmentAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
