import 'package:flutter/material.dart';
import '../models/health_metric.dart';
import '../services/storage_service.dart';
import '../widgets/app_colors.dart';

class AddMetricScreen extends StatefulWidget {
  final StorageService storage;
  final HealthMetric? existingMetric;
  const AddMetricScreen({
    super.key,
    required this.storage,
    this.existingMetric,
  });

  @override
  State<AddMetricScreen> createState() => _AddMetricScreenState();
}

class _AddMetricScreenState extends State<AddMetricScreen> {
  final List<String> _types = ['Poids', 'Tension', 'Glycémie'];
  late String _selectedType;
  late TextEditingController _valueController;
  late TextEditingController _noteController;
  late DateTime _selectedDate;

  @override
  void initState() {
    super.initState();
    final existing = widget.existingMetric;
    _selectedType = existing?.type ?? 'Poids';
    _valueController = TextEditingController(
      text: existing != null ? existing.value.toString() : '70.5',
    );
    _noteController = TextEditingController(text: existing?.note ?? '');
    _selectedDate = existing?.date ?? DateTime.now();
  }

  @override
  void dispose() {
    _valueController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  String get _unit {
    switch (_selectedType) {
      case 'Tension':
        return 'mmHg';
      case 'Glycémie':
        return 'g/L';
      default:
        return 'kg';
    }
  }

  void _onTypeChanged(String type) {
    setState(() {
      _selectedType = type;
      if (widget.existingMetric == null) {
        if (type == 'Poids') _valueController.text = '70.5';
        if (type == 'Tension') _valueController.text = '120';
        if (type == 'Glycémie') _valueController.text = '0.95';
      }
    });
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2024),
      lastDate: DateTime.now().add(const Duration(days: 1)),
    );
    if (picked != null) {
      setState(() {
        _selectedDate = DateTime(
          picked.year,
          picked.month,
          picked.day,
          _selectedDate.hour,
          _selectedDate.minute,
        );
      });
    }
  }
  Future<void> _save() async {
    final parsedValue = double.tryParse(_valueController.text.replaceAll(',', '.'));
    if (parsedValue == null || parsedValue <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Veuillez entrer une valeur numérique valide.')),
      );
      return;
    }

    if (widget.existingMetric != null) {
      await widget.storage.updateMetric(
        HealthMetric(
          id: widget.existingMetric!.id,
          type: _selectedType,
          value: parsedValue,
          date: _selectedDate,
          note: _noteController.text.trim(),
        ),
      );
    } else {
      await widget.storage.addMetric(
        HealthMetric(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          type: _selectedType,
          value: parsedValue,
          date: _selectedDate,
          note: _noteController.text.trim(),
        ),
      );
    }

    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardColor = isDark ? AppColors.cardDark : Colors.white;
    final isEditing = widget.existingMetric != null;

    final formattedTime =
        '${_selectedDate.day.toString().padLeft(2, '0')}/${_selectedDate.month.toString().padLeft(2, '0')}, '
        '${_selectedDate.hour.toString().padLeft(2, '0')}:${_selectedDate.minute.toString().padLeft(2, '0')}';

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leadingWidth: 85,
        leading: TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Annuler', style: TextStyle(color: AppColors.textSecondary)),
        ),
        title: Text(
          isEditing ? 'Modifier mesure' : 'Nouvelle mesure',
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: _save,
            child: const Text(
              'Ajouter',
              style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: isDark ? AppColors.cardDark : AppColors.primaryLight,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: _types.map((type) {
                  final isSelected = _selectedType == type;
                  return Expanded(
                    child: GestureDetector(
                      onTap: () => _onTypeChanged(type),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? (isDark ? AppColors.primary : Colors.white)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          type,
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: isSelected
                                ? (isDark ? Colors.white : AppColors.textPrimaryLight)
                                : AppColors.primary,
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 36),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                SizedBox(
                  width: 140,
                  child: TextField(
                    controller: _valueController,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 44, fontWeight: FontWeight.bold),
                    decoration: const InputDecoration(border: InputBorder.none),
                  ),
                ),
                Text(
                  _unit,
                  style: const TextStyle(fontSize: 18, color: AppColors.textSecondary),
                ),
              ],
            ),
            const SizedBox(height: 8),
            GestureDetector(
              onTap: _pickDate,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.primaryLight,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      formattedTime,
                      style: const TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Icon(Icons.edit, size: 14, color: AppColors.primary),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 28),
            TextField(
              controller: _noteController,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: 'Ajouter une note...',
                filled: true,
                fillColor: cardColor,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: _save,
                child: Text(
                  isEditing ? 'Mettre à jour' : 'Enregistrer',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}