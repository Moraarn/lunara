import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lunara/features/profile/models/user_profile.dart';
import 'package:lunara/features/profile/providers/user_profile_provider.dart';
import 'package:lunara/core/widgets/custom_text_field.dart';
import 'package:lunara/core/widgets/custom_dropdown.dart';
import 'package:lunara/core/widgets/custom_checkbox_list.dart';

class ProfileSetupScreen extends ConsumerStatefulWidget {
  const ProfileSetupScreen({super.key});

  @override
  ConsumerState<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends ConsumerState<ProfileSetupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _ageController = TextEditingController();
  
  DateTime? _lastPeriodDate;
  int _averageCycleLength = 28;
  int _averagePeriodLength = 5;
  String _reproductiveGoal = 'tracking';
  List<String> _selectedSymptoms = [];
  List<String> _selectedConditions = [];
  List<String> _selectedMedications = [];

  final List<String> _reproductiveGoals = [
    'tracking',
    'trying_to_conceive',
    'preventing_pregnancy',
    'managing_conditions',
    'general_health',
  ];

  final List<String> _commonSymptoms = [
    'irregular_periods',
    'heavy_bleeding',
    'painful_cramps',
    'mood_swings',
    'fatigue',
    'acne',
    'hair_growth',
    'weight_gain',
    'insulin_resistance',
    'sleep_issues',
  ];

  final List<String> _commonConditions = [
    'pcos',
    'endometriosis',
    'ovarian_cysts',
    'fibroids',
    'thyroid_issues',
    'diabetes',
    'insulin_resistance',
  ];

  final List<String> _commonMedications = [
    'birth_control',
    'metformin',
    'spironolactone',
    'thyroid_medication',
    'pain_medication',
    'vitamin_d',
    'iron_supplements',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile Setup'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Let\'s get to know you better',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 8),
              Text(
                'This information helps us provide personalized insights and recommendations.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                ),
              ),
              const SizedBox(height: 32),
              
              // Basic Information
              _buildSectionTitle('Basic Information'),
              const SizedBox(height: 16),
              
              CustomTextField(
                controller: _nameController,
                label: 'Full Name',
                hint: 'Enter your full name',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              
              CustomTextField(
                controller: _ageController,
                label: 'Age',
                hint: 'Enter your age',
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your age';
                  }
                  final age = int.tryParse(value);
                  if (age == null || age < 13 || age > 65) {
                    return 'Please enter a valid age (13-65)';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 32),
              
              // Menstrual History
              _buildSectionTitle('Menstrual History'),
              const SizedBox(height: 16),
              
              _buildDatePicker(
                'Last Period Date',
                _lastPeriodDate,
                (date) => setState(() => _lastPeriodDate = date),
              ),
              const SizedBox(height: 16),
              
              _buildSlider(
                'Average Cycle Length',
                _averageCycleLength,
                21,
                35,
                (value) => setState(() => _averageCycleLength = value),
              ),
              const SizedBox(height: 16),
              
              _buildSlider(
                'Average Period Length',
                _averagePeriodLength,
                2,
                10,
                (value) => setState(() => _averagePeriodLength = value),
              ),
              const SizedBox(height: 32),
              
              // Reproductive Goals
              _buildSectionTitle('Reproductive Goals'),
              const SizedBox(height: 16),
              
              CustomDropdown<String>(
                value: _reproductiveGoal,
                items: _reproductiveGoals.map((goal) {
                  return DropdownMenuItem(
                    value: goal,
                    child: Text(_getReproductiveGoalLabel(goal)),
                  );
                }).toList(),
                onChanged: (value) => setState(() => _reproductiveGoal = value!),
                label: 'What are your reproductive goals?',
              ),
              const SizedBox(height: 32),
              
              // Health Conditions
              _buildSectionTitle('Health Conditions'),
              const SizedBox(height: 16),
              
              CustomCheckboxList(
                title: 'Do you have any of these conditions?',
                items: _commonConditions,
                selectedItems: _selectedConditions,
                onChanged: (items) => setState(() => _selectedConditions = items),
                getLabel: _getConditionLabel,
              ),
              const SizedBox(height: 24),
              
              // Current Symptoms
              CustomCheckboxList(
                title: 'Are you experiencing any of these symptoms?',
                items: _commonSymptoms,
                selectedItems: _selectedSymptoms,
                onChanged: (items) => setState(() => _selectedSymptoms = items),
                getLabel: _getSymptomLabel,
              ),
              const SizedBox(height: 24),
              
              // Medications
              CustomCheckboxList(
                title: 'Are you currently taking any of these medications?',
                items: _commonMedications,
                selectedItems: _selectedMedications,
                onChanged: (items) => setState(() => _selectedMedications = items),
                getLabel: _getMedicationLabel,
              ),
              const SizedBox(height: 48),
              
              // Save Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _saveProfile,
                  child: const Text('Complete Setup'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleLarge?.copyWith(
        fontWeight: FontWeight.w600,
      ),
    );
  }

  Widget _buildDatePicker(String label, DateTime? value, Function(DateTime?) onChanged) {
    return InkWell(
      onTap: () async {
        final date = await showDatePicker(
          context: context,
          initialDate: value ?? DateTime.now(),
          firstDate: DateTime.now().subtract(const Duration(days: 365)),
          lastDate: DateTime.now(),
        );
        if (date != null) {
          onChanged(date);
        }
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: Theme.of(context).colorScheme.outline.withOpacity(0.3),
          ),
        ),
        child: Row(
          children: [
            Icon(
              Icons.calendar_today,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    value != null
                        ? '${value.day}/${value.month}/${value.year}'
                        : 'Select date',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_drop_down,
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSlider(String label, int value, int min, int max, Function(int) onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$label: $value days',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 8),
        Slider(
          value: value.toDouble(),
          min: min.toDouble(),
          max: max.toDouble(),
          divisions: max - min,
          onChanged: (value) => onChanged(value.round()),
        ),
      ],
    );
  }

  String _getReproductiveGoalLabel(String goal) {
    switch (goal) {
      case 'tracking':
        return 'Just tracking my health';
      case 'trying_to_conceive':
        return 'Trying to conceive';
      case 'preventing_pregnancy':
        return 'Preventing pregnancy';
      case 'managing_conditions':
        return 'Managing health conditions';
      case 'general_health':
        return 'General health monitoring';
      default:
        return goal;
    }
  }

  String _getConditionLabel(String condition) {
    switch (condition) {
      case 'pcos':
        return 'PCOS (Polycystic Ovary Syndrome)';
      case 'endometriosis':
        return 'Endometriosis';
      case 'ovarian_cysts':
        return 'Ovarian Cysts';
      case 'fibroids':
        return 'Uterine Fibroids';
      case 'thyroid_issues':
        return 'Thyroid Issues';
      case 'diabetes':
        return 'Diabetes';
      case 'insulin_resistance':
        return 'Insulin Resistance';
      default:
        return condition;
    }
  }

  String _getSymptomLabel(String symptom) {
    switch (symptom) {
      case 'irregular_periods':
        return 'Irregular Periods';
      case 'heavy_bleeding':
        return 'Heavy Bleeding';
      case 'painful_cramps':
        return 'Painful Cramps';
      case 'mood_swings':
        return 'Mood Swings';
      case 'fatigue':
        return 'Fatigue';
      case 'acne':
        return 'Acne';
      case 'hair_growth':
        return 'Excessive Hair Growth';
      case 'weight_gain':
        return 'Weight Gain';
      case 'insulin_resistance':
        return 'Insulin Resistance';
      case 'sleep_issues':
        return 'Sleep Issues';
      default:
        return symptom;
    }
  }

  String _getMedicationLabel(String medication) {
    switch (medication) {
      case 'birth_control':
        return 'Birth Control';
      case 'metformin':
        return 'Metformin';
      case 'spironolactone':
        return 'Spironolactone';
      case 'thyroid_medication':
        return 'Thyroid Medication';
      case 'pain_medication':
        return 'Pain Medication';
      case 'vitamin_d':
        return 'Vitamin D';
      case 'iron_supplements':
        return 'Iron Supplements';
      default:
        return medication;
    }
  }

  void _saveProfile() {
    if (_formKey.currentState!.validate()) {
      final profile = UserProfile(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: _nameController.text,
        age: int.parse(_ageController.text),
        lastPeriodDate: _lastPeriodDate,
        averageCycleLength: _averageCycleLength,
        averagePeriodLength: _averagePeriodLength,
        symptoms: _selectedSymptoms,
        medications: _selectedMedications,
        conditions: _selectedConditions,
        reproductiveGoal: _reproductiveGoal,
        hasPCOS: _selectedConditions.contains('pcos'),
        hasEndometriosis: _selectedConditions.contains('endometriosis'),
        hasOvarianCysts: _selectedConditions.contains('ovarian_cysts'),
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      ref.read(userProfileProvider.notifier).saveProfile(profile);
      context.go('/home');
    }
  }
}
