import 'package:flutter/material.dart';
import '../services/storage_service.dart';
import '../widgets/app_colors.dart';

class GoalsScreen extends StatefulWidget {
  final StorageService storage;

  const GoalsScreen({super.key, required this.storage});

  @override
  State<GoalsScreen> createState() => _GoalsScreenState();
}

class _GoalsScreenState extends State<GoalsScreen> {
  late TextEditingController _nameController;
  late TextEditingController _fullNameController;
  late TextEditingController _ageController;
  late TextEditingController _waterController;
  late TextEditingController _stepsController;
  late TextEditingController _weightController;

  @override
  void initState() {
    super.initState();
    final p = widget.storage.profile;
    _nameController = TextEditingController(text: p.name);
    _fullNameController = TextEditingController(text: p.fullName);
    _ageController = TextEditingController(text: p.age.toString());
    _waterController = TextEditingController(text: p.targetWaterLiters.toString());
    _stepsController = TextEditingController(text: p.targetSteps.toString());
    _weightController = TextEditingController(text: p.targetWeightKg.toString());
  }

  @override
  void dispose() {
    _nameController.dispose();
    _fullNameController.dispose();
    _ageController.dispose();
    _waterController.dispose();
    _stepsController.dispose();
    _weightController.dispose();
    super.dispose();
  }

  Future<void> _saveGoals() async {
    final p = widget.storage.profile;
    p.name = _nameController.text.trim().isEmpty ? p.name : _nameController.text.trim();
    p.fullName = _fullNameController.text.trim().isEmpty ? p.fullName : _fullNameController.text.trim();
    p.age = int.tryParse(_ageController.text) ?? p.age;
    p.targetWaterLiters = double.tryParse(_waterController.text.replaceAll(',', '.')) ?? p.targetWaterLiters;
    p.targetSteps = int.tryParse(_stepsController.text) ?? p.targetSteps;
    p.targetWeightKg = double.tryParse(_weightController.text.replaceAll(',', '.')) ?? p.targetWeightKg;

    await widget.storage.updateProfile(p);
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardColor = isDark ? AppColors.cardDark : Colors.white;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mes Objectifs', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildField('Prénom (Accueil)', _nameController, cardColor),
          _buildField('Nom complet', _fullNameController, cardColor),
          _buildField('Âge', _ageController, cardColor, isNumber: true),
          _buildField('Objectif Hydratation (Litres)', _waterController, cardColor, isNumber: true),
          _buildField('Objectif Pas quotidiens', _stepsController, cardColor, isNumber: true),
          _buildField('Objectif Poids cible (kg)', _weightController, cardColor, isNumber: true),
          const SizedBox(height: 20),
          SizedBox(
            height: 52,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              ),
              onPressed: _saveGoals,
              child: const Text(
                'Enregistrer mes objectifs',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildField(
    String label,
    TextEditingController controller,
    Color cardColor, {
    bool isNumber = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 13, color: AppColors.textSecondary, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 6),
          TextField(
            controller: controller,
            keyboardType: isNumber ? const TextInputType.numberWithOptions(decimal: true) : TextInputType.text,
            decoration: InputDecoration(
              filled: true,
              fillColor: cardColor,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ],
      ),
    );
  }
}