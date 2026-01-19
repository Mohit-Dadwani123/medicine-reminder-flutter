import 'package:hive/hive.dart';
import '../models/medicine_model.dart';

class HiveService {
  static const String boxName = 'medicines';

  static Future<void> init() async {
    await Hive.openBox<MedicineModel>(boxName);
  }

  static Box<MedicineModel> get box => Hive.box<MedicineModel>(boxName);
}
