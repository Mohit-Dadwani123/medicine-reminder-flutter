import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/medicine_provider.dart';
import '../data/models/medicine_model.dart';

class AddMedicineScreen extends StatefulWidget {
  @override
  State<AddMedicineScreen> createState() => _AddMedicineScreenState();
}

class _AddMedicineScreenState extends State<AddMedicineScreen> {
  final nameController = TextEditingController();
  final doseController = TextEditingController();
  TimeOfDay? selectedTime;

  void save() {
    if (nameController.text.isEmpty ||
        doseController.text.isEmpty ||
        selectedTime == null) return;

    final now = DateTime.now();
    final time = DateTime(
      now.year,
      now.month,
      now.day,
      selectedTime!.hour,
      selectedTime!.minute,
    );

    context.read<MedicineProvider>().addMedicine(
          MedicineModel(
            name: nameController.text,
            dose: doseController.text,
            time: time,
          ),
        );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Medicine')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: nameController, decoration: const InputDecoration(labelText: 'Medicine Name')),
            TextField(controller: doseController, decoration: const InputDecoration(labelText: 'Dose')),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () async {
                selectedTime = await showTimePicker(
                  context: context,
                  initialTime: TimeOfDay.now(),
                );
                setState(() {});
              },
              child: Text(selectedTime == null
                  ? 'Pick Time'
                  : selectedTime!.format(context)),
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: save,
              child: const Text('Save'),
            )
          ],
        ),
      ),
    );
  }
}
