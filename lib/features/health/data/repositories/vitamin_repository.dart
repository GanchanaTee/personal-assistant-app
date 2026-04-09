import 'package:personal_assistant_app/features/health/data/entities/vitamin.dart';

abstract class VitaminRepository {
  List<Vitamin> getVitamins();
  Vitamin? getVitaminById(String id);
  void addVitamin(Vitamin vitamin);
  void updateVitamin(Vitamin vitamin);
  void deleteVitamin(String id);
}
