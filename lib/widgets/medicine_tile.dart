import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../data/models/medicine_model.dart';

class MedicineTile extends StatelessWidget {
  final MedicineModel medicine;

  const MedicineTile({super.key, required this.medicine});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.medical_services, color: Colors.teal),
      title: Text(medicine.name),
      subtitle: Text(
        '${medicine.dose} • ${DateFormat.jm().format(medicine.time)}',
      ),
    );
  }
}
