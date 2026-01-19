import 'package:flutter/material.dart';
import '../data/models/medicine_model.dart';
import '../data/local/hive_service.dart';
import '../core/notification_service.dart';

class MedicineProvider extends ChangeNotifier {
  List<MedicineModel> get medicines {
    final list = HiveService.box.values.toList();
    list.sort((a, b) => a.time.compareTo(b.time));
    return list;
  }

  void addMedicine(MedicineModel medicine) {
    HiveService.box.add(medicine);
    NotificationService.scheduleNotification(
      medicine.hashCode,
      medicine.name,
      medicine.time,
    );
    notifyListeners();
  }
}
