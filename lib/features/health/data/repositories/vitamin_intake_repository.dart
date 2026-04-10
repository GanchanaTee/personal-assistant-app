import 'package:personal_assistant_app/features/health/data/entities/vitamin_intake.dart';

abstract class VitaminIntakeRepository {
  List<VitaminIntake> getIntakes();
  List<VitaminIntake> getIntakesForVitamin(String vitaminId);
  List<VitaminIntake> getTodayIntakes();
  void recordIntake(VitaminIntake intake);
}

class VitaminIntakeRepositoryImpl implements VitaminIntakeRepository {
  final List<VitaminIntake> _intakes = [];

  @override
  List<VitaminIntake> getIntakes() => List.unmodifiable(_intakes);

  @override
  List<VitaminIntake> getIntakesForVitamin(String vitaminId) {
    return _intakes.where((intake) => intake.vitaminId == vitaminId).toList();
  }

  @override
  List<VitaminIntake> getTodayIntakes() {
    return _intakes.where((intake) => intake.isToday).toList();
  }

  @override
  void recordIntake(VitaminIntake intake) {
    _intakes.add(intake);
  }
}
