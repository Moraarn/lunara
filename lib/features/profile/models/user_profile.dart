import 'package:hive/hive.dart';

part 'user_profile.g.dart';

@HiveType(typeId: 0)
class UserProfile extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String name;

  @HiveField(2)
  int age;

  @HiveField(3)
  DateTime? lastPeriodDate;

  @HiveField(4)
  int averageCycleLength;

  @HiveField(5)
  int averagePeriodLength;

  @HiveField(6)
  List<String> symptoms;

  @HiveField(7)
  List<String> medications;

  @HiveField(8)
  List<String> conditions;

  @HiveField(9)
  String reproductiveGoal;

  @HiveField(10)
  bool hasPCOS;

  @HiveField(11)
  bool hasEndometriosis;

  @HiveField(12)
  bool hasOvarianCysts;

  @HiveField(13)
  DateTime createdAt;

  @HiveField(14)
  DateTime updatedAt;

  UserProfile({
    required this.id,
    required this.name,
    required this.age,
    this.lastPeriodDate,
    this.averageCycleLength = 28,
    this.averagePeriodLength = 5,
    this.symptoms = const [],
    this.medications = const [],
    this.conditions = const [],
    this.reproductiveGoal = 'tracking',
    this.hasPCOS = false,
    this.hasEndometriosis = false,
    this.hasOvarianCysts = false,
    required this.createdAt,
    required this.updatedAt,
  });

  UserProfile copyWith({
    String? id,
    String? name,
    int? age,
    DateTime? lastPeriodDate,
    int? averageCycleLength,
    int? averagePeriodLength,
    List<String>? symptoms,
    List<String>? medications,
    List<String>? conditions,
    String? reproductiveGoal,
    bool? hasPCOS,
    bool? hasEndometriosis,
    bool? hasOvarianCysts,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserProfile(
      id: id ?? this.id,
      name: name ?? this.name,
      age: age ?? this.age,
      lastPeriodDate: lastPeriodDate ?? this.lastPeriodDate,
      averageCycleLength: averageCycleLength ?? this.averageCycleLength,
      averagePeriodLength: averagePeriodLength ?? this.averagePeriodLength,
      symptoms: symptoms ?? this.symptoms,
      medications: medications ?? this.medications,
      conditions: conditions ?? this.conditions,
      reproductiveGoal: reproductiveGoal ?? this.reproductiveGoal,
      hasPCOS: hasPCOS ?? this.hasPCOS,
      hasEndometriosis: hasEndometriosis ?? this.hasEndometriosis,
      hasOvarianCysts: hasOvarianCysts ?? this.hasOvarianCysts,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
