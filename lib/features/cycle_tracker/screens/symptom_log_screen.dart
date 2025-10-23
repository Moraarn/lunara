import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lunara/features/cycle_tracker/models/symptom_log.dart';
import 'package:lunara/features/cycle_tracker/providers/cycle_tracker_provider.dart';
import 'package:lunara/core/widgets/custom_text_field.dart';
import 'package:lunara/core/widgets/custom_dropdown.dart';

class SymptomLogScreen extends ConsumerStatefulWidget {
  const SymptomLogScreen({super.key});

  @override
  ConsumerState<SymptomLogScreen> createState() => _SymptomLogScreenState();
}

class _SymptomLogScreenState extends ConsumerState<SymptomLogScreen> {
  final _formKey = GlobalKey<FormState>();
  final _notesController = TextEditingController();
  
  DateTime _selectedDate = DateTime.now();
  List<String> _selectedCramps = [];
  String _discharge = 'none';
  String _mood = 'neutral';
  int _sleepHours = 8;
  int _sleepQuality = 5;
  String _acne = 'none';
  String _hairGrowth = 'normal';
  String _sexualHealth = 'normal';
  String _energy = 'normal';
  String _appetite = 'normal';
  String _weight = 'stable';

  final List<String> _crampOptions = [
    'mild',
    'moderate',
    'severe',
    'none',
  ];

  final List<String> _dischargeOptions = [
    'none',
    'light',
    'moderate',
    'heavy',
    'spotting',
  ];

  final List<String> _moodOptions = [
    'happy',
    'neutral',
    'sad',
    'anxious',
    'irritable',
    'depressed',
  ];

  final List<String> _acneOptions = [
    'none',
    'mild',
    'moderate',
    'severe',
  ];

  final List<String> _hairGrowthOptions = [
    'normal',
    'increased',
    'decreased',
  ];

  final List<String> _sexualHealthOptions = [
    'normal',
    'low_libido',
    'painful',
    'dryness',
  ];

  final List<String> _energyOptions = [
    'high',
    'normal',
    'low',
    'very_low',
  ];

  final List<String> _appetiteOptions = [
    'increased',
    'normal',
    'decreased',
    'cravings',
  ];

  final List<String> _weightOptions = [
    'gained',
    'stable',
    'lost',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Log Symptoms'),
        actions: [
          TextButton(
            onPressed: _saveSymptomLog,
            child: const Text('Save'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Date Selection
              _buildDateSelector(context),
              const SizedBox(height: 24),
              
              // Cramps
              _buildSectionTitle('Cramps'),
              _buildCrampSelector(),
              const SizedBox(height: 24),
              
              // Discharge
              _buildSectionTitle('Discharge'),
              CustomDropdown<String>(
                value: _discharge,
                items: _dischargeOptions.map((option) {
                  return DropdownMenuItem(
                    value: option,
                    child: Text(_getDischargeLabel(option)),
                  );
                }).toList(),
                onChanged: (value) => setState(() => _discharge = value!),
                label: 'Discharge level',
              ),
              const SizedBox(height: 24),
              
              // Mood
              _buildSectionTitle('Mood & Wellbeing'),
              Row(
                children: [
                  Expanded(
                    child: CustomDropdown<String>(
                      value: _mood,
                      items: _moodOptions.map((option) {
                        return DropdownMenuItem(
                          value: option,
                          child: Text(_getMoodLabel(option)),
                        );
                      }).toList(),
                      onChanged: (value) => setState(() => _mood = value!),
                      label: 'Mood',
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: CustomDropdown<String>(
                      value: _energy,
                      items: _energyOptions.map((option) {
                        return DropdownMenuItem(
                          value: option,
                          child: Text(_getEnergyLabel(option)),
                        );
                      }).toList(),
                      onChanged: (value) => setState(() => _energy = value!),
                      label: 'Energy level',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              
              // Sleep
              _buildSleepSection(),
              const SizedBox(height: 24),
              
              // Physical Symptoms
              _buildSectionTitle('Physical Symptoms'),
              Row(
                children: [
                  Expanded(
                    child: CustomDropdown<String>(
                      value: _acne,
                      items: _acneOptions.map((option) {
                        return DropdownMenuItem(
                          value: option,
                          child: Text(_getAcneLabel(option)),
                        );
                      }).toList(),
                      onChanged: (value) => setState(() => _acne = value!),
                      label: 'Acne',
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: CustomDropdown<String>(
                      value: _hairGrowth,
                      items: _hairGrowthOptions.map((option) {
                        return DropdownMenuItem(
                          value: option,
                          child: Text(_getHairGrowthLabel(option)),
                        );
                      }).toList(),
                      onChanged: (value) => setState(() => _hairGrowth = value!),
                      label: 'Hair growth',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              
              // Sexual Health
              CustomDropdown<String>(
                value: _sexualHealth,
                items: _sexualHealthOptions.map((option) {
                  return DropdownMenuItem(
                    value: option,
                    child: Text(_getSexualHealthLabel(option)),
                  );
                }).toList(),
                onChanged: (value) => setState(() => _sexualHealth = value!),
                label: 'Sexual health',
              ),
              const SizedBox(height: 24),
              
              // Lifestyle
              _buildSectionTitle('Lifestyle'),
              Row(
                children: [
                  Expanded(
                    child: CustomDropdown<String>(
                      value: _appetite,
                      items: _appetiteOptions.map((option) {
                        return DropdownMenuItem(
                          value: option,
                          child: Text(_getAppetiteLabel(option)),
                        );
                      }).toList(),
                      onChanged: (value) => setState(() => _appetite = value!),
                      label: 'Appetite',
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: CustomDropdown<String>(
                      value: _weight,
                      items: _weightOptions.map((option) {
                        return DropdownMenuItem(
                          value: option,
                          child: Text(_getWeightLabel(option)),
                        );
                      }).toList(),
                      onChanged: (value) => setState(() => _weight = value!),
                      label: 'Weight',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              
              // Notes
              _buildSectionTitle('Additional Notes'),
              CustomTextField(
                controller: _notesController,
                label: 'Notes',
                hint: 'Any additional observations...',
                maxLines: 3,
              ),
              const SizedBox(height: 32),
              
              // Save Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _saveSymptomLog,
                  child: const Text('Save Symptom Log'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDateSelector(BuildContext context) {
    return InkWell(
      onTap: () async {
        final date = await showDatePicker(
          context: context,
          initialDate: _selectedDate,
          firstDate: DateTime.now().subtract(const Duration(days: 30)),
          lastDate: DateTime.now(),
        );
        if (date != null) {
          setState(() => _selectedDate = date);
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
                    'Date',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}',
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

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleMedium?.copyWith(
        fontWeight: FontWeight.w600,
      ),
    );
  }

  Widget _buildCrampSelector() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: _crampOptions.map((cramp) {
        final isSelected = _selectedCramps.contains(cramp);
        return FilterChip(
          label: Text(_getCrampLabel(cramp)),
          selected: isSelected,
          onSelected: (selected) {
            setState(() {
              if (selected) {
                _selectedCramps.add(cramp);
              } else {
                _selectedCramps.remove(cramp);
              }
            });
          },
        );
      }).toList(),
    );
  }

  Widget _buildSleepSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Sleep: ${_sleepHours} hours',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        Slider(
          value: _sleepHours.toDouble(),
          min: 4,
          max: 12,
          divisions: 8,
          onChanged: (value) => setState(() => _sleepHours = value.round()),
        ),
        Text(
          'Sleep Quality: ${_sleepQuality}/10',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        Slider(
          value: _sleepQuality.toDouble(),
          min: 1,
          max: 10,
          divisions: 9,
          onChanged: (value) => setState(() => _sleepQuality = value.round()),
        ),
      ],
    );
  }

  void _saveSymptomLog() {
    if (_formKey.currentState!.validate()) {
      final symptomLog = SymptomLog(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        date: _selectedDate,
        cramps: _selectedCramps,
        discharge: _discharge,
        mood: _mood,
        sleepHours: _sleepHours,
        sleepQuality: _sleepQuality,
        acne: _acne,
        hairGrowth: _hairGrowth,
        sexualHealth: _sexualHealth,
        energy: _energy,
        appetite: _appetite,
        weight: _weight,
        notes: _notesController.text,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      ref.read(symptomLogsProvider.notifier).saveSymptomLog(symptomLog);
      context.pop();
    }
  }

  // Label getters
  String _getCrampLabel(String cramp) {
    switch (cramp) {
      case 'mild': return 'Mild';
      case 'moderate': return 'Moderate';
      case 'severe': return 'Severe';
      case 'none': return 'None';
      default: return cramp;
    }
  }

  String _getDischargeLabel(String discharge) {
    switch (discharge) {
      case 'none': return 'None';
      case 'light': return 'Light';
      case 'moderate': return 'Moderate';
      case 'heavy': return 'Heavy';
      case 'spotting': return 'Spotting';
      default: return discharge;
    }
  }

  String _getMoodLabel(String mood) {
    switch (mood) {
      case 'happy': return 'Happy';
      case 'neutral': return 'Neutral';
      case 'sad': return 'Sad';
      case 'anxious': return 'Anxious';
      case 'irritable': return 'Irritable';
      case 'depressed': return 'Depressed';
      default: return mood;
    }
  }

  String _getAcneLabel(String acne) {
    switch (acne) {
      case 'none': return 'None';
      case 'mild': return 'Mild';
      case 'moderate': return 'Moderate';
      case 'severe': return 'Severe';
      default: return acne;
    }
  }

  String _getHairGrowthLabel(String hairGrowth) {
    switch (hairGrowth) {
      case 'normal': return 'Normal';
      case 'increased': return 'Increased';
      case 'decreased': return 'Decreased';
      default: return hairGrowth;
    }
  }

  String _getSexualHealthLabel(String sexualHealth) {
    switch (sexualHealth) {
      case 'normal': return 'Normal';
      case 'low_libido': return 'Low Libido';
      case 'painful': return 'Painful';
      case 'dryness': return 'Dryness';
      default: return sexualHealth;
    }
  }

  String _getEnergyLabel(String energy) {
    switch (energy) {
      case 'high': return 'High';
      case 'normal': return 'Normal';
      case 'low': return 'Low';
      case 'very_low': return 'Very Low';
      default: return energy;
    }
  }

  String _getAppetiteLabel(String appetite) {
    switch (appetite) {
      case 'increased': return 'Increased';
      case 'normal': return 'Normal';
      case 'decreased': return 'Decreased';
      case 'cravings': return 'Cravings';
      default: return appetite;
    }
  }

  String _getWeightLabel(String weight) {
    switch (weight) {
      case 'gained': return 'Gained';
      case 'stable': return 'Stable';
      case 'lost': return 'Lost';
      default: return weight;
    }
  }
}
