import 'package:hive/hive.dart';

part 'symptom_log.g.dart';

@HiveType(typeId: 2)
class SymptomLog extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  DateTime date;

  @HiveField(2)
  List<String> cramps;

  @HiveField(3)
  String discharge;

  @HiveField(4)
  String mood;

  @HiveField(5)
  int sleepHours;

  @HiveField(6)
  int sleepQuality;

  @HiveField(7)
  String acne;

  @HiveField(8)
  String hairGrowth;

  @HiveField(9)
  String sexualHealth;

  @HiveField(10)
  String energy;

  @HiveField(11)
  String appetite;

  @HiveField(12)
  String weight;

  @HiveField(13)
  String notes;

  @HiveField(14)
  DateTime createdAt;

  @HiveField(15)
  DateTime updatedAt;

  SymptomLog({
    required this.id,
    required this.date,
    this.cramps = const [],
    this.discharge = 'none',
    this.mood = 'neutral',
    this.sleepHours = 8,
    this.sleepQuality = 5,
    this.acne = 'none',
    this.hairGrowth = 'normal',
    this.sexualHealth = 'normal',
    this.energy = 'normal',
    this.appetite = 'normal',
    this.weight = 'stable',
    this.notes = '',
    required this.createdAt,
    required this.updatedAt,
  });

  SymptomLog copyWith({
    String? id,
    DateTime? date,
    List<String>? cramps,
    String? discharge,
    String? mood,
    int? sleepHours,
    int? sleepQuality,
    String? acne,
    String? hairGrowth,
    String? sexualHealth,
    String? energy,
    String? appetite,
    String? weight,
    String? notes,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return SymptomLog(
      id: id ?? this.id,
      date: date ?? this.date,
      cramps: cramps ?? this.cramps,
      discharge: discharge ?? this.discharge,
      mood: mood ?? this.mood,
      sleepHours: sleepHours ?? this.sleepHours,
      sleepQuality: sleepQuality ?? this.sleepQuality,
      acne: acne ?? this.acne,
      hairGrowth: hairGrowth ?? this.hairGrowth,
      sexualHealth: sexualHealth ?? this.sexualHealth,
      energy: energy ?? this.energy,
      appetite: appetite ?? this.appetite,
      weight: weight ?? this.weight,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
