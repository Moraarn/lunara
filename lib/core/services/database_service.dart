import 'package:hive_flutter/hive_flutter.dart';
import 'package:lunara/features/cycle_tracker/models/cycle_data.dart';
import 'package:lunara/features/cycle_tracker/models/symptom_log.dart';
import 'package:lunara/features/profile/models/user_profile.dart';
import 'package:lunara/features/risk_assessment/models/risk_assessment.dart';

class DatabaseService {
  static late Box<UserProfile> _userProfileBox;
  static late Box<CycleData> _cycleDataBox;
  static late Box<SymptomLog> _symptomLogBox;
  static late Box<RiskAssessment> _riskAssessmentBox;

  static Future<void> initialize() async {
    await Hive.initFlutter();
    
    // Register adapters
    Hive.registerAdapter(UserProfileAdapter());
    Hive.registerAdapter(CycleDataAdapter());
    Hive.registerAdapter(SymptomLogAdapter());
    Hive.registerAdapter(RiskAssessmentAdapter());
    
    // Open boxes
    _userProfileBox = await Hive.openBox<UserProfile>('user_profile');
    _cycleDataBox = await Hive.openBox<CycleData>('cycle_data');
    _symptomLogBox = await Hive.openBox<SymptomLog>('symptom_log');
    _riskAssessmentBox = await Hive.openBox<RiskAssessment>('risk_assessment');
  }

  // User Profile methods
  static Future<void> saveUserProfile(UserProfile profile) async {
    await _userProfileBox.put('current_user', profile);
  }

  static UserProfile? getUserProfile() {
    return _userProfileBox.get('current_user');
  }

  // Cycle Data methods
  static Future<void> saveCycleData(CycleData cycleData) async {
    await _cycleDataBox.put(cycleData.id, cycleData);
  }

  static List<CycleData> getAllCycleData() {
    return _cycleDataBox.values.toList();
  }

  static CycleData? getCycleData(String id) {
    return _cycleDataBox.get(id);
  }

  // Symptom Log methods
  static Future<void> saveSymptomLog(SymptomLog symptomLog) async {
    await _symptomLogBox.put(symptomLog.id, symptomLog);
  }

  static List<SymptomLog> getAllSymptomLogs() {
    return _symptomLogBox.values.toList();
  }

  static List<SymptomLog> getSymptomLogsByDateRange(DateTime start, DateTime end) {
    return _symptomLogBox.values
        .where((log) => log.date.isAfter(start.subtract(const Duration(days: 1))) &&
                       log.date.isBefore(end.add(const Duration(days: 1))))
        .toList();
  }

  // Risk Assessment methods
  static Future<void> saveRiskAssessment(RiskAssessment assessment) async {
    await _riskAssessmentBox.put(assessment.id, assessment);
  }

  static List<RiskAssessment> getAllRiskAssessments() {
    return _riskAssessmentBox.values.toList();
  }

  static RiskAssessment? getLatestRiskAssessment() {
    final assessments = _riskAssessmentBox.values.toList();
    if (assessments.isEmpty) return null;
    
    assessments.sort((a, b) => b.date.compareTo(a.date));
    return assessments.first;
  }
}
