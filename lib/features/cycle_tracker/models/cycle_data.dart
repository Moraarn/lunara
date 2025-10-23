import 'package:hive/hive.dart';

part 'cycle_data.g.dart';

@HiveType(typeId: 1)
class CycleData extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  DateTime startDate;

  @HiveField(2)
  DateTime? endDate;

  @HiveField(3)
  int cycleLength;

  @HiveField(4)
  int periodLength;

  @HiveField(5)
  String flowIntensity;

  @HiveField(6)
  List<String> symptoms;

  @HiveField(7)
  String notes;

  @HiveField(8)
  DateTime createdAt;

  @HiveField(9)
  DateTime updatedAt;

  CycleData({
    required this.id,
    required this.startDate,
    this.endDate,
    required this.cycleLength,
    required this.periodLength,
    this.flowIntensity = 'medium',
    this.symptoms = const [],
    this.notes = '',
    required this.createdAt,
    required this.updatedAt,
  });

  bool get isActive => endDate == null;

  CycleData copyWith({
    String? id,
    DateTime? startDate,
    DateTime? endDate,
    int? cycleLength,
    int? periodLength,
    String? flowIntensity,
    List<String>? symptoms,
    String? notes,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return CycleData(
      id: id ?? this.id,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      cycleLength: cycleLength ?? this.cycleLength,
      periodLength: periodLength ?? this.periodLength,
      flowIntensity: flowIntensity ?? this.flowIntensity,
      symptoms: symptoms ?? this.symptoms,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
