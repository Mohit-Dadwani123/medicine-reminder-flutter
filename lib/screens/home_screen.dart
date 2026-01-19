import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/medicine_provider.dart';
import '../widgets/medicine_tile.dart';
import 'add_medicine_screen.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MedicineProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Medicine Reminder')),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () =>
            Navigator.push(context,
                MaterialPageRoute(builder: (_) => AddMedicineScreen())),
      ),
      body: provider.medicines.isEmpty
          ? const Center(
              child: Text('No medicines added yet'),
            )
          : ListView.builder(
              itemCount: provider.medicines.length,
              itemBuilder: (_, index) {
                return MedicineTile(medicine: provider.medicines[index]);
              },
            ),
    );
  }
}
